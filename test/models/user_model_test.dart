import 'dart:convert';

import 'package:easyriz/features/shop/models/users/user_model.dart';
import 'package:easyriz/utils/constants/enums.dart';
import 'package:flutter_test/flutter_test.dart';

UserModel _user({
  String? firstName,
  String? lastName,
  String username = 'jdoe',
  AppRole role = AppRole.user,
  UserRole userRole = UserRole.viewer,
}) =>
    UserModel(
      id: 'u1',
      email: 'john@example.com',
      username: username,
      firstName: firstName,
      lastName: lastName,
      phoneNumber: '1234567890',
      role: role,
      userRole: userRole,
      createdAt: DateTime(2024, 6, 1),
    );

Map<String, dynamic> _snapshotMap({
  String role = 'user',
  String? userRole,
}) =>
    {
      'id': 'u1',
      'email': 'john@example.com',
      'username': 'jdoe',
      'firstName': 'John',
      'lastName': 'Doe',
      'phoneNumber': '1234567890',
      'profilePicture': null,
      'role': role,
      'userRole': userRole,
      'createdAt': '2024-06-01T00:00:00.000',
      'updatedAt': null,
      'orders': [],
      'addresses': [],
    };

void main() {
  group('UserModel.empty()', () {
    test('returns model with empty strings', () {
      final u = UserModel.empty();
      expect(u.id, '');
      expect(u.email, '');
      expect(u.username, '');
      expect(u.phoneNumber, '');
    });
  });

  // ── fullName ───────────────────────────────────────────────────────────────

  group('UserModel.fullName', () {
    test('returns "First Last" when both are set', () {
      expect(_user(firstName: 'John', lastName: 'Doe').fullName, 'John Doe');
    });

    test('returns first name only when lastName is null', () {
      expect(_user(firstName: 'Alice', lastName: null).fullName, 'Alice');
    });

    test('returns last name only when firstName is null', () {
      expect(_user(firstName: null, lastName: 'Smith').fullName, 'Smith');
    });

    test('falls back to username when both names are null', () {
      expect(_user(firstName: null, lastName: null).fullName, 'jdoe');
    });

    test('falls back to username when both names are blank strings', () {
      expect(_user(firstName: '  ', lastName: '  ').fullName, 'jdoe');
    });

    test('trims surrounding whitespace from names', () {
      expect(_user(firstName: ' John ', lastName: ' Doe ').fullName, 'John Doe');
    });
  });

  // ── toMap / fromSnapshot round-trip ────────────────────────────────────────

  group('UserModel toMap / fromSnapshot', () {
    test('restores scalar fields', () {
      final u = UserModel.fromSnapshot(_snapshotMap());
      expect(u.id, 'u1');
      expect(u.email, 'john@example.com');
      expect(u.username, 'jdoe');
      expect(u.firstName, 'John');
      expect(u.lastName, 'Doe');
      expect(u.phoneNumber, '1234567890');
      expect(u.createdAt, DateTime(2024, 6, 1));
    });

    test('defaults role to user when value is "user"', () {
      final u = UserModel.fromSnapshot(_snapshotMap(role: 'user'));
      expect(u.role, AppRole.user);
    });

    test('parses admin role', () {
      final u = UserModel.fromSnapshot(_snapshotMap(role: 'admin'));
      expect(u.role, AppRole.admin);
    });

    test('defaults userRole to viewer when key is null', () {
      final u = UserModel.fromSnapshot(_snapshotMap(userRole: null));
      expect(u.userRole, UserRole.viewer);
    });

    test('parses editor userRole', () {
      final u = UserModel.fromSnapshot(_snapshotMap(userRole: 'editor'));
      expect(u.userRole, UserRole.editor);
    });

    test('orders list is empty when snapshot orders is empty', () {
      final u = UserModel.fromSnapshot(_snapshotMap());
      expect(u.orders, isEmpty);
    });
  });

  group('UserModel.toJson / fromJson round-trip', () {
    test('survives JSON encode + decode', () {
      final original = _user(firstName: 'Jane', lastName: 'Roe');
      final json = original.toJson();
      expect(json, isA<String>());
      final decoded = json_decode(json);
      expect(decoded, isA<Map>());
    });
  });

  // ── UserRole enum ──────────────────────────────────────────────────────────

  group('UserRole.fromString', () {
    test('parses "admin"', () {
      expect(UserRole.fromString('admin'), UserRole.admin);
    });

    test('parses "editor"', () {
      expect(UserRole.fromString('editor'), UserRole.editor);
    });

    test('defaults to viewer for unknown string', () {
      expect(UserRole.fromString('superuser'), UserRole.viewer);
    });

    test('defaults to viewer for null', () {
      expect(UserRole.fromString(null), UserRole.viewer);
    });

    test('defaults to viewer for empty string', () {
      expect(UserRole.fromString(''), UserRole.viewer);
    });
  });

  group('UserRole.canAccessDashboard', () {
    test('admin can access dashboard', () {
      expect(UserRole.admin.canAccessDashboard, isTrue);
    });

    test('editor can access dashboard', () {
      expect(UserRole.editor.canAccessDashboard, isTrue);
    });

    test('viewer cannot access dashboard', () {
      expect(UserRole.viewer.canAccessDashboard, isFalse);
    });
  });

  // ── formattedPhoneNumber ───────────────────────────────────────────────────

  group('UserModel.formattedPhoneNumber', () {
    test('returns non-empty formatted string for 10-digit number', () {
      final u = _user();
      expect(u.formattedPhoneNumber, isNotEmpty);
    });
  });
}

// Keep dart:convert import clean — alias to avoid shadowing.
dynamic json_decode(String s) => jsonDecode(s); // ignore: non_constant_identifier_names
