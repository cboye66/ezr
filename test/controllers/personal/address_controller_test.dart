import 'package:easyriz/data/repositories/user/address_repository.dart';
import 'package:easyriz/features/frontpersonalization/controllers/address_controller.dart';
import 'package:easyriz/features/shop/models/orders/address_model.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:mocktail/mocktail.dart';

import 'personal_support.dart';

class MockAddressRepo extends GetxController with Mock implements AddressRepository {}

AddressModel address(String id, {bool selected = false}) => AddressModel(
      id: id,
      userId: 'u1',
      name: 'N$id',
      phoneNumber: '1',
      street: 's',
      city: 'c',
      state: 'st',
      postalCode: 'p',
      country: 'cm',
      selectedAddress: selected,
    );

void main() {
  late MockAddressRepo repo;
  late AddressController controller;

  setUp(() async {
    await setUpPersonalDeps(signedInUserId: 'u1');
    repo = putRepo<AddressRepository>(MockAddressRepo()) as MockAddressRepo;
    when(() => repo.updateSelectedField(any(), any())).thenAnswer((_) async {});
    controller = AddressController();
  });

  tearDown(tearDownPersonalDeps);

  test('getAllUserAddresses selects the flagged address', () async {
    when(() => repo.fetchUserAddresses()).thenAnswer((_) async => [address('1'), address('2', selected: true)]);

    final result = await controller.getAllUserAddresses();

    expect(result.length, 2);
    expect(controller.selectedAddress.value.id, '2');
  });

  test('getAllUserAddresses falls back to the empty address when none is flagged', () async {
    when(() => repo.fetchUserAddresses()).thenAnswer((_) async => [address('1')]);

    await controller.getAllUserAddresses();

    expect(controller.selectedAddress.value.id, isNull);
    expect(controller.selectedAddress.value.userId, '');
  });

  testWidgets('getAllUserAddresses returns [] when the repository fails', (tester) async {
    await pumpLocalizedApp(tester);
    when(() => repo.fetchUserAddresses()).thenThrow(Exception('down'));

    final result = await controller.getAllUserAddresses();
    await tester.pump(const Duration(seconds: 5));

    expect(result, isEmpty);
  });

  testWidgets('selectAddress unselects the previous address and selects the new one', (tester) async {
    await pumpLocalizedApp(tester);
    controller.selectedAddress.value = address('1', selected: true);
    final next = address('2');

    late int code;
    await tester.runAsync(() async => code = await controller.selectAddress(next));
    await tester.pump(const Duration(seconds: 1));

    expect(code, 0);
    expect(next.selectedAddress, isTrue);
    expect(controller.selectedAddress.value.id, '2');
    verify(() => repo.updateSelectedField('1', false)).called(1);
    verify(() => repo.updateSelectedField('2', true)).called(1);
  });

  testWidgets('selectAddress returns 1 for an address without id', (tester) async {
    await pumpLocalizedApp(tester);
    final unsaved = address('x')..id = null;

    late int code;
    await tester.runAsync(() async => code = await controller.selectAddress(unsaved));
    await tester.pump(const Duration(seconds: 5));

    expect(code, 1);
    // The loading dialog opened by selectAddress is never closed on failure (latent bug); tear the tree down cleanly.
    Get.closeAllSnackbars();
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 5));
  });

  test('resetFormFields clears every text field', () {
    controller.name.text = 'a';
    controller.phoneNumber.text = 'b';
    controller.street.text = 'c';
    controller.postalCode.text = 'd';
    controller.state.text = 'e';
    controller.city.text = 'f';
    controller.country.text = 'g';

    controller.resetFormFields();

    for (final c in [controller.name, controller.phoneNumber, controller.street, controller.postalCode, controller.state, controller.city, controller.country]) {
      expect(c.text, isEmpty);
    }
  });
}
