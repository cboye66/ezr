import 'package:easyriz/init_dependencies.dart';
import 'package:easyriz/routes/base_routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class OnboardingController extends GetxController {
  static OnboardingController get instance => sl<OnboardingController>();

  final currentPageIndex = 0.obs;
  
  final pageController = PageController();

  void updatePageIndicator(int index) {
    currentPageIndex.value = index;
  }

  void pageTransition(int index) {
    pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 1500),
      curve: Curves.easeOutExpo,
    );
  }

  void dotNavigationClick(int index) {
    currentPageIndex.value = index;
    pageTransition(currentPageIndex.value);
    //pageController.jumpToPage(index);
  }

  void goToNextPage() {
    if (currentPageIndex.value < 2) {
      //print(currentPageIndex.value);
      currentPageIndex.value += 1;
      pageTransition(currentPageIndex.value);
    } else {
      skipOnboarding();
    }
  }



  void skipOnboarding() {
    currentPageIndex.value = 2;
    Get.toNamed(BaseRoutes.dashboard);
    // BlocSelector<AppUserCubit, AppUserState, bool>(
    //   selector: (state) {
    //     return state is AppUserLoggedIn;
    //   },
    //   builder: (context, isLoggedIn) {
    //     if(isLoggedIn) {
    //       return const DashboardScreen(); 
    //     }
    //     return const LoginScreen();
    //   },
    // ); 
  }

}