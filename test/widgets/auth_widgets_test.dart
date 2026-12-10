import 'dart:async';
import 'dart:io';

import 'package:easyriz/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:easyriz/features/auth/presentation/pages/login/widgets/login_form.dart';
import 'package:easyriz/features/auth/presentation/widgets/auth_button.dart';
import 'package:easyriz/features/auth/presentation/widgets/auth_field.dart';
import 'package:easyriz/init_dependencies.dart';
import 'package:easyriz/utils/constants/text_strings.dart';
import 'package:easyriz/utils/helpers/biometric_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:get_it/get_it.dart';
import 'package:get_storage/get_storage.dart';
import 'package:mocktail/mocktail.dart';

import 'pump_app.dart';

class _MockAuthBloc extends Mock implements AuthBloc {}

class _MockBiometric extends Mock implements BiometricService {}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late Directory tmp;

  setUpAll(() async {
    registerFallbackValue(AuthCurrentUser());
    tmp = Directory.systemTemp.createTempSync('auth_widgets');
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
      const MethodChannel('plugins.flutter.io/path_provider'),
      (call) async => tmp.path,
    );
    await GetStorage.init();
  });

  tearDownAll(() => tmp.deleteSync(recursive: true));

  group('AuthField', () {
    testWidgets('validates email, password and username variants', (tester) async {
      final formKey = GlobalKey<FormState>();
      await pumpApp(
        tester,
        Form(
          key: formKey,
          child: Column(children: [
            AuthField(prefixIcon: const Icon(Icons.mail), labelText: 'Email', controller: TextEditingController(), isEmailField: true),
            AuthField(prefixIcon: const Icon(Icons.lock), labelText: 'Pw', controller: TextEditingController(), isObscureText: true),
            AuthField(prefixIcon: const Icon(Icons.person), labelText: 'User', controller: TextEditingController()),
          ]),
        ),
      );
      expect(formKey.currentState!.validate(), isFalse);
      await tester.pump();
      expect(find.text('Email is required.'), findsOneWidget);
      expect(find.text('Password is required.'), findsOneWidget);
      expect(find.text('Username is required.'), findsOneWidget);
    });

    testWidgets('password visibility toggles', (tester) async {
      await pumpApp(
        tester,
        AuthField(prefixIcon: const Icon(Icons.lock), labelText: 'Pw', controller: TextEditingController(), isObscureText: true),
      );
      bool obscured() => tester.widget<TextField>(find.byType(TextField)).obscureText;
      expect(obscured(), isTrue);
      await tester.tap(find.byIcon(Icons.visibility_off_outlined));
      await tester.pump();
      expect(obscured(), isFalse);
      expect(find.byIcon(Icons.visibility_outlined), findsOneWidget);
    });

    testWidgets('CheckboxField toggles and shows validator error', (tester) async {
      final formKey = GlobalKey<FormState>();
      await pumpApp(
        tester,
        Form(
          key: formKey,
          child: CheckboxField(
            title: const Text('Agree'),
            validator: (v) => v == true ? null : 'Must agree',
          ),
        ),
      );
      expect(formKey.currentState!.validate(), isFalse);
      await tester.pump();
      expect(find.text('Must agree'), findsOneWidget);
      await tester.tap(find.text('Agree'));
      await tester.pump();
      expect(formKey.currentState!.validate(), isTrue);
    });
  });

  testWidgets('AuthButton shows text and calls onPressed', (tester) async {
    var taps = 0;
    await pumpApp(tester, AuthButton(buttonText: 'Go', onPressed: () => taps++));
    await tester.tap(find.text('Go'));
    expect(taps, 1);
  });

  group('EasyRLoginForm', () {
    late _MockAuthBloc bloc;
    late _MockBiometric biometric;
    late StreamController<AuthState> states;

    setUp(() async {
      Get.reset();
      await GetIt.instance.reset();
      bloc = _MockAuthBloc();
      biometric = _MockBiometric();
      states = StreamController<AuthState>.broadcast();
      when(() => bloc.state).thenReturn(AuthInitial());
      when(() => bloc.stream).thenAnswer((_) => states.stream);
      when(() => bloc.close()).thenAnswer((_) async {});
      when(() => bloc.add(any())).thenReturn(null);
      sl.registerSingleton<BiometricService>(biometric);
      await GetStorage().erase();
    });

    tearDown(() async {
      await states.close();
      await GetIt.instance.reset();
      Get.reset();
    });

    Future<void> pumpForm(WidgetTester tester) => pumpApp(
          tester,
          BlocProvider<AuthBloc>.value(value: bloc, child: const EasyRLoginForm()),
          size: const Size(500, 1600),
        );

    testWidgets('invalid input blocks sign in', (tester) async {
      when(() => biometric.canAuthenticate()).thenAnswer((_) async => false);
      await pumpForm(tester);
      await tester.tap(find.text(EasyRTexts.signIn));
      await tester.pump();
      verifyNever(() => bloc.add(any()));
      expect(find.text('Email is required.'), findsOneWidget);
    });

    testWidgets('valid input dispatches normalized AuthSignIn', (tester) async {
      when(() => biometric.canAuthenticate()).thenAnswer((_) async => false);
      await pumpForm(tester);
      final fields = find.byType(TextFormField);
      await tester.enterText(fields.at(0), 'User@Mail.com');
      await tester.enterText(fields.at(1), 'Secret123!');
      await tester.tap(find.text(EasyRTexts.signIn));
      await tester.pump();
      final event = verify(() => bloc.add(captureAny())).captured.single as AuthSignIn;
      expect(event.email, 'user@mail.com');
      expect(event.password, 'Secret123!');
    });

    testWidgets('google button dispatches AuthSignInWithGoogle', (tester) async {
      when(() => biometric.canAuthenticate()).thenAnswer((_) async => false);
      await pumpForm(tester);
      await tester.tap(find.byType(OutlinedButton).first);
      await tester.pump();
      expect(verify(() => bloc.add(captureAny())).captured.single, isA<AuthSignInWithGoogle>());
    });

    testWidgets('biometric button only appears when the device can authenticate', (tester) async {
      when(() => biometric.canAuthenticate()).thenAnswer((_) async => true);
      await pumpForm(tester);
      await tester.pump();
      expect(find.byType(OutlinedButton), findsNWidgets(2));
      await tester.tap(find.byType(OutlinedButton).last);
      await tester.pump();
      expect(verify(() => bloc.add(captureAny())).captured.single, isA<AuthBiometricSignIn>());
    });

    testWidgets('loading state replaces the form with a loader', (tester) async {
      when(() => biometric.canAuthenticate()).thenAnswer((_) async => false);
      when(() => bloc.state).thenReturn(AuthLoading());
      await pumpForm(tester);
      expect(find.byType(AuthField), findsNothing);
    });
  });
}
