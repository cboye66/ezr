class BaseRoutes {
  static const home = '/';
  static const splash = '/splash';
  // Boundary pages
  static const login = '/login';
  static const policy = '/policy';
  static const logout = '/logout';
  static const signUp = '/sign-up';
  static const signIn = '/sign-in';
  static const forgotPasswd = '/forgot-passwd/';
  static const updatePasswd = '/update-password';
  static const resetPasswd = '/reset-passwd'; //'/reset-passwd/:email';
  static const verifyEmail = '/verify-email';
  static const fake = '/fake';

  // bottom navigation
  static const appHome = '/app-home';
  static const checkout = '/checkout';
  static const addresses = '/addresses';
  static const cartItem = '/cart-items';
  static const cartItems = '/cart-items';
  static const userOrders = '/user-orders';
  static const userOrderDetails = '/user-order-details';

  // Deep link entry points
  static const shopById = '/shop-by-id';
  static const productById = '/product-by-id';

  // Internal pages
  static const dashboard = '/dashboard';
  static const properties = '/properties';
  static const products = '/products';
  static const editProduct = '/edit-product';
  static const createProduct = '/create-product';
  static const orders = '/orders';
  static const orderDetails = '/order-details';
  static const adminOrderDetailsById = '/admin-order-details-by-id';
  static const tenants = '/tenants';
  static const payments = '/payments';
  static const maintenance = '/maintenance';

  static const categories = '/categories';
  static const createCategory = '/create-category';
  static const editCategory = '/edit-category';

  static const banners = '/banners';
  static const createBanner = '/create-banner';
  static const editBanner = '/edit-banner';

  static const brands = '/brands';
  static const editBrand = '/edit-brand';
  static const createBrand = '/create-brand';

  static const customers = '/customers';
  static const customerDetails = '/customer-details';

  static const reviews = '/reviews';

  static const settings = '/settings';
  static const profile = '/profile';

  static const notifications = '/notifications';

  static const media = '/media';

  static List sideBarOneMenuItems = [
    dashboard,
    media,
    categories,
    products,
    brands,
    orders,
    customers
  ];

  // External pages
  static const landing = '/landing';
}
