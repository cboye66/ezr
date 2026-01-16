import 'package:easyriz/common/widgets/layouts/botton_navigation_menu.dart';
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
import 'package:easyriz/features/shop/presentation/screens/order/all_orders/orders.dart';
import 'package:easyriz/features/shop/presentation/screens/order/orders_detail/order_details.dart';
import 'package:easyriz/features/shop/presentation/screens/product/all_products/products.dart';
import 'package:easyriz/features/shop/presentation/screens/product/create_product/create_product.dart';
import 'package:easyriz/features/shop/presentation/screens/product/edit_product/edit_product.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:easyriz/common/widgets/containers/dcontainers.dart';
import 'package:easyriz/common/widgets/design/responsive_design.dart';
import 'package:easyriz/routes/base_routes.dart';
import 'package:easyriz/routes/auth_middleware.dart';
import 'package:easyriz/utils/constants/colors.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:easyriz/features/auth/presentation/pages/login/login.dart';
import 'package:easyriz/features/authentication/screens/forgot_passwd/forgot_passwd.dart';
import 'package:easyriz/features/authentication/screens/reset_passwd/reset_passwd.dart';

class PagesRoutes {
  static List<GetPage> pages = [
    GetPage(name: BaseRoutes.login, page: () => const LoginScreen()),
    GetPage(name: BaseRoutes.signIn, page: () => const LoginScreen()),
    GetPage(name: BaseRoutes.logout, page: () => const LoginScreen()),
    GetPage(name: BaseRoutes.signUp, page: () => const SignUpScreen()),
    GetPage(name: BaseRoutes.forgotPasswd, page: () => const ForgotPasswdScreen()),
    GetPage(name: BaseRoutes.resetPasswd, page: () => const ResetPasswdScreen()),
    GetPage(name: BaseRoutes.verifyEmail, page: () => const EmailVerifyScreen()),
    //GetPage(name: BaseRoutes.dashboard, page: () => const DashboardScreen(), middlewares: []),
    //GetPage(name: BaseRoutes.landing, page: () => const CarLand()),
    GetPage(name: BaseRoutes.appHome, page: () => const BottomNavigationMenu()),


    // with middleware
    GetPage(name: BaseRoutes.fake, page: () => const Landing(), middlewares: [AuthMiddleware()]),
    GetPage(name: BaseRoutes.dashboard, page: () => const DashboardScreen(), middlewares: [AuthMiddleware()]),
    GetPage(name: BaseRoutes.media, page: () => const MediaScreen()),
    //GetPage(name: BaseRoutes.properties, page: () => const ProductsScreen()),
    GetPage(name: BaseRoutes.products, page: () => const ProductsScreen()),
    GetPage(name: BaseRoutes.createProduct, page: () => const CreateProductScreen()),
    GetPage(name: BaseRoutes.editProduct, page: () => const EditProductScreen()),
    
    // Category Routes
    GetPage(name: BaseRoutes.categories, page: () => const CategoriesScreen()),
    GetPage(name: BaseRoutes.createCategory, page: () => const CreateCategoryScreen()),
    GetPage(name: BaseRoutes.editCategory, page: () => const EditCategoryScreen()),

    // Banner Routes
    GetPage(name: BaseRoutes.banners, page: () => const BannerScreen()),
    GetPage(name: BaseRoutes.createBanner, page: () => const CreateBannerScreen()),
    GetPage(name: BaseRoutes.editBanner, page: () => const EditBannerScreen()),

    // Order Routes
    GetPage(name: BaseRoutes.orders, page: () => const OrdersScreen()),
    GetPage(name: BaseRoutes.orderDetails, page: () => const OrderDetailsScreen()),

    // Brands Routes
    GetPage(name: BaseRoutes.brands, page: () => const BrandsScreen()),
    GetPage(name: BaseRoutes.createBrand, page: () => const CreateBrandScreen()),
    GetPage(name: BaseRoutes.editBrand, page: () => const EditBrandScreen()),

    // Customer Routes
    GetPage(name: BaseRoutes.customers, page: () => const CustomerScreen()),
    GetPage(name: BaseRoutes.customerDetails, page: () => const CustomerDetailsScreen()),

    // User Profile and Settings
    GetPage(name: BaseRoutes.profile, page: () => const ProfileScreen()),
    GetPage(name: BaseRoutes.settings, page: () => const SettingsScreen()),
    
  ];
}

class Landing extends StatelessWidget {
  const Landing({super.key});
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Landing"),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(50),
              color: EasyRColors.primary.withValues(alpha: 0.2),
              child: const Center( child:  Text("Landed"),),
            )
          ],
        )
      ),
    );
  }
}

class CarLand extends StatelessWidget {
  const CarLand({super.key});

  @override
  Widget build(BuildContext context) {
    return const EResponsiveTemplate(desktop: DesktopCool(), tablet: TabletCool(), mobile: MobileCool());
  }
}

class DesktopCool extends StatelessWidget {
  const DesktopCool({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return const SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.all(EasyRSizes.defaultSpace / 2),
        child: Column(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(child: DContainers(childGet: Text ('Box 1'), colorA: Colors.yellow)),
                SizedBox(width: 10, height: 10),
                Expanded(
                  flex: 2,
                  child: Column(
                    children: [
                      DContainers(childGet: Text ('Box 2'), colorA: Colors.red, height: 225),
                      SizedBox(height: 10),
                      Row(
                        children: [
                          Expanded(child: DContainers(childGet: Text ('Box 3'), colorA: Colors.orange, height: 210)),
                          SizedBox(width: 10),
                          Expanded(child: DContainers(childGet: Text ('Box 4'), colorA: Colors.green, height: 210)),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
            SizedBox(height: 10),
            Row(
              children: [
                Expanded(flex: 2, child: DContainers(childGet: Text ('Box 5'), colorA: Colors.pink, height: 215)),
                SizedBox(width: 10),
                Expanded(child: DContainers(childGet: Text ('Box 6'), colorA: Colors.amber,  height: 215)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class TabletCool extends StatelessWidget {
  const TabletCool({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.all(EasyRSizes.sm),
      child: Column(
        children: [
      
              DContainers(childGet: Text ('Box 1'), colorA: Colors.yellow),
              SizedBox(height: 15),
              DContainers(childGet: Text ('Box 2'), colorA: Colors.red, height: 225),
              SizedBox(height: 15),
          Row(
            children: [
              Expanded(child: DContainers(childGet: Text ('Box 3'), colorA: Colors.orange, height: 210)),
              SizedBox(width: 15),
              Expanded(child: DContainers(childGet: Text ('Box 4'), colorA: Colors.green, height: 210)),
            ]
          ),
          SizedBox(height: 15),
              DContainers(childGet: Text ('Box 5'), colorA: Colors.pink, height: 215),
              SizedBox(height: 15),
              DContainers(childGet: Text ('Box 6'), colorA: Colors.amber,  height: 215),
        ],
      ),
    );
  }
}

class MobileCool extends StatelessWidget {
  const MobileCool({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.all(EasyRSizes.sm),
      child: Column(
        children: [
          DContainers(childGet: Text ('Box 1'), colorA: Colors.yellow),
          SizedBox(height: 15),
          DContainers(childGet: Text ('Box 2'), colorA: Colors.red, height: 225),
          SizedBox(height: 15),
          DContainers(childGet: Text ('Box 3'), colorA: Colors.orange, height: 210),
          SizedBox(height: 15),
          DContainers(childGet: Text ('Box 4'), colorA: Colors.green, height: 210),
          SizedBox(height: 15),
          DContainers(childGet: Text ('Box 5'), colorA: Colors.pink, height: 215),
          SizedBox(height: 15),
          DContainers(childGet: Text ('Box 6'), colorA: Colors.amber,  height: 215),
        ],
      ),
    );
  }
}