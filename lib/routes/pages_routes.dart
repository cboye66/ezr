import 'package:easyriz/common/widgets/layouts/botton_navigation_menu.dart';
import 'package:easyriz/features/auth/presentation/pages/splash/splash_screen.dart';
import 'package:easyriz/features/frontpersonalization/screens/addresses/front_addresses.dart';
import 'package:easyriz/features/frontpersonalization/screens/notifications/notifications_screen.dart';
import 'package:easyriz/features/frontshop/screens/cart/cart.dart';
import 'package:easyriz/features/frontshop/screens/checkout/checkout.dart';
import 'package:easyriz/features/frontshop/screens/all_shops/shop_by_id_screen.dart';
import 'package:easyriz/features/frontshop/screens/order/order.dart';
import 'package:easyriz/features/frontshop/screens/order/order_details_by_id.dart';
import 'package:easyriz/features/frontshop/screens/product_details/product_by_id_screen.dart';
import 'package:easyriz/features/media/presentation/screens/media/media.dart';
import 'package:easyriz/features/personalization/screens/profile/profile.dart';
import 'package:easyriz/features/personalization/screens/settings/settings.dart';
import 'package:easyriz/features/shop/presentation/screens/banner/all_banners/banner.dart';
import 'package:easyriz/features/shop/presentation/screens/banner/create_banner/create_banner.dart';
import 'package:easyriz/features/shop/presentation/screens/banner/edit_banner/edit_banner.dart';
import 'package:easyriz/features/shop/presentation/screens/brands/all_brands/brands.dart';
import 'package:easyriz/features/shop/presentation/screens/brands/create_brand/create_brand.dart';
import 'package:easyriz/features/shop/presentation/screens/brands/edit_brand/edit_brand.dart';
import 'package:easyriz/features/shop/presentation/screens/category/all_category/categories.dart';
import 'package:easyriz/features/shop/presentation/screens/category/create_category/create_category.dart';
import 'package:easyriz/features/shop/presentation/screens/category/edit_category/edit_category.dart';
import 'package:easyriz/features/shop/presentation/screens/customer/all_customers/customers.dart';
import 'package:easyriz/features/shop/presentation/screens/customer/customer_detail/customer_details.dart';
import 'package:easyriz/features/shop/presentation/screens/dashboard/dashboard.dart';
import 'package:easyriz/features/shop/presentation/screens/order/admin_order_details_by_id.dart';
import 'package:easyriz/features/shop/presentation/screens/order/all_orders/orders.dart';
import 'package:easyriz/features/shop/presentation/screens/order/orders_detail/order_details.dart';
import 'package:easyriz/features/shop/presentation/screens/product/all_products/products.dart';
import 'package:easyriz/features/shop/presentation/screens/product/create_product/create_product.dart';
import 'package:easyriz/features/shop/presentation/screens/product/edit_product/edit_product.dart';
import 'package:easyriz/features/shop/presentation/screens/reviews/admin_reviews_screen.dart';
import 'package:easyriz/features/shop/presentation/screens/coupon/all_coupons/coupons.dart';
import 'package:easyriz/features/shop/presentation/screens/coupon/create_coupon/create_coupon.dart';
import 'package:easyriz/features/shop/presentation/screens/coupon/edit_coupon/edit_coupon.dart';
import 'package:get/get.dart';
import 'package:easyriz/routes/base_routes.dart';
import 'package:easyriz/routes/auth_middleware.dart';
import 'package:easyriz/features/auth/presentation/pages/login/login.dart';
import 'package:easyriz/features/authentication/screens/preferences/preferences_screen.dart';

class PagesRoutes {
  static List<GetPage> pages = [
    GetPage(name: BaseRoutes.splash, page: () => const SplashScreen()),
    GetPage(name: BaseRoutes.preferences, page: () => const PreferencesScreen()),
    GetPage(name: BaseRoutes.login, page: () => const LoginScreen()),
    GetPage(name: BaseRoutes.signIn, page: () => const LoginScreen()),
    GetPage(name: BaseRoutes.policy, page: () => const UserPolicyScreen()),
    GetPage(name: BaseRoutes.logout, page: () => const LoginScreen()),
    GetPage(name: BaseRoutes.signUp, page: () => const SignUpScreen()),
    GetPage(name: BaseRoutes.updatePasswd, page: () => const UpdatePasswdScreen(), middlewares: [AuthMiddleware()]),
    GetPage(name: BaseRoutes.forgotPasswd, page: () => const ForgotPasswdScreen()),
    GetPage(name: BaseRoutes.resetPasswd, page: () => const ResetPasswdScreen()),
    GetPage(name: BaseRoutes.verifyEmail, page: () => const EmailVerifyScreen()),

    GetPage(name: BaseRoutes.home, page: () => const BottomNavigationMenu()),
    GetPage(name: BaseRoutes.appHome, page: () => const BottomNavigationMenu()),
    GetPage(name: BaseRoutes.cartItems, page: () => const CartScreen()),
    GetPage(name: BaseRoutes.checkout, page: () => const CheckoutScreen(), middlewares: [AuthMiddleware()]),
    GetPage(name: BaseRoutes.addresses, page: () => const FrontUserAddressesScreen(), middlewares: [AuthMiddleware()]),
    GetPage(name: BaseRoutes.userOrders, page: () => const OrderScreen(), middlewares: [AuthMiddleware()]),
    GetPage(name: BaseRoutes.userOrderDetails, page: () => const FrontOrderDetailsByIdScreen(), middlewares: [AuthMiddleware()]),
    GetPage(name: BaseRoutes.shopById, page: () => const ShopByIdScreen()),
    GetPage(name: BaseRoutes.productById, page: () => const ProductByIdScreen()),


    // with middleware
    GetPage(
        name: BaseRoutes.dashboard,
        page: () => const DashboardScreen(),
        middlewares: [AuthMiddleware()]),
    GetPage(
        name: BaseRoutes.media,
        page: () => const MediaScreen(),
        middlewares: [AuthMiddleware()]),

    GetPage(
        name: BaseRoutes.products,
        page: () => const ProductsScreen(),
        middlewares: [AuthMiddleware()]),
    GetPage(
        name: BaseRoutes.createProduct,
        page: () => const CreateProductScreen(),
        middlewares: [AuthMiddleware()]),
    GetPage(
        name: BaseRoutes.editProduct,
        page: () => const EditProductScreen(),
        middlewares: [AuthMiddleware()]),

    // Category Routes
    GetPage(
        name: BaseRoutes.categories,
        page: () => const CategoriesScreen(),
        middlewares: [AuthMiddleware()]),
    GetPage(
        name: BaseRoutes.createCategory,
        page: () => const CreateCategoryScreen(),
        middlewares: [AuthMiddleware()]),
    GetPage(
        name: BaseRoutes.editCategory,
        page: () => const EditCategoryScreen(),
        middlewares: [AuthMiddleware()]),

    // Coupon Routes
    GetPage(
        name: BaseRoutes.coupons,
        page: () => const CouponsScreen(),
        middlewares: [AuthMiddleware()]),
    GetPage(
        name: BaseRoutes.createCoupon,
        page: () => const CreateCouponScreen(),
        middlewares: [AuthMiddleware()]),
    GetPage(
        name: BaseRoutes.editCoupon,
        page: () => const EditCouponScreen(),
        middlewares: [AuthMiddleware()]),

    // Banner Routes
    GetPage(
        name: BaseRoutes.banners,
        page: () => const BannerScreen(),
        middlewares: [AuthMiddleware()]),
    GetPage(
        name: BaseRoutes.createBanner,
        page: () => const CreateBannerScreen(),
        middlewares: [AuthMiddleware()]),
    GetPage(
        name: BaseRoutes.editBanner,
        page: () => const EditBannerScreen(),
        middlewares: [AuthMiddleware()]),

    // Order Routes
    GetPage(
        name: BaseRoutes.orders,
        page: () => const OrdersScreen(),
        middlewares: [AuthMiddleware()]),
    GetPage(
        name: BaseRoutes.orderDetails,
        page: () => const OrderDetailsScreen(),
        middlewares: [AuthMiddleware()]),
    GetPage(
        name: BaseRoutes.adminOrderDetailsById,
        page: () => const AdminOrderDetailsByIdScreen(),
        middlewares: [AuthMiddleware()]),

    // Brands Routes
    GetPage(
        name: BaseRoutes.brands,
        page: () => const BrandsScreen(),
        middlewares: [AuthMiddleware()]),
    GetPage(
        name: BaseRoutes.createBrand,
        page: () => const CreateBrandScreen(),
        middlewares: [AuthMiddleware()]),
    GetPage(
        name: BaseRoutes.editBrand,
        page: () => const EditBrandScreen(),
        middlewares: [AuthMiddleware()]),

    // Customer Routes
    GetPage(
        name: BaseRoutes.customers,
        page: () => const CustomerScreen(),
        middlewares: [AuthMiddleware()]),
    GetPage(
        name: BaseRoutes.customerDetails,
        page: () => const CustomerDetailsScreen(),
        middlewares: [AuthMiddleware()]),

    // User Profile and Settings
    GetPage(
        name: BaseRoutes.profile,
        page: () => const ProfileScreen(),
        middlewares: [AuthMiddleware()]),
    GetPage(
        name: BaseRoutes.settings,
        page: () => const SettingsScreen(),
        middlewares: [AuthMiddleware()]),

    // Reviews
    GetPage(
        name: BaseRoutes.reviews,
        page: () => const AdminReviewsScreen(),
        middlewares: [AuthMiddleware()]),

    // Notifications
    GetPage(
        name: BaseRoutes.notifications,
        page: () => const NotificationsScreen(),
        middlewares: [AuthMiddleware()]),
  ];
}
