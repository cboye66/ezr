class BaseRoutes {
  
  static const home   = '/';  
  // Boundary pages
  static const login  = '/login';
  static const logout = '/logout';
  static const signUp = '/sign-up';
  static const signIn = '/sign-in';
  static const forgotPasswd = '/forgot-passwd/';
  static const resetPasswd = '/reset-passwd';
  static const fake   = '/fake';

  // Internal pages
  static const dashboard    = '/dashboard';
  static const properties   = '/properties';
  static const tenants      = '/tenants';
  static const payments     = '/payments';
  static const maintenance  = '/maintenance';

  static List sideBarOneMenuItems = [
    dashboard, properties, tenants, payments, maintenance
  ];

  // External pages
  static const landing = '/landing';
}