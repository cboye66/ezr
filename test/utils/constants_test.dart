import 'package:easyriz/utils/constants/currencies.dart';
import 'package:easyriz/utils/constants/enums.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('EasyRCurrencies', () {
    test('defaultCurrency is FCFA', () {
      expect(EasyRCurrencies.defaultCurrency, 'FCFA');
    });

    test('supported list contains FCFA', () {
      expect(EasyRCurrencies.supported, contains('FCFA'));
    });

    test('supported list contains EUR, USD, CAD, CHF', () {
      expect(EasyRCurrencies.supported, containsAll(['EUR', 'USD', 'CAD', 'CHF']));
    });

    test('supported has exactly 5 entries', () {
      expect(EasyRCurrencies.supported.length, 5);
    });

    test('defaultCurrency is in supported list', () {
      expect(EasyRCurrencies.supported, contains(EasyRCurrencies.defaultCurrency));
    });
  });

  group('UserRole.fromString', () {
    test('parses admin', () {
      expect(UserRole.fromString('admin'), UserRole.admin);
    });
    test('parses editor', () {
      expect(UserRole.fromString('editor'), UserRole.editor);
    });
    test('defaults to viewer for unknown string', () {
      expect(UserRole.fromString('unknown'), UserRole.viewer);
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

  group('OrderStatus enum', () {
    test('all statuses are distinct', () {
      final statuses = OrderStatus.values.toSet();
      expect(statuses.length, OrderStatus.values.length);
    });
    test('contains pending, processing, shipped, delivered, cancelled', () {
      expect(OrderStatus.values, containsAll([
        OrderStatus.pending,
        OrderStatus.processing,
        OrderStatus.shipped,
        OrderStatus.delivered,
        OrderStatus.cancelled,
      ]));
    });
  });

  group('ProductType enum', () {
    test('toString of single matches expected string used in comparisons', () {
      expect(ProductType.single.toString(), 'ProductType.single');
    });
    test('toString of variable matches expected string', () {
      expect(ProductType.variable.toString(), 'ProductType.variable');
    });
  });

  group('MediaCategory enum', () {
    test('has 6 values', () {
      expect(MediaCategory.values.length, 6);
    });
  });
}
