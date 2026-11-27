import 'package:easyriz/utils/helpers/pricing_calculator.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('EasyRPricingCalculator.calculateTotalPrice', () {
    test('returns product price when tax and shipping are zero', () {
      // Current implementation returns 0 tax and 0 shipping for all locations.
      final total = EasyRPricingCalculator.calculateTotalPrice(100.0, 'anywhere');
      expect(total, 100.0);
    });

    test('handles zero price', () {
      final total = EasyRPricingCalculator.calculateTotalPrice(0.0, 'anywhere');
      expect(total, 0.0);
    });

    test('handles large price', () {
      final total = EasyRPricingCalculator.calculateTotalPrice(999999.99, 'US');
      expect(total, 999999.99);
    });
  });

  group('EasyRPricingCalculator.calculateShippingCost', () {
    test('returns "0" for any location', () {
      expect(EasyRPricingCalculator.calculateShippingCost(50.0, 'US'), '0');
    });
  });

  group('EasyRPricingCalculator.calculateTax', () {
    test('returns "0" for any location', () {
      expect(EasyRPricingCalculator.calculateTax(100.0, 'US'), '0');
    });
  });

  group('EasyRPricingCalculator.getTaxRateForLocation', () {
    test('returns 0.0 for any location', () {
      expect(EasyRPricingCalculator.getTaxRateForLocation('FR'), 0.0);
    });
  });

  group('EasyRPricingCalculator.getShippingCost', () {
    test('returns 0.0 for any location', () {
      expect(EasyRPricingCalculator.getShippingCost('CM'), 0.0);
    });
  });
}
