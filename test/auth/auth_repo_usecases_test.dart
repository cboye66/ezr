import 'package:easyriz/common/core/entities/user_entity.dart';
import 'package:easyriz/common/core/use_case/use_case.dart';
import 'package:easyriz/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:easyriz/features/auth/data/models/user_model.dart';
import 'package:easyriz/features/auth/data/repositories/auth_repo_impl.dart';
import 'package:easyriz/features/auth/domain/repositories/auth_repo.dart';
import 'package:easyriz/features/auth/domain/usecases/current_user.dart';
import 'package:easyriz/features/auth/domain/usecases/user_otp_verify.dart';
import 'package:easyriz/features/auth/domain/usecases/user_sign_in.dart';
import 'package:easyriz/features/auth/domain/usecases/user_sign_in_with_google.dart';
import 'package:easyriz/features/auth/domain/usecases/user_sign_out.dart';
import 'package:easyriz/features/auth/domain/usecases/user_sign_up.dart';
import 'package:easyriz/utils/exceptions/failure.dart';
import 'package:easyriz/utils/exceptions/server_exception.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';
import 'package:supabase_flutter/supabase_flutter.dart' as sb;

class MockDataSource extends Mock implements AuthRemoteDataSource {}

class MockAuthRepo extends Mock implements AuthRepo {}

final _user = UserModel(id: 'u1', email: 'a@b.com', username: 'alice');

void main() {
  group('AuthRepoImpl', () {
    late MockDataSource ds;
    late AuthRepoImpl repo;

    setUp(() {
      ds = MockDataSource();
      repo = AuthRepoImpl(ds);
    });

    Failure leftOf<T>(Either<Failure, T> e) =>
        e.match((l) => l, (_) => fail('expected Left'));
    T rightOf<T>(Either<Failure, T> e) =>
        e.match((_) => fail('expected Right'), (r) => r);

    test('signingIn returns Right(user) on success', () async {
      when(() => ds.signingIn(email: 'a@b.com', password: 'pw'))
          .thenAnswer((_) async => _user);
      final res = await repo.signingIn(email: 'a@b.com', password: 'pw');
      expect(rightOf(res).id, 'u1');
    });

    test('signingIn maps AuthException to Failure', () async {
      when(() => ds.signingIn(email: any(named: 'email'), password: any(named: 'password')))
          .thenThrow(const sb.AuthException('bad creds'));
      final res = await repo.signingIn(email: 'a', password: 'b');
      expect(leftOf(res).message, 'bad creds');
    });

    test('signingIn maps ServerException to Failure', () async {
      when(() => ds.signingIn(email: any(named: 'email'), password: any(named: 'password')))
          .thenThrow(const ServerException('server down'));
      final res = await repo.signingIn(email: 'a', password: 'b');
      expect(leftOf(res).message, 'server down');
    });

    test('signingUp delegates all fields', () async {
      when(() => ds.signingUp(
              email: 'a@b.com', password: 'pw', username: 'alice'))
          .thenAnswer((_) async => _user);
      final res = await repo.signingUp(
          email: 'a@b.com', username: 'alice', password: 'pw');
      expect(rightOf(res).username, 'alice');
    });

    test('signingInWithGoogle success and failure', () async {
      when(() => ds.signingInWithGoogle()).thenAnswer((_) async => _user);
      expect(rightOf(await repo.signingInWithGoogle()).id, 'u1');
      when(() => ds.signingInWithGoogle())
          .thenThrow(const ServerException('cancelled'));
      expect(leftOf(await repo.signingInWithGoogle()).message, 'cancelled');
    });

    test('otpVerifySignup / otpVerifyForgotPassword / updatePassword', () async {
      when(() => ds.otpVerifySignup(email: 'a', otpCode: '1'))
          .thenAnswer((_) async => _user);
      when(() => ds.otpVerifyForgotPassword(email: 'a', otpCode: '2'))
          .thenThrow(const sb.AuthException('expired'));
      when(() => ds.updatePassword(password: 'new'))
          .thenAnswer((_) async => _user);

      expect(rightOf(await repo.otpVerifySignup(email: 'a', otpCode: '1')).id, 'u1');
      expect(
          leftOf(await repo.otpVerifyForgotPassword(email: 'a', otpCode: '2')).message,
          'expired');
      expect(rightOf(await repo.updatePassword(password: 'new')).id, 'u1');
    });

    test('forgotPassword, signingOut, deleteAccount return Right(null)', () async {
      when(() => ds.forgotPassword(email: 'a')).thenAnswer((_) async {});
      when(() => ds.signingOut()).thenAnswer((_) async {});
      when(() => ds.deleteAccount()).thenAnswer((_) async {});
      expect((await repo.forgotPassword(email: 'a')).isRight(), isTrue);
      expect((await repo.signingOut()).isRight(), isTrue);
      expect((await repo.deleteAccount()).isRight(), isTrue);
    });

    test('forgotPassword, signingOut, deleteAccount map errors', () async {
      when(() => ds.forgotPassword(email: 'a'))
          .thenThrow(const sb.AuthException('f1'));
      when(() => ds.signingOut()).thenThrow(const ServerException('f2'));
      when(() => ds.deleteAccount()).thenThrow(const sb.AuthException('f3'));
      expect(leftOf(await repo.forgotPassword(email: 'a')).message, 'f1');
      expect(leftOf(await repo.signingOut()).message, 'f2');
      expect(leftOf(await repo.deleteAccount()).message, 'f3');
    });

    test('currentUser returns user, "not logged in", or mapped error', () async {
      when(() => ds.getCurrentUserData()).thenAnswer((_) async => _user);
      expect(rightOf(await repo.currentUser()).id, 'u1');

      when(() => ds.getCurrentUserData()).thenAnswer((_) async => null);
      expect(leftOf(await repo.currentUser()).message, 'User not logged in');

      when(() => ds.getCurrentUserData())
          .thenThrow(const sb.AuthException('jwt expired'));
      expect(leftOf(await repo.currentUser()).message, 'jwt expired');
    });
  });

  group('Use cases delegate to AuthRepo', () {
    late MockAuthRepo repo;
    setUp(() => repo = MockAuthRepo());

    test('UserSignIn', () async {
      when(() => repo.signingIn(email: 'e', password: 'p'))
          .thenAnswer((_) async => right(_user));
      final res = await UserSignIn(repo)(UserSignInParams(email: 'e', password: 'p'));
      expect(res.isRight(), isTrue);
      verify(() => repo.signingIn(email: 'e', password: 'p')).called(1);
    });

    test('UserSignUp', () async {
      when(() => repo.signingUp(email: 'e', username: 'u', password: 'p'))
          .thenAnswer((_) async => left(Failure('dup')));
      final res = await UserSignUp(repo)(
          UserSignUpParams(email: 'e', username: 'u', password: 'p'));
      expect(res.isLeft(), isTrue);
    });

    test('UserSignInWithGoogle / CurrentUser / UserSignOut / UserDeleteAccount',
        () async {
      when(() => repo.signingInWithGoogle()).thenAnswer((_) async => right(_user));
      when(() => repo.currentUser()).thenAnswer((_) async => right(_user));
      when(() => repo.signingOut()).thenAnswer((_) async => right(null));
      when(() => repo.deleteAccount()).thenAnswer((_) async => right(null));

      expect((await UserSignInWithGoogle(repo)(NoParams())).isRight(), isTrue);
      expect((await CurrentUser(repo)(NoParams())).isRight(), isTrue);
      expect((await UserSignOut(repo)(NoParams())).isRight(), isTrue);
      expect((await UserDeleteAccount(repo)(NoParams())).isRight(), isTrue);
    });

    test('OTP, forgot and update password use cases', () async {
      when(() => repo.otpVerifySignup(email: 'e', otpCode: '1'))
          .thenAnswer((_) async => right(_user));
      when(() => repo.otpVerifyForgotPassword(email: 'e', otpCode: '2'))
          .thenAnswer((_) async => right(_user));
      when(() => repo.forgotPassword(email: 'e'))
          .thenAnswer((_) async => right(null));
      when(() => repo.updatePassword(password: 'np'))
          .thenAnswer((_) async => right(_user));

      expect(
          (await UserOTPVerifySignup(repo)(
                  UserOTPVerifyParams(email: 'e', otpCode: '1')))
              .isRight(),
          isTrue);
      expect(
          (await UserOTPVerifyForgotPassword(repo)(
                  UserOTPVerifyParams(email: 'e', otpCode: '2')))
              .isRight(),
          isTrue);
      expect(
          (await UserForgotPassword(repo)(UserForgotPasswordParams(email: 'e')))
              .isRight(),
          isTrue);
      expect(
          (await UserUpdatePassword(repo)(UserUpdatePasswordParams(password: 'np')))
              .isRight(),
          isTrue);
    });
  });

  test('Failure has default message', () {
    expect(Failure().message, 'Unexpected Error occured.');
    expect(UserEntity(id: '1', email: 'e', username: 'u').id, '1');
  });
}
