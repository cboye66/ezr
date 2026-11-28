# AGENTS.md — EasyRiz Codebase Guide

This document is the authoritative reference for AI agents working on this codebase.
Read it fully before making any changes.

---

## Project Overview

EasyRiz is a Flutter e-commerce platform (v1.3.2+7) that targets Android, iOS, and Web.
It serves two distinct user types from a single codebase:

- **Shoppers**: browse products, add to cart, checkout, track orders, manage wishlists, view shops
- **Shop owners / admins**: manage products, categories, brands, banners, orders, customers, media via a dashboard

**Tech stack:**
- Flutter >=3.3 / Dart >=3.3
- Backend: Supabase (Postgres DB, Auth, Storage, Edge Functions)
- State management: flutter_bloc (auth feature) + GetX (all other features) — mixed, see Architecture
- DI: get_it (auth layer) + GetX service locator (everything else)
- Local storage: get_storage (preferences), custom EasyRLocalStorage wrapper (cart persistence)
- Localizations: flutter_localizations + ARB files (English + French)

---

## Architecture Overview

### Dual State Management (Critical)

The codebase uses two state management systems simultaneously:

**1. BLoC + Clean Architecture** — used only in `features/auth/`
- Layers: data (datasources, models, repositories) → domain (entities, use cases, repository interfaces) → presentation (bloc, pages)
- DI via get_it (`init_dependencies.dart`)
- `AuthBloc` handles all authentication events/states
- `AppUserCubit` (in `common/core/`) bridges the BLoC auth state to the rest of the app

**2. GetX** — used in all other features
- `GetxController` subclasses with `Rx` observables
- `Obx()` for reactive UI
- `Get.put()` / `Get.find()` / `ControllerName.instance` for access
- `GetMaterialApp` as the app root (from get package)

The root widget (`app.dart`) combines both: it uses `BlocSelector<AppUserCubit>` to determine login state inside a `GetMaterialApp`. This is intentional but represents architectural debt.

**Rule:** When adding new features, use GetX to match the dominant pattern. Do not introduce more BLoC modules unless refactoring auth specifically.

### Clean Architecture (auth feature only)

```
features/auth/
  data/
    datasources/   # AuthRemoteDataSourceImpl — calls Supabase directly
    models/        # UserModel (extends UserEntity)
    repositories/  # AuthRepoImpl
  domain/
    repositories/  # AuthRepo interface
    usecases/      # UserSignIn, UserSignUp, UserSignOut, CurrentUser, etc.
  presentation/
    bloc/          # AuthBloc, AuthEvent, AuthState (part files)
    pages/         # login, splash screens
    widgets/
```

---

## Directory Map

```
lib/
  app.dart                    Root widget — GetMaterialApp + BlocSelector for auth routing
  init_dependencies.dart      GetIt DI wiring + Supabase.initialize() + GetStorage.init()
  main.dart                   Entry point

  common/
    core/
      cubits/app_user/        AppUserCubit + AppUserState — global user session state
      entities/               UserEntity — domain model used in BLoC layer
      use_case/               Abstract UseCase<Type, Params> base class
    snackbar/                 show_snackbar.dart helper
    styles/                   shadows.dart, spacing_styles.dart
    theme/                    app_theme.dart, color_palette.dart
    widgets/                  All reusable UI widgets (prefixed EasyR — see Naming)
      appbar/                 EasyRAppBar, loader, tabbar
      brands/                 BrandCard, BrandShowcase
      breadcrumbs/
      chips/                  EasyRChoiceChip (also in product_attributes.dart)
      containers/             EasyRoundedContainer, CircularContainer, PrimaryHeaderContainer
      curved_edges/
      data_table/
      design/                 EResponsiveTemplate2 — responsive layout wrapper
      icons/
      image_texts/            EasyRVerticalImageText
      images/                 EasyRCircularImage
      layouts/                BottomNavigationMenu (+ NavigationController), GridLayout, sidebars, headers
      list_tiles/
      loaders/
      login_signup/
      products/               ProductCardVertical, cart widgets, favourite_icon, rating, sortable
      shimmers/               Loading placeholders (EasyRVerticalProductShimmer, etc.)
      shops/                  EasyRShopCard
      success_screen/
      texts/                  ProductPriceText, ProductTitleText, SectionHeading, AreaSectionHeading, etc.

  data/
    abstracts/                Abstract repository interfaces for data layer
    repositories/             Supabase-backed repository implementations
      banners/
      brand/
      category/
      order/
      product/                ProductRepository — getFeaturedProducts, getAllFeaturedProducts
      profile/
      setting/                SettingsRepository — also used for shop data
      user/

  features/
    auth/                     BLoC + clean arch (see Architecture)
    authentication/           GetX-based onboarding, login, signup, forgot/reset password screens
                              NOTE: overlaps with features/auth — legacy duplication, not yet consolidated
    frontshop/                Shopper-facing commerce (GetX)
      controllers/            FrontProductController, CartController, CheckoutController,
                              VariationController, FrontShopController, FrontBrandController,
                              FrontCategoryController, FavouriteController, OrderController,
                              ImagesController, BannerController
      screens/                home, store, cart, checkout, all_products, all_shops,
                              product_details, product_review, wishlist, order, sub_category,
                              brands_shops
    frontpersonalization/     Shopper profile / addresses / settings (GetX)
      controllers/            AddressController
      screens/                profile, addresses, settings
    shop/                     Admin/seller management panel (GetX)
      controllers/            DashboardController, ProductController, CategoryController,
                              BrandController, OrderController, BannerController, UserController
      models/                 Banners, brands, categories, orders, payment_method, products, users
      presentation/screens/   Full CRUD screens: banner, brands, category, customer,
                              dashboard, order, product — each has all_X, create_X, edit_X
    personalization/          Admin profile & settings (GetX)
      controllers/            ProfilesController, SettingsController
      models/                 ProfileModel, SettingsModel (also used as shop model)
      screens/                profile, settings
    media/                    Media library for image management
      controllers/            MediaController
      models/
      presentation/screens/

  l10n/                       app_en.arb, app_fr.arb + generated Dart files
  routes/
    base_routes.dart          String constants for all route names
    pages_routes.dart         GetPage list wired to screens
    auth_middleware.dart      AuthMiddleware — redirects unauthenticated users

  utils/
    constants/                api_constants.dart (Supabase credentials — see Issues),
                              colors.dart, enums.dart, sizes.dart, text_strings.dart,
                              image_strings.dart
    device/                   DeviceUtility
    exceptions/               ServerException, Failure, plus legacy Firebase exception stubs
    formatters/               EasyRFormatter
    helpers/                  EasyRHelperFunctions, CloudHelperFunctions, NetworkManager
    http/
    local_storage/            EasyRLocalStorage wrapper around get_storage
    logging/                  EasyRLoggerHelper (wraps logger package)
    popups/                   EasyRLoaders — snackbars, toasts, dialogs
    theme/                    EasyRAppTheme + widget_themes/
    validators/               EasyRValidator
```

---

## Key Models

**ProductModel** (`features/shop/models/products/product_model.dart`)
- `productType`: `'ProductType.single'` or `'ProductType.variable'` (string — compare via `ProductType.single.toString()`)
- `productAttributes`: `List<ProductAttributeModel>` — attribute names and values
- `productVariations`: `List<ProductVariationModel>` — specific combinations with stock/price
- `brand`: `BrandModel`
- `shop`: `SettingsModel` — the seller's shop info
- Serialization: `fromSnapshot(Map)` for Supabase reads, `toMap()` for writes
- Nested JSON is double-encoded: `productAttributes` and `productVariations` are stored as JSON strings inside the array, so `fromSnapshot` calls `json.decode(item)` on each element

**SettingsModel** (`features/personalization/models/settings/setting_model.dart`)
- Dual purpose: admin settings AND shop/seller profile
- Fields include `businessName`, `businessLogo`, `userId`, `deliveryLocation`
- Used as `ProductModel.shop`

**CartItemModel** (`features/shop/models/orders/cart_item_model.dart`)
- Persisted to `EasyRLocalStorage` under key `'cartItems'`
- Includes `selectedVariation` map for variable products

**UserEntity** (`common/core/entities/user_entity.dart`)
- Domain-layer user; used in `AppUserCubit` and `AuthBloc`
- `UserModel` in `features/auth/data/models/` extends this

---

## Navigation

- GetX named routes via `GetMaterialApp`
- Route name constants: `BaseRoutes` (`lib/routes/base_routes.dart`)
- Route-to-screen mapping: `PagesRoutes.pages` (`lib/routes/pages_routes.dart`)
- Protected routes use `middlewares: [AuthMiddleware()]` in the `GetPage` declaration
- 404 fallback: `Route404Error` widget in `app.dart`
- Programmatic navigation: `Get.to()`, `Get.off()`, `Get.toNamed()`, `Get.back()`

Do not add new routes without entries in both `BaseRoutes` and `PagesRoutes.pages`.

---

## Localization

- Supported: English (`en`), French (`fr`)
- ARB source files: `lib/l10n/app_en.arb`, `lib/l10n/app_fr.arb`
- Generated: `lib/l10n/app_localizations.dart` and language-specific files (do not edit generated files)
- Access: `AppLocalizations.of(context)!.someKey` or `AppLocalizations.of(context)!.nFrontshop('key')` for namespaced keys
- Regenerate after editing ARBs: `flutter gen-l10n` (or `flutter pub get` with `generate: true` in pubspec)
- Do not hardcode user-visible strings. Add them to both ARB files.

---

## Backend (Supabase)

- Project URL: in `lib/utils/constants/api_constants.dart` (see Issues — this is a security risk)
- Auth: Supabase Auth with email/password + OTP verification
- Database: Postgres tables accessed via `supabaseClient.from('table_name')`
- Edge Functions: used for account deletion (`delete-user-account-edge-fxn`)
- Storage: used for media/images via `MediaController`
- Password reset redirect: hardcoded to `https://cboye66.github.io/ezr/update-password` in `AuthRemoteDataSourceImpl`

Supabase client is registered in `init_dependencies.dart` as a lazy singleton via `get_it`:
```dart
sl.registerLazySingleton(() => supabase.client)
```

Access it in BLoC layer via `sl<SupabaseClient>()`. In GetX controllers, the repositories instantiate it themselves via `Get.put(ProductRepository())`.

---

## State Management Patterns

### When to use GetX (new features)
```dart
class MyController extends GetxController {
  static MyController get instance => Get.find();
  RxBool isLoading = false.obs;
  RxList<MyModel> items = <MyModel>[].obs;

  @override
  void onInit() {
    fetchItems();
    super.onInit();
  }
}

// In widget:
final controller = Get.put(MyController()); // or Get.find() if already registered
Obx(() => controller.isLoading.value ? Shimmer() : ListView(...))
```

### When to modify auth (BLoC)
Add new auth events/states to `auth_event.dart` / `auth_state.dart` (part files of `auth_bloc.dart`).
Register new use cases in `init_dependencies.dart` → `_initAuth()`.

### AppUserCubit
`AppUserCubit` is the bridge. After any successful auth operation, `AuthBloc._emitAuthSuccess` calls `_appUserCubit.updateUser(user)`. Read the current user anywhere via `BlocSelector<AppUserCubit, AppUserState, bool>` or `context.read<AppUserCubit>().state`.

---

## Naming Conventions

- **Reusable widgets**: prefix `EasyR` — e.g. `EasyRProductCardVertical`, `EasyRShopCard`, `EasyRAppBar`
- **Controllers (GetX)**: suffix `Controller` — e.g. `FrontProductController`, `CartController`
- **BLoC classes**: suffix `Bloc`/`Event`/`State` — e.g. `AuthBloc`, `AuthSignIn`, `AuthSuccess`
- **Screens**: suffix `Screen` — e.g. `HomeScreen`, `CartScreen`
- **Models**: suffix `Model` — e.g. `ProductModel`, `CartItemModel`
- **Repositories**: suffix `Repository` — e.g. `ProductRepository`
- **Use cases**: class name = action — e.g. `UserSignIn`, `CurrentUser`
- **Files**: snake_case throughout
- **Directories**: snake_case, organized by feature or widget category

---

## Responsive Design

`EResponsiveTemplate2` (in `common/widgets/design/`) wraps screens with separate `desktop` and `mobile` layout parameters. Use it for screens that need to render on web/desktop as well as mobile. Admin panel screens (`features/shop/`) all use responsive layouts.

---

## Build & Release

See `README.md` for full instructions. Summary:

**Android (Play Store):**
1. Bump `version` in `pubspec.yaml` (e.g. `1.3.2+7` → `1.3.3+8`)
2. `flutter pub upgrade`
3. `flutter build appbundle`
4. Upload `build/app/outputs/bundle/release/*.aab` to Play Store alpha track
5. Keystore: `/Users/I505797/easyriz-keystore.jks` (not in repo — keep it safe)
6. Key properties: `android/key.properties` (not committed)

**iOS (App Store):**
1. Bump version in both `pubspec.yaml` and Xcode Runner target
2. Open Xcode → Product → Archive
3. Distribute via Organizer → App Store Connect

---

## Known Issues and Improvement Areas

These are pre-existing problems. Be aware of them and do not make them worse.

### 1. API Keys in Source (Security — High Priority)
`lib/utils/constants/api_constants.dart` contains the Supabase project URL and anon key as plain string constants. The anon key is a JWT and while Supabase row-level security limits its damage, committing it to version control is bad practice. Fix: use `flutter_dotenv` or `--dart-define` and load at build time.

### 2. Duplicate Auth Modules
`features/auth/` (BLoC clean arch) and `features/authentication/` (GetX) both implement login/signup/forgot-password. The GetX version (`features/authentication/`) handles UI screens for onboarding and password recovery flows. The BLoC version handles actual auth business logic. They coexist uneasily; the app.dart routes to the BLoC login screen (`features/auth/presentation/pages/login/login.dart`) but onboarding routes to `features/authentication/screens/onboarding/`. Do not add new auth-related screens to `features/authentication/`; consolidate toward `features/auth/`.

### 3. FutureBuilder per List Item (Performance)
`EasyRShopCard` (`common/widgets/shops/shop_card.dart`) calls `shopController.getShopProducts(shopOwner: shop.userId)` inside a `FutureBuilder` for each card rendered. When a list of shops is displayed, this fires one Supabase query per shop card. Fix: batch-load product counts at the list level in the controller before rendering.

### 4. No Search Debounce
`HomeScreen` triggers a new `FutureBuilder` with `fetchAllFeaturedProducts()` on every character typed after `searchQuery.value.length > 2`. This can fire many network calls during typing. Fix: add a debounce on `searchQuery` changes using `debounce()` from GetX or a `Timer`.

### 5. Debug Write in Production Cart Code
`CartController.loadCartItems()` contains:
```dart
localStorage.writeData("check", "dtest");
```
This is a debug artifact. Remove it.

### 6. No Tests
`flutter_test` is commented out in `pubspec.yaml` dev_dependencies. There are no test files. Add tests before introducing complex business logic.

### 7. Hardcoded Currency Symbol
`'FCFA'` appears as a literal string in `FrontProductController.getProductPrice()`, `product_attributes.dart`, and other widgets. It should be a constant or pulled from `SettingsModel` / localization.

### 8. Duplicate Route Constants
`BaseRoutes.cartItem` and `BaseRoutes.cartItems` are both `'/cart-items'`. One should be removed.

### 9. Dead Route Constants
`BaseRoutes` defines `properties`, `tenants`, `payments`, `maintenance`, `fake`, and `landing` with no corresponding `GetPage` entries. These are likely leftovers from a prior project template. Remove or implement them.

### 10. Stale Commented Code
Large commented blocks in `auth_bloc.dart`, `home.dart`, `product_attributes.dart`, and others. These should be removed rather than accumulating — use git history for context.

### 11. Mixed DI in init_dependencies.dart
`_initUtils()` registers `ProfilesController`, `AddressController`, etc. as GetIt lazy singletons, but these are GetX controllers that also use `Get.put()`/`Get.find()` internally. The two DI systems are not aware of each other. If a controller is registered in both, there can be two instances. Decide one registration path per controller.

---

## What to Do When Adding Features

1. **New shopper-facing feature**: create under `features/frontshop/` or `features/frontpersonalization/`. Use GetX (`GetxController`). Add screens with `responsive/` subdir if web support is needed.

2. **New admin/seller feature**: create under `features/shop/` following the existing pattern (all_X, create_X, edit_X screens + controller + model). Use responsive layouts.

3. **New route**: add constant to `BaseRoutes`, add `GetPage` to `PagesRoutes.pages`. Add `AuthMiddleware` if the route requires authentication.

4. **New localization string**: add to both `lib/l10n/app_en.arb` and `lib/l10n/app_fr.arb`, then run `flutter gen-l10n`.

5. **New Supabase table access**: create a repository class under `lib/data/repositories/<entity>/` following the pattern of `ProductRepository`. Use `supabaseClient.from('table')` directly.

6. **New widget**: place in the appropriate `common/widgets/` subdirectory, name it with the `EasyR` prefix.

## What Not to Do

- Do not add BLoC modules for new features. Auth is the only BLoC feature; do not expand the pattern.
- Do not hardcode user-visible strings. Use ARB localization.
- Do not hardcode `'FCFA'`. Use the currency constant or config.
- Do not add `FutureBuilder` calls inside list item widgets that fire one network call per item.
- Do not modify generated files in `lib/l10n/` (the `app_localizations*.dart` files).
- Do not commit secrets or keys to `api_constants.dart` or any source file.
- Do not add dead route constants to `BaseRoutes` without a corresponding `GetPage`.
