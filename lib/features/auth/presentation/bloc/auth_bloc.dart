import 'package:easyriz/common/core/use_case/use_case.dart';
import 'package:easyriz/features/auth/domain/usecases/user_otp_verify.dart';
import 'package:easyriz/features/auth/domain/usecases/user_sign_in_with_google.dart';
import 'package:easyriz/features/frontpersonalization/controllers/notification_controller.dart';
import 'package:easyriz/features/personalization/controllers/profiles/profile_controller.dart';
import 'package:easyriz/features/personalization/controllers/settings/setting_controller.dart';
import 'package:easyriz/utils/helpers/biometric_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:easyriz/features/auth/domain/usecases/current_user.dart';
import 'package:easyriz/features/auth/domain/usecases/user_sign_in.dart';
import 'package:easyriz/features/auth/domain/usecases/user_sign_out.dart';
import 'package:easyriz/features/auth/domain/usecases/user_sign_up.dart';
import 'package:easyriz/common/core/cubits/app_user/app_user_cubit.dart';
import 'package:easyriz/common/core/entities/user_entity.dart';
import 'package:easyriz/init_dependencies.dart';
import 'package:get/get.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final UserUpdatePassword _userUpdatePassword;
  final UserForgotPassword _userForgotPassword;
  final UserOTPVerifySignup _userOTPVerifySignup;
  final UserOTPVerifyForgotPassword _userOTPVerifyForgotPassword;
  final UserSignUp _userSignUp;
  final UserSignIn _userSignIn;
  final UserSignInWithGoogle _userSignInWithGoogle;
  final UserSignOut _userSignOut;
  final CurrentUser _currentUser;
  final AppUserCubit _appUserCubit;
  final UserDeleteAccount _userDeleteAccount;
  AuthBloc({required UserUpdatePassword userUpdatePassword, required UserForgotPassword userForgotPassword, required UserOTPVerifySignup userOTPVerifySignup, required UserOTPVerifyForgotPassword userOTPVerifyForgotPassword, required UserSignUp userSignUp, required UserSignIn userSignIn, required UserSignInWithGoogle userSignInWithGoogle, required CurrentUser currentUser, required AppUserCubit appUserCubit, required UserSignOut userSignOut, required UserDeleteAccount userDeleteAccount})  :
    _userDeleteAccount = userDeleteAccount,
    _userUpdatePassword = userUpdatePassword,
    _userForgotPassword = userForgotPassword,
    _userOTPVerifySignup = userOTPVerifySignup,
    _userOTPVerifyForgotPassword = userOTPVerifyForgotPassword,
    _userSignUp = userSignUp,
    _userSignIn = userSignIn,
    _userSignInWithGoogle = userSignInWithGoogle,
    _userSignOut = userSignOut,
    _currentUser = currentUser,
    _appUserCubit = appUserCubit,
    super(AuthInitial()) {
    on<AuthUpdatePassword>(_onAuthUpdatePassword);
    on<AuthForgotPassword>(_onAuthForgotPassword);
    on<AuthOTPVerifySignup>(_onAuthOTPVerifySignup);
    on<AuthOTPVerifyForgotPassword>(_onAuthOTPVerifyForgotPassword);
    on<AuthSignUp>(_onAuthSignUp);
    on<AuthSignIn>(_onAuthSignIn);
    on<AuthSignInWithGoogle>(_onAuthSignInWithGoogle);
    on<AuthBiometricApproved>(_onAuthBiometricApproved);
    on<AuthBiometricSignIn>(_onAuthBiometricSignIn);
    on<AuthSignOut>(_onAuthSignOut);
    on<AuthCurrentUser>(_onAuthCurrentUser);
    on<AuthDeleteAccount>(_onAuthDeleteAccount);
    on<AppStarted>(_onAppStarted);
  }

  void _onAppStarted(AppStarted event, Emitter<AuthState> emit) async {
    emit(AuthLoading());
    final res = await _currentUser(NoParams());

    await res.fold(
      (l) async => emit(AuthInitial()),
      (user) async {
        final biometricService = sl<BiometricService>();
        if (biometricService.isEnabled && await biometricService.canAuthenticate()) {
          emit(AuthBiometricRequired(user));
        } else {
          _emitAuthSuccess(user, emit);
        }
      },
    );
  }

  void _onAuthSignInWithGoogle(AuthSignInWithGoogle event, Emitter<AuthState> emit) async {
    emit(AuthLoading());
    final res = await _userSignInWithGoogle(NoParams());
    res.fold(
      (l) => emit(AuthFailure(l.message)),
      (user) => _emitAuthSuccess(user, emit),
    );
  }

  void _onAuthBiometricApproved(AuthBiometricApproved event, Emitter<AuthState> emit) {
    _emitAuthSuccess(event.user, emit);
  }

  void _onAuthBiometricSignIn(AuthBiometricSignIn event, Emitter<AuthState> emit) async {
    emit(AuthLoading());
    final res = await _currentUser(NoParams());
    await res.fold(
      (l) async => emit(AuthFailure('No saved session. Please sign in with your password.')),
      (user) async {
        final biometricService = sl<BiometricService>();
        final ok = await biometricService.authenticate(reason: 'Sign in to EasyRiz');
        if (ok) {
          _emitAuthSuccess(user, emit);
        } else {
          emit(AuthFailure('Biometric authentication failed.'));
        }
      },
    );
  }

  void _onAuthSignUp(AuthSignUp event, Emitter<AuthState> emit) async {
    //emit(AuthLoading());
    final res = await _userSignUp(UserSignUpParams(
        email: event.email,
        username: event.username,
        password: event.password));

    res.fold((l) => emit(AuthFailure(l.message)), (user) {
      _emitAuthSuccess(user, emit); // emit(AuthSuccess(user))
      //  gt.Get.to(() => const SignInPage(), transition: gt.Transition.fade, duration: const Duration(seconds: 1));
    });
  }

  void _onAuthOTPVerifySignup(AuthOTPVerifySignup event, Emitter<AuthState> emit) async {
    //emit(AuthLoading());
    final res = await _userOTPVerifySignup(
        UserOTPVerifyParams(email: event.email, otpCode: event.otpCode));

    res.fold((l) => emit(AuthFailure(l.message)), (user) {
      _emitAuthSuccess(user, emit); // emit(AuthSuccess(user))
      //  gt.Get.to(() => const SignInPage(), transition: gt.Transition.fade, duration: const Duration(seconds: 1));
    });
  }

    void _onAuthOTPVerifyForgotPassword(AuthOTPVerifyForgotPassword event, Emitter<AuthState> emit) async {
    //emit(AuthLoading());
    final res = await _userOTPVerifyForgotPassword(
        UserOTPVerifyParams(email: event.email, otpCode: event.otpCode));

    res.fold((l) => emit(AuthFailure(l.message)), (user) {
      _emitAuthSuccess(user, emit); // emit(AuthSuccess(user))
      //  gt.Get.to(() => const SignInPage(), transition: gt.Transition.fade, duration: const Duration(seconds: 1));
    });
  }


  void _onAuthUpdatePassword (AuthUpdatePassword event, Emitter<AuthState> emit) async {
    //emit(AuthLoading());
    final res = await _userUpdatePassword(
      UserUpdatePasswordParams(password: event.password)
    );
    
    res.fold(
      (l) => emit(AuthFailure(l.message)), 
      (user) { _emitAuthSuccess(user, emit);
        //  gt.Get.to(() => const SignInPage(), transition: gt.Transition.fade, duration: const Duration(seconds: 1));
      }
    );
  }

  void _onAuthForgotPassword (AuthForgotPassword event, Emitter<AuthState> emit) async {
    //emit(AuthLoading());
    final res = await _userForgotPassword(
      UserForgotPasswordParams(email: event.email)
    );
    
    res.fold(
      (l) => emit(AuthFailure(l.message)), 
      (_) { emit(AuthInitial()); // emit(AuthSuccess(user))
        //  gt.Get.to(() => const SignInPage(), transition: gt.Transition.fade, duration: const Duration(seconds: 1));
      }
    );
  }

  void _onAuthSignIn (AuthSignIn event, Emitter<AuthState> emit) async {
    //emit(AuthLoading());
    final res = await _userSignIn(
        UserSignInParams(email: event.email, password: event.password));

    res.fold((l) => emit(AuthFailure(l.message)), (user) {
      _emitAuthSuccess(user, emit); // emit(AuthSuccess(user))
      // gt.Get.off(() => const CarSearchPage(), transition: gt.Transition.fade, duration: const Duration(seconds: 1));
    });
  }

  void _onAuthSignOut(AuthSignOut event, Emitter<AuthState> emit) async {
    // Remove FCM token before signing out
    if (Get.isRegistered<NotificationController>()) {
      await NotificationController.instance.removeTokenOnSignOut();
    }
    final res = await _userSignOut(NoParams());
    _appUserCubit.updateUser(null);
    SettingsController.instance.clearSettings();
    ProfilesController.instance.clearProfile();
    res.fold(
      (l) => emit(AuthFailure(l.message)),
      (user) => emit(AuthInitial()),
    );
  }

  void _onAuthDeleteAccount(AuthDeleteAccount event, Emitter<AuthState> emit) async {
    //emit(AuthLoading());

    final res = await _userDeleteAccount(NoParams());
    _appUserCubit.updateUser(null);
    SettingsController.instance.clearSettings();
    ProfilesController.instance.clearProfile();
    res.fold(
      (l) => emit(AuthFailure(l.message)),
      (user) {
        emit(AuthInitial());
        // gt.Get.off(BaseRoutes.appHome,
        //     transition: gt.Transition.fade,
        //     duration: const Duration(seconds: 1));
        //gt.Get.off(() => const SignInPage(), transition: gt.Transition.fade, duration: const Duration(seconds: 1));
      },
    );
  }

  void _onAuthCurrentUser(
      AuthCurrentUser event, Emitter<AuthState> emit) async {
    //emit(AuthLoading());
    final res = await _currentUser(NoParams());

    res.fold((l) => emit(AuthFailure(l.message)),
        (user) => _emitAuthSuccess(user, emit) // emit(AuthSuccess(user))
        );
  }

  void _emitAuthSuccess(UserEntity user, Emitter<AuthState> emit) async {
    _appUserCubit.updateUser(user);
    emit(AuthSuccess(user));
    // Register FCM token after successful auth
    if (Get.isRegistered<NotificationController>()) {
      NotificationController.instance.requestPermissionAndRegisterToken();
    }
  }
}
