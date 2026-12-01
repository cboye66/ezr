import 'package:easyriz/data/abstracts/base_table_controller.dart';
import 'package:easyriz/data/repositories/coupon/coupon_repository.dart';
import 'package:easyriz/features/shop/models/coupon_model.dart';
import 'package:easyriz/features/personalization/controllers/settings/setting_controller.dart';
import 'package:easyriz/utils/constants/enums.dart';
import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:easyriz/init_dependencies.dart';

class CouponController extends EasyRBaseController<CouponModel> {
  static CouponController get instance => Get.find();

  final _repo = Get.put(CouponRepository());

  void sortByCode(int columnIndex, bool ascending) {
    sortByProperty(columnIndex, ascending, (CouponModel c) => c.code.toLowerCase());
  }

  @override
  bool containsSearchQuery(CouponModel item, String query) {
    return item.code.toLowerCase().contains(query.toLowerCase());
  }

  @override
  Future<void> deleteItem(CouponModel item) async {
    await _repo.deleteCoupon(item.id);
  }

  @override
  Future<List<CouponModel>> fetchItems() async {
    final role = UserRole.fromString(SettingsController.instance.settings.value.userRole);
    if (role == UserRole.admin) {
      return _repo.getAllCoupons();
    }
    // Retailers see only their own coupons
    final userId = sl<SupabaseClient>().auth.currentUser?.id ?? '';
    return _repo.getAllCoupons(createdBy: userId);
  }
}
