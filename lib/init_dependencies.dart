import 'package:easyriz/features/auth/domain/usecases/user_otp_verify.dart';
import 'package:easyriz/features/auth/domain/usecases/user_sign_in_with_google.dart';
import 'package:easyriz/features/authentication/controllers/onboarding_controller.dart';
import 'package:easyriz/features/frontpersonalization/controllers/address_controller.dart';
import 'package:easyriz/features/frontshop/controllers/checkout_controller.dart';
import 'package:easyriz/features/frontshop/controllers/variation_controller.dart';
import 'package:easyriz/features/personalization/controllers/profiles/profile_controller.dart';
import 'package:easyriz/features/personalization/controllers/settings/setting_controller.dart';
import 'package:easyriz/routes/auth_middleware.dart';
import 'package:easyriz/utils/helpers/biometric_service.dart';
import 'package:easyriz/utils/helpers/network_manager.dart';
import 'package:easyriz/utils/local_storage/storage_utility.dart';
import 'package:easyriz/common/core/cubits/app_user/app_user_cubit.dart';
import 'package:easyriz/utils/constants/api_constants.dart';
import 'package:easyriz/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:easyriz/features/auth/data/repositories/auth_repo_impl.dart';
import 'package:easyriz/features/auth/domain/repositories/auth_repo.dart';
import 'package:easyriz/features/auth/domain/usecases/current_user.dart';
import 'package:easyriz/features/auth/domain/usecases/user_sign_in.dart';
import 'package:easyriz/features/auth/domain/usecases/user_sign_out.dart';
import 'package:easyriz/features/auth/domain/usecases/user_sign_up.dart';
import 'package:easyriz/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:easyriz/firebase_options.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:get_it/get_it.dart';
import 'package:get_storage/get_storage.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

final sl = GetIt.instance; // sl = service locator

Future<void> initDependencies () async {
  _initAuth();
  _initUtils();
  await GetStorage.init();
  await EasyRLocalStorage.init('easyriz_storage');

  sl
  ..registerLazySingleton(() => GetStorage())
  ..registerLazySingleton(() => EasyRLocalStorage.instance())
  ..registerLazySingleton(() => AppUserCubit());

  // Skip Supabase + Firebase when no credentials are provided (e.g. integration
  // tests in CI). The app boots in a no-backend mode: auth calls will fail but
  // UI rendering and navigation tests work without real credentials.
  if (AppSecrets.supabaseUrl.isEmpty) return;

  final supabase = await Supabase.initialize(
    url: AppSecrets.supabaseUrl,
    publishableKey: AppSecrets.supabasePublishableKey,
  );

  // Firebase init — all platforms need options; web also needs FCM service worker.
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  if (!kIsWeb) {
    // google_sign_in v7 requires initialize() to be called exactly once.
    // serverClientId (the web OAuth client) is required so Google issues an
    // ID token that Supabase can verify via signInWithIdToken.
    await GoogleSignIn.instance.initialize(
      serverClientId: AppSecrets.googleServerClientId,
    );
  }

  sl.registerLazySingleton(() => supabase.client);

  // Eagerly instantiate controllers that listen to Supabase auth state so their
  // onAuthStateChange listeners are registered before any sign-in event fires.
  sl.registerSingleton<ProfilesController>(ProfilesController());
  sl.registerSingleton<SettingsController>(SettingsController());
}

void _initAuth() async {
  sl
  ..registerFactory<AuthRemoteDataSource>(() => AuthRemoteDataSourceImpl(sl()))
  ..registerFactory<AuthRepo>(() => AuthRepoImpl(sl()))
  ..registerFactory(() => UserUpdatePassword(sl()))
  ..registerFactory(() => UserDeleteAccount(sl()))
  ..registerFactory(() => UserForgotPassword(sl()))
  ..registerFactory(() => UserOTPVerifySignup(sl()))
  ..registerFactory(() => UserOTPVerifyForgotPassword(sl()))
  ..registerFactory(() => UserSignUp(sl()))
  ..registerFactory(() => UserSignIn(sl()))
  ..registerFactory(() => UserSignInWithGoogle(sl()))
  ..registerFactory(() => UserSignOut(sl()))
  ..registerFactory(() => CurrentUser(sl()))
  ..registerFactory(() => AuthMiddleware())
  ..registerLazySingleton(() => BiometricService())
  ..registerLazySingleton(() => AuthBloc(userDeleteAccount: sl(), userUpdatePassword: sl(), userForgotPassword: sl(), userOTPVerifySignup: sl(), userOTPVerifyForgotPassword: sl(), userSignUp: sl(), userSignIn: sl(), userSignInWithGoogle: sl(), currentUser: sl(), appUserCubit: sl(), userSignOut: sl()));
  
}

void _initUtils() async {
  sl
  ..registerLazySingleton(() => NetworkManager())
  ..registerLazySingleton(() => OnboardingController())
  ..registerLazySingleton(() => AddressController())
  ..registerLazySingleton(() => CheckoutController())
  ..registerLazySingleton(() => VariationController());
}