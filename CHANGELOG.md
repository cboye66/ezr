# Changelog

All notable changes to EasyRiz are documented here.
Format follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/).

## [Unreleased]

## [2.3.2+16] - 2026-12-19

### Added

- **Firebase web support** — ran `flutterfire configure` to generate `lib/firebase_options.dart` with platform-specific Firebase options; `Firebase.initializeApp()` now passes `DefaultFirebaseOptions.currentPlatform` on all platforms (Android, iOS, web); web previously showed a red "Firebase has not been correctly initialized" error on launch; `web/firebase-messaging-sw.js` service worker generated for FCM web support

### Fixed

- **Web launch error** — `firebase_core` JS SDK loaded on web but had no config because `Firebase.initializeApp()` was guarded behind `if (!kIsWeb)`; removed the guard and always pass `DefaultFirebaseOptions.currentPlatform`

## [2.3.1+15] - 2026-12-10

### Added

- **Extended test suite** — 922 tests now pass (up from 621); new coverage across auth BLoC (`AuthBloc`, `AppUserCubit`, use-case tests), all GetX controllers (front-shop, admin/personal panel, notifications, addresses), all data repositories, widget smoke tests for admin, auth, shopper, and common widget trees, and utility tests for `DeviceUtility`, `NetworkManager`, `BiometricService`, and constants
- **`material_ui` direct dependency** — added `material_ui: ^1.0.0` to pubspec.yaml to resolve type-identity conflicts introduced by `data_table_2` v3

### Fixed

- **`data_table_2` v3 migration** — resolved 123 `flutter analyze` errors caused by `material_ui` (a transitive dep of `data_table_2` v3) re-exporting its own `DataColumn`, `DataRow`, `DataCell`, `DataTableSource` types that conflict with Flutter's; fixed by importing `material_ui` directly and hiding Flutter's conflicting types in both wrapper widgets (`EasyRDataTable`, `EasyRPaginatedDataTable`) and all 10 table-source files; changed all `DataRow? getRow()` overrides to `DataRow2?`; replaced 4 plain `DataColumn(...)` usages in `dashboard_desktop.dart` with `DataColumn2`
- **`local_auth` v3 breaking change** — `AuthenticationOptions(biometricOnly: true)` removed; replaced with `biometricOnly: true` as a direct named parameter on `authenticate()` in `BiometricService`
- **`flutter_local_notifications` v23 breaking change** — `show()` and `initialize()` switched from positional to named-only parameters; updated `NotificationController` accordingly
- **`flutter_rating_bar` v5 deprecation** — replaced deprecated `RatingBarIndicator` with `RatingBar(onRatingUpdate: null, items: RatingItems(...))` in `EasyRatingBarIndicator`

## [2.3.0+14] - 2026-12-02

### Added

- **Mock-based unit tests** — 7 new test files covering `AuthRemoteDataSourceImpl`, `UserRepository`, `OrderRepository`, `ProductRepository`, `CouponRepository`, `SettingsRepository`, and `ProfilesRepository`; 417 tests total now pass; uses `FakeFilterBuilder`/`FakeTransformBuilder` Fake classes to reliably stub the postgrest fluent-builder chain without mocktail type-parameter mismatches
- **CI test workflow** — `.github/workflows/tests.yml` runs unit & widget tests on every push/PR; integration test jobs (Chrome headless + Android emulator) run on `main` pushes without real Supabase credentials
- **Local development setup** — README "Local development setup" section documents `--dart-define` flags for `SUPABASE_URL`, `SUPABASE_ANON_KEY`, `SUPABASE_PUBLISHABLE_KEY`, with shell alias (`flutter-run`, `flutter-run-web`, `flutter-build`), VS Code `launch.json`, and Android Studio run-configuration examples

### Fixed

- **Auth `userId` vs `id` column mismatch** — `AuthRemoteDataSourceImpl.getCurrentUserData` was filtering `profiles` by `.eq("id", ...)` (the bigint PK) instead of `.eq("userId", ...)` (the Auth UUID); caused a Postgres `22P02 invalid input syntax for type bigint` error on every app start and after Google sign-in
- **`UserModel.fromJson` wrong field** — `fromJson` read `map['id']` (bigint PK string `"1"`) instead of `map['userId']` (Auth UUID); `AppUserCubit` was receiving the wrong identity; fixed to `map['userId'] ?? map['id'] ?? ''`
- **Repository `supabaseClient` testability** — changed `final SupabaseClient supabaseClient = sl()` to a getter `SupabaseClient get supabaseClient => sl()` in `UserRepository`, `OrderRepository`, `ProductRepository`, `CouponRepository`, `SettingsRepository`, and `ProfilesRepository` so test subclasses can inject a mock client

## [2.2.1+13] - 2026-12-01

### Added

- **Native splash screen** — `flutter_native_splash` configured with the EasyRiz logo on a white background; generates Android drawables (all densities + dark mode + Android 12 `values-v31`), iOS `LaunchScreen.storyboard`, and replaces the 1×1 placeholder `LaunchImage` assets
- **First-install preferences screen** — new `PreferencesScreen` shown once after onboarding; lets users pick their preferred currency (from the 5 supported: FCFA, EUR, USD, CAD, CHF) and language (English / French) before reaching login; choices written to `GetStorage` using the same keys `ProfilesController` reads on `onInit`; a `ShouldPickPreferences` flag in `GetStorage` ensures it only appears once
- **Coupon management** (admin panel) — full CRUD: `CouponsScreen`, `CreateCouponScreen`, `EditCouponScreen`; `CouponController`, `CreateCouponController`, `EditCouponController`; `CouponModel` with fields for discount type, value, expiry, usage limits, per-user limit, percentage cap, shop/product/category restrictions; `CouponRepository`; routes `/coupons`, `/create-coupon`, `/edit-coupon` wired with `AuthMiddleware`; sidebar entry under admin navigation
- **Admin reviews screen** — `AdminReviewsScreen` refactored to use `EResponsiveTemplate2` with sidebar layout; shop owner can view all reviews for their products and reply or edit replies inline
- **Localization** — 5 previously hardcoded strings now translated (EN + FR): "Good day for shopping?", "Window shopping is harmless", "Search products ...", "Search brands ...", "Check products by shop"; `EasyRAreaSectionHeading.buttonTitle` now nullable and falls back to the localized `viewAll` key so all call sites get the correct language automatically

### Fixed

- **Reviews sidebar link** — clicking Reviews in the admin sidebar no longer opened an empty page; root cause was `AdminReviewsScreen` being a bare `Scaffold` instead of using `EResponsiveTemplate2`, rendering outside the admin shell
- **Admin table images** — product thumbnail, brand image, category image, and banner image in admin data tables now use `BoxFit.cover` and `padding: EasyRSizes.xs / 2` so images fill their cells instead of letterboxing
- **Coupon sidebar redirect** — clicking Coupons in the sidebar was redirecting to the home page; fixed by adding a null/empty `userRole` guard in `AuthMiddleware` (redirects to splash instead of `appHome`) and converting `SplashScreen` to `StatefulWidget` with an `initState` check that immediately navigates to dashboard if `AuthBloc` is already in `AuthSuccess`
- **Coupon unbounded height** — `RenderCustomMultiChildLayoutBox` exception caused by a `Scaffold` nested inside the admin layout's `SingleChildScrollView`; removed the extra `Scaffold` wrapper from all three coupon desktop screens
- **Create/edit coupon navigation** — saving a new coupon now navigates to the Coupons table; previously `CouponController.instance` threw if not yet registered, silently swallowing the exception; guarded with `Get.isRegistered<CouponController>()` and replaced `Get.back()` with `Get.toNamed(BaseRoutes.coupons)`
- **Coupon breadcrumbs** — breadcrumb items were passed as display strings instead of route constants; fixed to pass `BaseRoutes.coupons` so tapping navigates correctly
- **Duplicate GlobalKey** — `CouponTableSource` was recreated on every `Obx` rebuild; `CouponTable` converted to `StatefulWidget` with a stable `_source` instance in `initState`
- **`ListTile` invisible ink warning** — expiry `ListTile` and active `SwitchListTile` in coupon forms wrapped in `Material(color: Colors.transparent)`
- **Coupon discount type/value layout** — discount type dropdown and value field now rendered on separate rows in both create and edit coupon forms (previously side-by-side in a `Row`)
- **`isLoading` stuck at true** — `EasyRBaseController.fetchData()` only reset `isLoading` when items were non-empty; now always resets in a `finally` block
- **Onboarding skip** — `skipOnboarding()` previously navigated to dashboard directly, bypassing the new preferences screen; now routes to `BaseRoutes.preferences`

## [2.1.0+12] - 2026-11-30

### Added

- **Product visibility field** — products can now be set to `Published` (visible to customers) or `Hidden` when creating a new product; visibility is stored as a `visibility` column on the `products` table (migration: `ALTER TABLE products ADD COLUMN IF NOT EXISTS "visibility" text NOT NULL DEFAULT 'published';`)
- `ProductVisibility` enum (`published` / `hidden`) in `enums.dart`; `ProductModel` carries a `visibility` field, defaulting to `published`
- Visibility toggle widget in the new-product form — two `RadioListTile` options wired to `CreateProductController.productVisibility`
- Front-shopper product queries now filter by `visibility = 'published'`: `getFeaturedProducts`, `getAllFeaturedProducts`, `getProductsForBrand`, `getProductsForShop`, `getShopProductCounts`, `getFavouritesProducts`, `fetchProductById`

### Changed

- **Profile session handling** — `ProfilesController` and `SettingsController` are now eagerly initialised (`registerSingleton`) so their Supabase `onAuthStateChange` listeners are live before any sign-in event fires
- Both controllers subscribe to `AuthChangeEvent.signedIn` → reload data, `AuthChangeEvent.signedOut` → clear data (`clearProfile()` / `clearSettings()`)
- **Profile edit button** — the trailing edit icon in `UserProfileTile` is now active when a user is logged in and null (non-interactive) when not; the active/inactive condition is unified with the logout/login condition (`settingsController.settings.value.userId.isNotEmpty`)
- **Logout navigation** — after signing out, the app navigates to the login screen (`BaseRoutes.login`) rather than the app-home route, ensuring the `BlocSelector` auth gate re-runs correctly; applied to `LogoutWidget`, admin sidebar, and the front-profile delete-account flow
- **Admin panel header** — search `TextFormField` (desktop) and search + bell icon buttons (mobile) removed from `header_one.dart`; the header now shows only the page title and nav/menu actions
- **Brand field focus-loss behaviour** — selecting a brand and then clicking elsewhere commits the selection; typing an exact brand name and blurring commits it; partial / unrecognised text with no prior selection clears the field; partial text when a brand was already selected restores the prior brand name
- Brand and category widgets in the new-product form now use `Get.find<CreateProductController>()` instead of `Get.put(...)`, preventing controller re-creation (and brand reset) when categories are selected
- Front-shopper avatar on the profile screen replaced with `EasyRImageUploader` wired to `controller.updateProfileImage()`
- `ListTile` suggestions in the brand `TypeAheadField` and `RadioListTile` items in the visibility widget use `tileColor: Colors.transparent` to suppress ink-splash warnings inside opaque containers
- Currency dropdown in `product_stock_pricing.dart` moved into a shared `Row` with `Expanded` children to fix a `RenderFlex` overflow

### Fixed

- Brand field reset when selecting categories in the new-product form (root cause: `Get.put` in child widget build methods)
- `RenderFlex` overflow in the product stock/pricing widget on narrow screens
- `ListTile` background colour / ink splash `assert` warning in the brand suggestion list and visibility radio tiles
- Logout leaving stale username and avatar on the profile tile (resolved by `clearProfile()` / `clearSettings()` on `signedOut`)
- Profile edit button remaining inactive after login (resolved by eager controller init and `onAuthStateChange` listener)
- `DropdownButtonFormField` deprecation: `value:` → `initialValue:`

## [2.0.0+8] - 2026-11-28

### Added

- **Push notifications via Firebase Cloud Messaging** — shoppers receive push notifications for order updates; bell icon with unread badge on home appbar; in-app notifications screen with mark-all-read; FCM token saved on sign-in and removed on sign-out
- `NotificationModel`, `NotificationRepository`, `NotificationController` — full notification lifecycle management
- `/notifications` route (authenticated)
- `device_tokens` and `notifications` Supabase tables with RLS policies; Edge Function `send-push-notification` sends FCM and persists to `notifications`
- **Multi-currency support** — products now carry a `currency` field; shoppers pick a preferred currency in their profile and all product lists filter accordingly
- **Per-shop order status** — orders with items from multiple shops now track a `shopStatuses` map; each retailer can update only their own shop's status; shopper order detail groups items by shop and shows the per-shop status
- **Verified-purchase product reviews** — shoppers can review products they have actually bought; entry point from order detail screen; average rating and breakdown shown on product review screen
- **Retailer review replies** — shop owners can reply to reviews from a new Reviews screen accessible from the admin sidebar
- **Admin Reviews screen** — lists all reviews for the retailer's shop with reply / edit-reply actions
- `shopStatuses` (JSONB) column on the `orders` table (run migration: `ALTER TABLE orders ADD COLUMN IF NOT EXISTS "shopStatuses" JSONB NOT NULL DEFAULT '{}';`)
- `reviews` table with `userId` (UUID), `productId`, `orderId`, `rating`, `comment`, `replyText`, `replyAt`, `replyBy` columns and RLS policies
- `currency` column on `products`, `orders`, `profiles`, and `settings` tables (migration: `ALTER TABLE <table> ADD COLUMN IF NOT EXISTS currency TEXT NOT NULL DEFAULT 'FCFA';`)
- `preferredCurrency` column on `profiles` table
- `EasyRCurrencies` constants (`lib/utils/constants/currencies.dart`) — supported currency list and default
- `ReviewModel`, `ReviewRepository`, `ReviewController` — full review CRUD with purchase verification
- Currency-aware empty-state messages throughout shopper screens: home, store category tabs, sub-categories, brands list, brand products, shops list, shop products (`noCurrencyProducts` and `noCurrencyProductsIn` localisation keys in EN + FR)
- Currency dropdown on product create / edit forms (admin)
- Currency picker in shopper profile screen
- `/reviews` route and sidebar entry for the admin panel
- 153 unit tests across models and utils (validators, formatters, pricing, enums, all major models)

### Changed

- Retailer order list now shows only orders containing at least one item from their shop (filtered by `businessName`); empty `businessName` shows no orders
- Shopper order detail groups items by shop with a per-shop status chip
- Home screen featured products now load on `onInit` (were only reloading on currency change, causing a blank state on first launch)
- `Remember Me` on the login form now pre-fills the saved email on next launch using `GetStorage`
- Product review screen requires a `productId` and loads real reviews with aggregate rating breakdown; "Write a Review" button only shown to verified purchasers
- `EasyRProductPriceText` default `currencySign` changed from `'FCFA '` to `''`; callers pass the product's currency explicitly
- Admin / retailer order status update: admins update the global `status`; retailers update `shopStatuses[businessName]` with lazy seeding for pre-existing orders
- Media uploader gallery picker now selects multiple images on mobile (was single-image only); camera picker remains single
- Media uploader folder-selector row no longer overflows on narrow screens
- iOS minimum deployment target set to 15.0 in Podfile (required by Firebase SDK)

### Fixed

- Home screen showed "No products available in FCFA" immediately on launch despite products existing — `fetchFeaturedProducts()` was never called on `onInit`
- Sub-category screen silently showed blank content when no products matched the selected currency — now shows a per-sub-category message
- `reviews` table `userId` column type corrected to `UUID` (was `TEXT`, incompatible with `auth.users.id` FK)
- Media uploader `RenderFlex` overflow on the folder-selector row (fixed-width `SizedBox` replaced with `ConstrainedBox(maxWidth)` + `Expanded` layout)
- Stray `SizedBox(height: ...)` spacer inside a horizontal `Row` in the media uploader (changed to `width`)
