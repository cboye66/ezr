import 'package:easyriz/l10n/app_localizations_en.dart';
import 'package:easyriz/l10n/app_localizations_fr.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final en = AppLocalizationsEn();
  final fr = AppLocalizationsFr();

  // ── nProducts new keys ────────────────────────────────────────────────────

  group('nProducts — new validation keys (en)', () {
    test('selectBrand is non-empty', () {
      expect(en.nProducts('selectBrand'), isNotEmpty);
    });
    test('selectCategory is non-empty', () {
      expect(en.nProducts('selectCategory'), isNotEmpty);
    });
    test('selectThumbnail is non-empty', () {
      expect(en.nProducts('selectThumbnail'), isNotEmpty);
    });
    test('variationDataError is non-empty', () {
      expect(en.nProducts('variationDataError'), isNotEmpty);
    });
    test('variationRowError contains placeholder marker #n', () {
      expect(en.nProducts('variationRowError'), contains('#n'));
    });
    test('unsavedAttributeWarning is non-empty', () {
      expect(en.nProducts('unsavedAttributeWarning'), isNotEmpty);
    });
  });

  group('nProducts — progress/completion dialog keys (en)', () {
    test('productDataAndVariations is non-empty', () {
      expect(en.nProducts('productDataAndVariations'), isNotEmpty);
    });
    test('productCategories is non-empty', () {
      expect(en.nProducts('productCategories'), isNotEmpty);
    });
    test('uploadingProduct is non-empty', () {
      expect(en.nProducts('uploadingProduct'), isNotEmpty);
    });
    test('updatingProduct is non-empty', () {
      expect(en.nProducts('updatingProduct'), isNotEmpty);
    });
    test('productCreated is non-empty', () {
      expect(en.nProducts('productCreated'), isNotEmpty);
    });
    test('productUpdated is non-empty', () {
      expect(en.nProducts('productUpdated'), isNotEmpty);
    });
  });

  group('nProducts — French equivalents', () {
    test('selectBrand fr is non-empty', () {
      expect(fr.nProducts('selectBrand'), isNotEmpty);
    });
    test('selectCategory fr is non-empty', () {
      expect(fr.nProducts('selectCategory'), isNotEmpty);
    });
    test('selectThumbnail fr is non-empty', () {
      expect(fr.nProducts('selectThumbnail'), isNotEmpty);
    });
    test('variationRowError fr contains #n', () {
      expect(fr.nProducts('variationRowError'), contains('#n'));
    });
    test('uploadingProduct fr is non-empty', () {
      expect(fr.nProducts('uploadingProduct'), isNotEmpty);
    });
    test('productCreated fr is non-empty', () {
      expect(fr.nProducts('productCreated'), isNotEmpty);
    });
  });

  // ── nMedia image-source picker keys ──────────────────────────────────────

  group('nMedia — image source picker keys (en)', () {
    test('selectImageSource is non-empty', () {
      expect(en.nMedia('selectImageSource'), isNotEmpty);
    });
    test('takePhoto is non-empty', () {
      expect(en.nMedia('takePhoto'), isNotEmpty);
    });
    test('fromGallery is non-empty', () {
      expect(en.nMedia('fromGallery'), isNotEmpty);
    });
    test('mediaLibrary is non-empty', () {
      expect(en.nMedia('mediaLibrary'), isNotEmpty);
    });
  });

  group('nMedia — image source picker keys (fr)', () {
    test('selectImageSource fr is non-empty', () {
      expect(fr.nMedia('selectImageSource'), isNotEmpty);
    });
    test('takePhoto fr is non-empty', () {
      expect(fr.nMedia('takePhoto'), isNotEmpty);
    });
    test('fromGallery fr is non-empty', () {
      expect(fr.nMedia('fromGallery'), isNotEmpty);
    });
    test('mediaLibrary fr is non-empty', () {
      expect(fr.nMedia('mediaLibrary'), isNotEmpty);
    });
  });

  // ── nDashboard new keys ───────────────────────────────────────────────────

  group('nDashboard — live stats keys (en)', () {
    test('averageSales is non-empty', () {
      expect(en.nDashboard('averageSales'), isNotEmpty);
    });
    test('activeProducts is non-empty', () {
      expect(en.nDashboard('activeProducts'), isNotEmpty);
    });
    test('noData is non-empty', () {
      expect(en.nDashboard('noData'), isNotEmpty);
    });
  });

  group('nDashboard — live stats keys (fr)', () {
    test('averageSales fr is non-empty', () {
      expect(fr.nDashboard('averageSales'), isNotEmpty);
    });
    test('activeProducts fr is non-empty', () {
      expect(fr.nDashboard('activeProducts'), isNotEmpty);
    });
  });

  // ── nOrders new column keys ───────────────────────────────────────────────

  group('nOrders — DataTable column keys (en)', () {
    test('statusColumn is non-empty', () {
      expect(en.nOrders('statusColumn'), isNotEmpty);
    });
    test('ordersColumn is non-empty', () {
      expect(en.nOrders('ordersColumn'), isNotEmpty);
    });
    test('totalsColumn is non-empty', () {
      expect(en.nOrders('totalsColumn'), isNotEmpty);
    });
  });

  group('nOrders — DataTable column keys (fr)', () {
    test('statusColumn fr is non-empty', () {
      expect(fr.nOrders('statusColumn'), isNotEmpty);
    });
    test('ordersColumn fr is non-empty', () {
      expect(fr.nOrders('ordersColumn'), isNotEmpty);
    });
    test('totalsColumn fr is non-empty', () {
      expect(fr.nOrders('totalsColumn'), isNotEmpty);
    });
  });

  // ── nFrontshop — review & rating keys ────────────────────────────────────

  group('nFrontshop — review & rating keys (en)', () {
    test('rateYourPurchases is non-empty', () {
      expect(en.nFrontshop('rateYourPurchases'), isNotEmpty);
    });
    test('ratingsFromVerifiedPurchases is non-empty', () {
      expect(en.nFrontshop('ratingsFromVerifiedPurchases'), isNotEmpty);
    });
    test('noReviewsYet is non-empty', () {
      expect(en.nFrontshop('noReviewsYet'), isNotEmpty);
    });
    test('alreadyReviewed is non-empty', () {
      expect(en.nFrontshop('alreadyReviewed'), isNotEmpty);
    });
    test('replyToReview is non-empty', () {
      expect(en.nFrontshop('replyToReview'), isNotEmpty);
    });
    test('writeYourReply is non-empty', () {
      expect(en.nFrontshop('writeYourReply'), isNotEmpty);
    });
    test('lowStock is non-empty', () {
      expect(en.nFrontshop('lowStock'), isNotEmpty);
    });
    test('lowStockWarning contains #n placeholder', () {
      expect(en.nFrontshop('lowStockWarning'), contains('#n'));
    });
  });

  group('nFrontshop — review & rating keys (fr)', () {
    test('rateYourPurchases fr is non-empty', () {
      expect(fr.nFrontshop('rateYourPurchases'), isNotEmpty);
    });
    test('noReviewsYet fr is non-empty', () {
      expect(fr.nFrontshop('noReviewsYet'), isNotEmpty);
    });
    test('alreadyReviewed fr is non-empty', () {
      expect(fr.nFrontshop('alreadyReviewed'), isNotEmpty);
    });
    test('lowStockWarning fr contains #n placeholder', () {
      expect(fr.nFrontshop('lowStockWarning'), contains('#n'));
    });
  });

  // ── nSettings — shop active/inactive keys ────────────────────────────────

  group('nSettings — shop active/inactive keys (en)', () {
    test('shopActive is non-empty', () {
      expect(en.nSettings('shopActive'), isNotEmpty);
    });
    test('shopInactive is non-empty', () {
      expect(en.nSettings('shopInactive'), isNotEmpty);
    });
    test('shopActiveDescription is non-empty', () {
      expect(en.nSettings('shopActiveDescription'), isNotEmpty);
    });
  });

  group('nSettings — shop active/inactive keys (fr)', () {
    test('shopActive fr is non-empty', () {
      expect(fr.nSettings('shopActive'), isNotEmpty);
    });
    test('shopInactive fr is non-empty', () {
      expect(fr.nSettings('shopInactive'), isNotEmpty);
    });
    test('shopActiveDescription fr is non-empty', () {
      expect(fr.nSettings('shopActiveDescription'), isNotEmpty);
    });
  });
}
