# Changelog

All notable changes to EasyRiz are documented here.
Format follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/).

## [Unreleased]

### Added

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

### Fixed

- Home screen showed "No products available in FCFA" immediately on launch despite products existing — `fetchFeaturedProducts()` was never called on `onInit`
- Sub-category screen silently showed blank content when no products matched the selected currency — now shows a per-sub-category message
- `reviews` table `userId` column type corrected to `UUID` (was `TEXT`, incompatible with `auth.users.id` FK)
- Media uploader `RenderFlex` overflow on the folder-selector row (fixed-width `SizedBox` replaced with `ConstrainedBox(maxWidth)` + `Expanded` layout)
- Stray `SizedBox(height: ...)` spacer inside a horizontal `Row` in the media uploader (changed to `width`)
