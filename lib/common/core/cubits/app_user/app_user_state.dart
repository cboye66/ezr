part of 'app_user_cubit.dart';

@immutable
sealed class AppUserState {
  const AppUserState();
}

final class AppUserInitial extends AppUserState {}
final class AppUserLoggedIn extends AppUserState {
  final UserEntity userEntity; 

  const AppUserLoggedIn(this.userEntity);
}

// core cannot depend other features