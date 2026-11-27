/* --
      LIST OF Enums
      They cannot be created inside a class.
-- */

/// Switch of Custom Brand-Text-Size Widget
enum AppRole { admin, user }

/// User roles as stored in the settings table and JWT custom claims.
/// Values must match what custom_access_token_hook writes into the token.
enum UserRole {
  admin,
  editor,
  viewer;

  static const _allowedDashboardRoles = {UserRole.admin, UserRole.editor};

  /// Whether this role may access the admin dashboard.
  bool get canAccessDashboard => _allowedDashboardRoles.contains(this);

  /// Parse a raw string from the DB or JWT, defaulting to viewer.
  static UserRole fromString(String? value) => switch (value) {
        'admin'  => UserRole.admin,
        'editor' => UserRole.editor,
        _        => UserRole.viewer,
      };
}

enum TransactionType { buy, sell }

enum ProductType { single, variable }

enum ProductVisibility { published, hidden }

enum TextSizes { small, medium, large }

enum ImageType { asset, network, memory, file }

enum MediaCategory { folders, banners, brands, categories, products, users }

enum OrderStatus { pending, processing, shipped, delivered, cancelled }

enum PaymentMethods { paypal, googlePay, applePay, visa, masterCard, creditCard, paystack, razorPay, paytm }
