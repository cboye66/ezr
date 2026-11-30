# Changelog

All notable changes to EasyRiz are documented here.
Format follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/).

## [Unreleased]

- **Google Sign-In / Sign-Up** — users can sign in or register with their Google account; uses `google_sign_in` + Supabase `signInWithIdToken`; "Continue with Google" button on login screen, "Sign up with Google" on signup screen; Supabase trigger auto-creates the `profiles` row on first OAuth login (update trigger to use `coalesce(raw_user_meta_data->>'username', raw_user_meta_data->>'name', split_part(email,'@',1))` as username fallback for Google users)
- **Biometric Sign-In** — fingerprint / Face ID unlock on subsequent app launches; enabled per-device via a toggle in Settings (only shown when the device supports biometrics); on app start, if biometric is enabled the app shows a prompt before granting access; "Sign in with password instead" fallback always available
- `BiometricService` utility (`lib/utils/helpers/biometric_service.dart`) wrapping `local_auth`; preference persisted in `GetStorage` under key `'biometricEnabled'`
- `AuthSignInWithGoogle` BLoC event, `AuthBiometricRequired` state, `AuthBiometricApproved` event, `BiometricPromptScreen`, `UserSignInWithGoogle` use case
- iOS: `NSFaceIDUsageDescription` and `CFBundleURLTypes` (Google OAuth callback URL scheme) added to `Info.plist`
- Android: `USE_BIOMETRIC` and `USE_FINGERPRINT` permissions added to `AndroidManifest.xml`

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
