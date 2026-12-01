import 'dart:convert' show jsonDecode;

import 'package:easyriz/features/frontshop/models/review_model.dart';
import 'package:easyriz/init_dependencies.dart';
import 'package:easyriz/utils/logging/logger.dart';
import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class ReviewRepository extends GetxController {
  static ReviewRepository get instance => Get.find();

  final SupabaseClient supabaseClient = sl();

  /// Fetch all reviews for a product, joined with the reviewer's profile.
  Future<List<ReviewModel>> fetchReviews(String productId) async {
    try {
      final rows = await supabaseClient
          .from('reviews')
          .select('*')
          .eq('productId', productId)
          .order('createdAt', ascending: false);

      if (rows.isEmpty) return [];

      // Fetch profiles for all reviewers in one query
      final userIds = rows.map((r) => r['userId'] as String).toSet().toList();
      final profileRows = await supabaseClient
          .from('profiles')
          .select('userId, username, profileImage')
          .inFilter('userId', userIds);
      final profileMap = {
        for (final p in profileRows) p['userId'] as String: p,
      };

      return rows.map((row) {
        final profile = profileMap[row['userId'] as String?];
        return ReviewModel.fromSnapshot({
          ...row,
          'username': profile?['username'],
          'profileImage': profile?['profileImage'],
        });
      }).toList();
    } catch (e) {
      EasyRLoggerHelper.error(e.toString());
      throw Exception('Error fetching reviews: $e');
    }
  }

  /// Returns true if the current user has at least one delivered/shipped order
  /// containing this product.
  Future<bool> hasPurchased(String productId) async {
    try {
      final userId = supabaseClient.auth.currentUser?.id;
      if (userId == null) return false;

      final rows = await supabaseClient
          .from('orders')
          .select('items')
          .eq('userId', userId)
          .inFilter('status', ['OrderStatus.delivered', 'OrderStatus.shipped']);

      for (final row in rows) {
        final items = row['items'] as List<dynamic>;
        for (final item in items) {
          // items are stored as JSON-encoded strings
          final decoded = item is String
              ? (item.contains('"productId"') ? _decodeItem(item) : null)
              : item as Map<String, dynamic>?;
          if (decoded != null && decoded['productId']?.toString() == productId) {
            return true;
          }
        }
      }
      return false;
    } catch (e) {
      EasyRLoggerHelper.error(e.toString());
      return false;
    }
  }

  /// Returns true if the current user has already reviewed this product
  /// from a specific order.
  Future<bool> hasReviewed(String productId, String orderId) async {
    try {
      final userId = supabaseClient.auth.currentUser?.id;
      if (userId == null) return false;

      final rows = await supabaseClient
          .from('reviews')
          .select('id')
          .eq('productId', productId)
          .eq('userId', userId)
          .eq('orderId', orderId)
          .limit(1);

      return rows.isNotEmpty;
    } catch (e) {
      EasyRLoggerHelper.error(e.toString());
      return false;
    }
  }

  /// Returns all orderId values for the current user's delivered/shipped orders
  /// that contain the given product — used to populate "which order" picker.
  Future<List<String>> purchasedOrderIds(String productId) async {
    try {
      final userId = supabaseClient.auth.currentUser?.id;
      if (userId == null) return [];

      final rows = await supabaseClient
          .from('orders')
          .select('id, items')
          .eq('userId', userId)
          .inFilter('status', ['OrderStatus.delivered', 'OrderStatus.shipped']);

      final result = <String>[];
      for (final row in rows) {
        final orderId = row['id'].toString();
        final items = row['items'] as List<dynamic>;
        for (final item in items) {
          final decoded = item is String ? _decodeItem(item) : item as Map<String, dynamic>?;
          if (decoded != null && decoded['productId']?.toString() == productId) {
            result.add(orderId);
            break;
          }
        }
      }
      return result;
    } catch (e) {
      EasyRLoggerHelper.error(e.toString());
      return [];
    }
  }

  Future<void> submitReview(ReviewModel review) async {
    try {
      await supabaseClient.from('reviews').insert(review.toMap());
    } catch (e) {
      EasyRLoggerHelper.error(e.toString());
      throw Exception('Error submitting review: $e');
    }
  }

  Future<void> submitReply({
    required String reviewId,
    required String replyText,
    required String replyBy,
  }) async {
    try {
      await supabaseClient.from('reviews').update({
        'replyText': replyText,
        'replyAt': DateTime.now().toIso8601String(),
        'replyBy': replyBy,
      }).eq('id', reviewId);
    } catch (e) {
      EasyRLoggerHelper.error(e.toString());
      throw Exception('Error submitting reply: $e');
    }
  }

  /// Fetch all reviews for products belonging to a specific shop (by businessName).
  Future<List<ReviewModel>> fetchReviewsForShop(String businessName) async {
    try {
      // Get product IDs for this shop
      final productRows = await supabaseClient
          .from('products')
          .select('id')
          .eq('shop->>businessName', businessName)
          .eq('userDeleted', false);
      if (productRows.isEmpty) return [];
      final productIds = productRows.map((r) => r['id'].toString()).toList();

      final rows = await supabaseClient
          .from('reviews')
          .select('*')
          .inFilter('productId', productIds)
          .order('createdAt', ascending: false);
      if (rows.isEmpty) return [];

      // Fetch profiles for all reviewers in one query
      final userIds = rows.map((r) => r['userId'] as String).toSet().toList();
      final profileRows = await supabaseClient
          .from('profiles')
          .select('userId, username, profileImage')
          .inFilter('userId', userIds);
      final profileMap = {
        for (final p in profileRows) p['userId'] as String: p,
      };

      return rows.map((row) {
        final profile = profileMap[row['userId'] as String?];
        return ReviewModel.fromSnapshot({
          ...row,
          'username': profile?['username'],
          'profileImage': profile?['profileImage'],
        });
      }).toList();
    } catch (e) {
      EasyRLoggerHelper.error(e.toString());
      throw Exception('Error fetching shop reviews: $e');
    }
  }

  /// Fetch average ratings for a list of shop user IDs in one query.
  /// Returns a map of userId → average rating (0.0 if no reviews).
  Future<Map<String, double>> fetchAverageRatingsForShops(List<String> userIds) async {
    if (userIds.isEmpty) return {};
    try {
      // Get all product IDs for these shop owners
      final productRows = await supabaseClient
          .from('products')
          .select('id, userId')
          .inFilter('userId', userIds)
          .eq('userDeleted', false);
      if (productRows.isEmpty) return {};

      final productIds = productRows.map((r) => r['id'].toString()).toList();
      final productOwner = {
        for (final r in productRows) r['id'].toString(): r['userId'] as String,
      };

      // Fetch ratings for all those products
      final reviewRows = await supabaseClient
          .from('reviews')
          .select('productId, rating')
          .inFilter('productId', productIds);

      final Map<String, List<int>> grouped = {};
      for (final row in reviewRows) {
        final productId = row['productId'] as String?;
        if (productId == null) continue;
        final ownerId = productOwner[productId];
        if (ownerId == null) continue;
        grouped.putIfAbsent(ownerId, () => []);
        grouped[ownerId]!.add((row['rating'] as num).toInt());
      }

      return {
        for (final entry in grouped.entries)
          entry.key: entry.value.fold<double>(0, (s, r) => s + r) / entry.value.length
      };
    } catch (e) {
      EasyRLoggerHelper.error(e.toString());
      return {};
    }
  }

  Map<String, dynamic>? _decodeItem(String raw) {
    try {
      return jsonDecode(raw) as Map<String, dynamic>;
    } catch (_) {
      return null;
    }
  }
}
