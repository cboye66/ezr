import 'package:easyriz/common/core/cubits/app_user/app_user_cubit.dart';
import 'package:easyriz/common/core/use_case/use_case.dart';
import 'package:easyriz/features/auth/data/models/user_model.dart';
import 'package:easyriz/features/auth/domain/usecases/current_user.dart';
import 'package:easyriz/features/auth/domain/usecases/user_otp_verify.dart';
import 'package:easyriz/features/auth/domain/usecases/user_sign_in.dart';
import 'package:easyriz/features/auth/domain/usecases/user_sign_in_with_google.dart';
import 'package:easyriz/features/auth/domain/usecases/user_sign_out.dart';
import 'package:easyriz/features/auth/domain/usecases/user_sign_up.dart';
import 'package:easyriz/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:easyriz/features/personalization/controllers/profiles/profile_controller.dart';
import 'package:easyriz/features/personalization/controllers/settings/setting_controller.dart';
import 'package:easyriz/init_dependencies.dart';
import 'package:easyriz/utils/exceptions/failure.dart';
import 'package:easyriz/utils/helpers/biometric_service.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:get/get.dart';
import 'package:get_it/get_it.dart';
import 'package:mocktail/mocktail.dart';

class _SignIn extends Mock implements UserSignIn {}

class _SignUp extends Mock implements UserSignUp {}

class _Google extends Mock implements UserSignInWithGoogle {}

class _SignOut extends Mock implements UserSignOut {}

class _Delete extends Mock implements UserDeleteAccount {}

class _Current extends Mock implements CurrentUser {}

class _UpdatePw extends Mock implements UserUpdatePassword {}

class _Forgot extends Mock implements UserForgotPassword {}

class _OtpSignup extends Mock implements UserOTPVerifySignup {}

class _OtpForgot extends Mock implements UserOTPVerifyForgotPassword {}

class _Biometric extends Mock implements BiometricService {}

class _Profiles extends Mock implements ProfilesController {}

class _Settings extends Mock implements SettingsController {}

class _FakeParams extends Fake {}

void main() {
  final user = UserModel(id: 'u1', email: 'a@b.com', username: 'alice');

  late _SignIn signIn;
  late _SignUp signUp;
  late _Google google;
  late _SignOut signOut;
  late _Delete delete;
  late _Current current;
  late _UpdatePw updatePw;
  late _Forgot forgot;
  late _OtpSignup otpSignup;
  late _OtpForgot otpForgot;
  late _Biometric biometric;
  late _Profiles profiles;
  late _Settings settings;
  late AppUserCubit cubit;
  late AuthBloc bloc;

  setUpAll(() {
    registerFallbackValue(NoParams());
    registerFallbackValue(UserSignInParams(email: '', password: ''));
    registerFallbackValue(UserSignUpParams(email: '', username: '', password: ''));
    registerFallbackValue(UserOTPVerifyParams(email: '', otpCode: ''));
    registerFallbackValue(UserForgotPasswordParams(email: ''));
    registerFallbackValue(UserUpdatePasswordParams(password: ''));
  });

  setUp(() async {
    Get.reset();
    await GetIt.instance.reset();
    signIn = _SignIn();
    signUp = _SignUp();
    google = _Google();
    signOut = _SignOut();
    delete = _Delete();
    current = _Current();
    updatePw = _UpdatePw();
    forgot = _Forgot();
    otpSignup = _OtpSignup();
    otpForgot = _OtpForgot();
    biometric = _Biometric();
    profiles = _Profiles();
    settings = _Settings();
    cubit = AppUserCubit();

    sl.registerSingleton<BiometricService>(biometric);
    sl.registerSingleton<ProfilesController>(profiles);
    sl.registerSingleton<SettingsController>(settings);

    bloc = AuthBloc(
      userUpdatePassword: updatePw,
      userForgotPassword: forgot,
      userOTPVerifySignup: otpSignup,
      userOTPVerifyForgotPassword: otpForgot,
      userSignUp: signUp,
      userSignIn: signIn,
      userSignInWithGoogle: google,
      currentUser: current,
      appUserCubit: cubit,
      userSignOut: signOut,
      userDeleteAccount: delete,
    );
  });

  tearDown(() async {
    await bloc.close();
    await cubit.close();
    await GetIt.instance.reset();
    Get.reset();
  });

  Future<List<Type>> collect(AuthEvent event, {int count = 1}) async {
    final future = bloc.stream.take(count).map((s) => s.runtimeType).toList();
    bloc.add(event);
    return future;
  }

  test('initial state is AuthInitial', () {
    expect(bloc.state, isA<AuthInitial>());
  });

  group('sign in', () {
    test('success emits AuthSuccess and updates AppUserCubit', () async {
      when(() => signIn(any())).thenAnswer((_) async => right(user));
      final types = await collect(AuthSignIn(email: 'a', password: 'b'));
      expect(types, [AuthSuccess]);
      expect(cubit.state, isA<AppUserLoggedIn>());
    });

    test('failure emits AuthFailure with message', () async {
      when(() => signIn(any())).thenAnswer((_) async => left(Failure('nope')));
      final future = bloc.stream.first;
      bloc.add(AuthSignIn(email: 'a', password: 'b'));
      final state = await future as AuthFailure;
      expect(state.message, 'nope');
      expect(cubit.state, isA<AppUserInitial>());
    });
  });

  test('sign up success / failure', () async {
    when(() => signUp(any())).thenAnswer((_) async => right(user));
    expect(
        await collect(AuthSignUp(email: 'a', username: 'u', password: 'p')),
        [AuthSuccess]);

    when(() => signUp(any())).thenAnswer((_) async => left(Failure('dup')));
    expect(
        await collect(AuthSignUp(email: 'a', username: 'u', password: 'p')),
        [AuthFailure]);
  });

  test('google sign in emits Loading then Success', () async {
    when(() => google(any())).thenAnswer((_) async => right(user));
    expect(await collect(AuthSignInWithGoogle(), count: 2),
        [AuthLoading, AuthSuccess]);
  });

  test('google sign in failure emits Loading then Failure', () async {
    when(() => google(any())).thenAnswer((_) async => left(Failure('x')));
    expect(await collect(AuthSignInWithGoogle(), count: 2),
        [AuthLoading, AuthFailure]);
  });

  test('OTP verify signup / forgot success and failure', () async {
    when(() => otpSignup(any())).thenAnswer((_) async => right(user));
    when(() => otpForgot(any())).thenAnswer((_) async => left(Failure('bad')));
    expect(await collect(AuthOTPVerifySignup(email: 'a', otpCode: '1')),
        [AuthSuccess]);
    expect(await collect(AuthOTPVerifyForgotPassword(email: 'a', otpCode: '2')),
        [AuthFailure]);
  });

  test('forgot password success returns to AuthInitial, failure emits error',
      () async {
    when(() => forgot(any())).thenAnswer((_) async => right(null));
    // AuthInitial == AuthInitial() is a new instance, so bloc does emit it.
    expect(await collect(AuthForgotPassword(email: 'a')), [AuthInitial]);

    when(() => forgot(any())).thenAnswer((_) async => left(Failure('x')));
    expect(await collect(AuthForgotPassword(email: 'a')), [AuthFailure]);
  });

  test('update password success / failure', () async {
    when(() => updatePw(any())).thenAnswer((_) async => right(user));
    expect(await collect(AuthUpdatePassword(password: 'p')), [AuthSuccess]);
    when(() => updatePw(any())).thenAnswer((_) async => left(Failure('weak')));
    expect(await collect(AuthUpdatePassword(password: 'p')), [AuthFailure]);
  });

  test('AuthCurrentUser success / failure', () async {
    when(() => current(any())).thenAnswer((_) async => right(user));
    expect(await collect(AuthCurrentUser()), [AuthSuccess]);
    when(() => current(any())).thenAnswer((_) async => left(Failure('none')));
    expect(await collect(AuthCurrentUser()), [AuthFailure]);
  });

  group('AppStarted', () {
    test('no session → Loading then Initial', () async {
      when(() => current(any())).thenAnswer((_) async => left(Failure('none')));
      expect(await collect(AppStarted(), count: 2), [AuthLoading, AuthInitial]);
    });

    test('session + biometric enabled → AuthBiometricRequired', () async {
      when(() => current(any())).thenAnswer((_) async => right(user));
      when(() => biometric.isEnabled).thenReturn(true);
      when(() => biometric.canAuthenticate()).thenAnswer((_) async => true);
      expect(await collect(AppStarted(), count: 2),
          [AuthLoading, AuthBiometricRequired]);
    });

    test('session + biometric disabled → AuthSuccess', () async {
      when(() => current(any())).thenAnswer((_) async => right(user));
      when(() => biometric.isEnabled).thenReturn(false);
      expect(await collect(AppStarted(), count: 2), [AuthLoading, AuthSuccess]);
      expect(cubit.state, isA<AppUserLoggedIn>());
    });
  });

  group('biometric', () {
    test('AuthBiometricApproved grants access', () async {
      expect(await collect(AuthBiometricApproved(user)), [AuthSuccess]);
    });

    test('AuthBiometricSignIn success', () async {
      when(() => current(any())).thenAnswer((_) async => right(user));
      when(() => biometric.authenticate(reason: any(named: 'reason')))
          .thenAnswer((_) async => true);
      expect(await collect(AuthBiometricSignIn(), count: 2),
          [AuthLoading, AuthSuccess]);
    });

    test('AuthBiometricSignIn rejected', () async {
      when(() => current(any())).thenAnswer((_) async => right(user));
      when(() => biometric.authenticate(reason: any(named: 'reason')))
          .thenAnswer((_) async => false);
      expect(await collect(AuthBiometricSignIn(), count: 2),
          [AuthLoading, AuthFailure]);
    });

    test('AuthBiometricSignIn without session fails', () async {
      when(() => current(any())).thenAnswer((_) async => left(Failure('none')));
      expect(await collect(AuthBiometricSignIn(), count: 2),
          [AuthLoading, AuthFailure]);
      verifyNever(() => biometric.authenticate(reason: any(named: 'reason')));
    });
  });

  group('sign out / delete', () {
    setUp(() {
      when(() => settings.clearSettings()).thenReturn(null);
      when(() => profiles.clearProfile()).thenReturn(null);
    });

    test('sign out clears session and controllers', () async {
      when(() => signOut(any())).thenAnswer((_) async => right(null));
      cubit.updateUser(user);
      expect(await collect(AuthSignOut()), [AuthInitial]);
      expect(cubit.state, isA<AppUserInitial>());
      verify(() => settings.clearSettings()).called(1);
      verify(() => profiles.clearProfile()).called(1);
    });

    test('sign out failure emits AuthFailure', () async {
      when(() => signOut(any())).thenAnswer((_) async => left(Failure('x')));
      expect(await collect(AuthSignOut()), [AuthFailure]);
    });

    test('delete account success / failure', () async {
      when(() => delete(any())).thenAnswer((_) async => right(null));
      expect(await collect(AuthDeleteAccount()), [AuthInitial]);
      when(() => delete(any())).thenAnswer((_) async => left(Failure('x')));
      expect(await collect(AuthDeleteAccount()), [AuthFailure]);
    });
  });
}
