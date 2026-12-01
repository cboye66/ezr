import 'package:easyriz/data/repositories/product/product_repository.dart';
import 'package:easyriz/data/repositories/review/review_repository.dart';
import 'package:easyriz/features/frontshop/models/review_model.dart';
import 'package:easyriz/l10n/app_localizations.dart';
import 'package:easyriz/utils/popups/loaders.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ReviewController extends GetxController {
  static ReviewController get instance => Get.find();

  final _repo = Get.put(ReviewRepository());
  final _productRepo = Get.put(ProductRepository());

  RxList<ReviewModel> reviews = <ReviewModel>[].obs;
  RxBool isLoading = false.obs;
  RxBool isSubmitting = false.obs;
  RxBool hasPurchasedProduct = false.obs;

  // Aggregate stats derived from reviews
  double get averageRating {
    if (reviews.isEmpty) return 0;
    return reviews.fold<double>(0, (s, r) => s + r.rating) / reviews.length;
  }

  Map<int, double> get ratingBreakdown {
    final counts = {1: 0, 2: 0, 3: 0, 4: 0, 5: 0};
    for (final r in reviews) {
      counts[r.rating] = (counts[r.rating] ?? 0) + 1;
    }
    final total = reviews.length;
    return counts.map((star, count) =>
        MapEntry(star, total > 0 ? count / total : 0.0));
  }

  Future<void> loadReviews(String productId) async {
    try {
      isLoading.value = true;
      reviews.value = await _repo.fetchReviews(productId);
    } catch (_) {
      reviews.value = [];
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> loadShopReviews(String businessName) async {
    try {
      isLoading.value = true;
      reviews.value = await _repo.fetchReviewsForShop(businessName);
    } catch (_) {
      reviews.value = [];
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> checkHasPurchased(String productId) async {
    hasPurchasedProduct.value = await _repo.hasPurchased(productId);
  }

  Future<bool> hasReviewed(String productId, String orderId) =>
      _repo.hasReviewed(productId, orderId);

  Future<List<String>> purchasedOrderIds(String productId) =>
      _repo.purchasedOrderIds(productId);

  Future<void> submitReview({
    required String productId,
    required String orderId,
    required int rating,
    required String comment,
  }) async {
    final ctx = Get.context!;
    final l10n = AppLocalizations.of(ctx)!;
    try {
      isSubmitting.value = true;
      final review = ReviewModel(
        productId: productId,
        userId: '',  // set by RLS / auth on the backend
        orderId: orderId,
        rating: rating,
        comment: comment.trim().isEmpty ? null : comment.trim(),
      );
      await _repo.submitReview(review);
      await loadReviews(productId);
      final newCount = reviews.length;
      final newAvg = averageRating;
      await _productRepo.updateProductSpecificValue(productId, {
        'averageRating': newAvg,
        'reviewCount': newCount,
      });
      EasyRLoaders.successSnackBar(
        title: l10n.success,
        message: l10n.createSuccess,
      );
    } catch (_) {
      EasyRLoaders.errorSnackBar(
        title: l10n.error,
        message: l10n.createItemError,
      );
    } finally {
      isSubmitting.value = false;
    }
  }

  Future<void> submitReply({
    required String reviewId,
    required String replyText,
    required String replyBy,
  }) async {
    final ctx = Get.context!;
    final l10n = AppLocalizations.of(ctx)!;
    try {
      isSubmitting.value = true;
      await _repo.submitReply(
        reviewId: reviewId,
        replyText: replyText,
        replyBy: replyBy,
      );
      final review = reviews.firstWhereOrNull((r) => r.id == reviewId);
      if (review != null) await loadReviews(review.productId);
      EasyRLoaders.successSnackBar(
        title: l10n.success,
        message: l10n.updateSuccess,
      );
    } catch (_) {
      EasyRLoaders.errorSnackBar(
        title: l10n.error,
        message: l10n.updateItemError,
      );
    } finally {
      isSubmitting.value = false;
    }
  }

  /// Show review submission bottom sheet
  void showReviewForm(BuildContext context, {
    required String productId,
    required String orderId,
  }) {
    final ratingObs = 0.obs;
    final commentController = TextEditingController();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (_) => Padding(
        padding: EdgeInsets.only(
          left: 24, right: 24, top: 24,
          bottom: MediaQuery.of(context).viewInsets.bottom + 24,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(AppLocalizations.of(context)!.nFrontshop('writeReview'),
                style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 16),
            Obx(() => Row(
              children: List.generate(5, (i) => GestureDetector(
                onTap: () => ratingObs.value = i + 1,
                child: Icon(
                  i < ratingObs.value ? Icons.star : Icons.star_border,
                  color: Colors.amber,
                  size: 32,
                ),
              )),
            )),
            const SizedBox(height: 16),
            TextField(
              controller: commentController,
              maxLines: 4,
              decoration: InputDecoration(
                hintText: AppLocalizations.of(context)!.nFrontshop('writeReview'),
                border: const OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            Obx(() => SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: isSubmitting.value || ratingObs.value == 0 ? null : () async {
                  await submitReview(
                    productId: productId,
                    orderId: orderId,
                    rating: ratingObs.value,
                    comment: commentController.text,
                  );
                  if (context.mounted) Navigator.of(context).pop();
                },
                child: isSubmitting.value
                    ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2))
                    : Text(AppLocalizations.of(context)!.nFrontshop('submitReview')),
              ),
            )),
          ],
        ),
      ),
    ).whenComplete(() => commentController.dispose());
  }

  /// Show reply bottom sheet (admin/retailer)
  void showReplyForm(BuildContext context, {
    required ReviewModel review,
    required String businessName,
  }) {
    final commentController = TextEditingController(text: review.replyText ?? '');

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (_) => Padding(
        padding: EdgeInsets.only(
          left: 24, right: 24, top: 24,
          bottom: MediaQuery.of(context).viewInsets.bottom + 24,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(AppLocalizations.of(context)!.nFrontshop('replyToReview'),
                style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 8),
            Text('"${review.comment ?? ''}"',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontStyle: FontStyle.italic)),
            const SizedBox(height: 16),
            TextField(
              controller: commentController,
              maxLines: 4,
              decoration: InputDecoration(
                hintText: AppLocalizations.of(context)!.nFrontshop('writeYourReply'),
                border: const OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            Obx(() => SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: isSubmitting.value ? null : () async {
                  final text = commentController.text.trim();
                  if (text.isEmpty) return;
                  await submitReply(
                    reviewId: review.id!,
                    replyText: text,
                    replyBy: businessName,
                  );
                  if (context.mounted) Navigator.of(context).pop();
                },
                child: isSubmitting.value
                    ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2))
                    : Text(AppLocalizations.of(context)!.save),
              ),
            )),
          ],
        ),
      ),
    ).whenComplete(() => commentController.dispose());
  }
}
