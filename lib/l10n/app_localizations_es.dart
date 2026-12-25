// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get helloWorld => '¡Hola Mundo!';

  @override
  String get amount => 'Monto';

  @override
  String get code404 => '¿A dónde vamos desde aquí?';

  @override
  String get code404b => 'Cómo llegamos a un edificio sin terminar';

  @override
  String nSideBarItems(String value) {
    String _temp0 = intl.Intl.selectLogic(
      value,
      {
        'media': 'Medios',
        'categories': 'Categorías',
        'banners': 'Banners',
        'products': 'Productos',
        'orders': 'Pedidos',
        'brands': 'Marcas',
        'customers': 'Usuarios',
        'settings': 'Configuración',
        'profile': 'Perfil',
        'logout': 'Cerrar sesión',
        'other': '$value',
      },
    );
    return '$_temp0';
  }

  @override
  String nBrands(String value) {
    String _temp0 = intl.Intl.selectLogic(
      value,
      {
        '0': 'No se encontraron marcas.',
        '1': 'Marca',
        'name': 'Nombre de marca',
        'create': 'Crear marca',
        'select1': 'Seleccionar marca',
        'select2': 'Seleccionar marcas',
        'new': 'Nueva marca',
        'update': 'Actualizar marca',
        'other': '$value',
      },
    );
    return '$_temp0';
  }

  @override
  String nBanners(String value) {
    String _temp0 = intl.Intl.selectLogic(
      value,
      {
        '0': 'No se encontraron banners.',
        '1': 'Banner',
        'name': 'Nombre del banner',
        'title': 'Título del banner',
        'create': 'Crear banner',
        'select1': 'Seleccionar banner',
        'select2': 'Seleccionar banners',
        'new': 'Nuevo banner',
        'update': 'Actualizar banner',
        'image': 'Imagen del banner',
        'url': 'URL de destino',
        'active': 'Activo',
        'startDate': 'Fecha de inicio',
        'endDate': 'Fecha de fin',
        'other': '$value',
      },
    );
    return '$_temp0';
  }

  @override
  String nCategories(String value) {
    String _temp0 = intl.Intl.selectLogic(
      value,
      {
        '0': 'No se encontraron categorías.',
        '1': 'Categoría',
        'name': 'Nombre de categoría',
        'create': 'Crear categoría',
        'select1': 'Seleccionar categoría',
        'select2': 'Seleccionar categorías',
        'new': 'Nueva categoría',
        'update': 'Actualizar categoría',
        'other': '$value',
      },
    );
    return '$_temp0';
  }

  @override
  String nOrders(String value) {
    String _temp0 = intl.Intl.selectLogic(
      value,
      {
        '0': 'No se encontraron pedidos.',
        '1': 'Pedido',
        'number': 'Número de pedido',
        'create': 'Crear pedido',
        'select1': 'Seleccionar pedido',
        'select2': 'Seleccionar pedidos',
        'new': 'Nuevo pedido',
        'update': 'Actualizar pedido',
        'orderStatus': 'Estado del pedido',
        'orderDate': 'Fecha del pedido',
        'orderTotal': 'Total del pedido',
        'customer': 'Cliente',
        'items': 'Artículos',
        'pending': 'Pendiente',
        'processing': 'Procesando',
        'shipped': 'Enviado',
        'delivered': 'Entregado',
        'cancelled': 'Cancelado',
        'statusColumn': 'Estado',
        'ordersColumn': 'Pedidos',
        'totalsColumn': 'Total',
        'other': '$value',
      },
    );
    return '$_temp0';
  }

  @override
  String nCustomers(String value) {
    String _temp0 = intl.Intl.selectLogic(
      value,
      {
        '0': 'No se encontraron clientes.',
        '1': 'Cliente',
        'name': 'Nombre del cliente',
        'email': 'Correo electrónico',
        'phone': 'Teléfono',
        'address': 'Dirección',
        'create': 'Crear cliente',
        'select1': 'Seleccionar cliente',
        'select2': 'Seleccionar clientes',
        'new': 'Nuevo cliente',
        'update': 'Actualizar cliente',
        'details': 'Detalles del cliente',
        'contact': 'Detalles de contacto',
        'shipping': 'Dirección de envío',
        'billing': 'Dirección de facturación',
        'other': '$value',
      },
    );
    return '$_temp0';
  }

  @override
  String nProducts(String value) {
    String _temp0 = intl.Intl.selectLogic(
      value,
      {
        '0': 'No se encontraron productos.',
        '1': 'Producto',
        'name': 'Nombre del producto',
        'title': 'Título del producto',
        'description': 'Descripción',
        'price': 'Precio',
        'salePrice': 'Precio de oferta',
        'stock': 'Stock',
        'sku': 'SKU',
        'create': 'Crear producto',
        'select1': 'Seleccionar producto',
        'select2': 'Seleccionar productos',
        'new': 'Nuevo producto',
        'update': 'Actualizar producto',
        'edit': 'Editar producto',
        'image': 'Imagen del producto',
        'images': 'Imágenes del producto',
        'thumbnail': 'Miniatura',
        'brand': 'Marca',
        'category': 'Categoría',
        'categories': 'Categorías',
        'variations': 'Variaciones',
        'attributes': 'Atributos',
        'creating': 'Creando producto',
        'congratulations': 'Felicitaciones',
        'goToProducts': 'Ir a productos',
        'removeVariations': 'Eliminar variaciones',
        'generateVariations': 'Generar variaciones',
        'generateVariationsMessage': 'Una vez creadas las variaciones, no se pueden agregar más atributos. Para agregar más atributos, debes eliminar alguno de los atributos existentes.',
        'generate': 'Generar',
        'thumbnailImage': 'Imagen en miniatura',
        'additionalImages': 'Imágenes adicionales',
        'sold': 'Vendido',
        'productDate': 'Fecha',
        'actions': 'Acciones',
        'stockPricing': 'Stock y precios',
        'allImages': 'Todas las imágenes del producto',
        'basicInformation': 'Información básica',
        'productTitle': 'Título del producto',
        'productDescription': 'Descripción del producto',
        'addProductDescription': 'Agrega aquí la descripción de tu producto...',
        'productThumbnail': 'Miniatura del producto',
        'addThumbnail': 'Agregar miniatura',
        'updateThumbnail': 'Actualizar miniatura',
        'productType': 'Tipo de producto',
        'single': 'Simple',
        'variable': 'Variable',
        'selectCategories': 'Seleccionar categorías',
        'productVariations': 'Variaciones del producto',
        'noVariations': 'No hay variaciones agregadas para este producto',
        'visibility': 'Visibilidad',
        'discard': 'Descartar',
        'saveChanges': 'Guardar cambios',
        'selectBrand': 'Por favor selecciona una marca para este producto',
        'selectThumbnail': 'Por favor agrega una imagen en miniatura para este producto',
        'variationDataError': 'Por favor verifica los datos de tus variaciones — algunos campos son inválidos',
        'variationRowError': 'La variación #n tiene datos inválidos o faltantes',
        'productDataAndVariations': 'Datos del producto, atributos y variaciones',
        'productCategories': 'Categorías del producto',
        'uploadingProduct': 'Un momento, tu producto se está cargando…',
        'updatingProduct': 'Un momento, tu producto se está actualizando…',
        'productCreated': '¡Tu producto ha sido creado!',
        'productUpdated': '¡Tu producto ha sido actualizado!',
        'unsavedAttributeWarning': 'Tienes texto de atributo sin guardar. Por favor toca Agregar o limpia el campo antes de enviar.',
        'selectCategory': 'Por favor selecciona al menos una categoría para este producto',
        'other': '$value',
      },
    );
    return '$_temp0';
  }

  @override
  String nMedia(String value) {
    String _temp0 = intl.Intl.selectLogic(
      value,
      {
        '0': 'No se encontraron medios.',
        '1': 'Medio',
        'upload': 'Subir medios',
        'selectMedia': 'Seleccionar medios',
        'folder': 'Carpeta',
        'file': 'Archivo',
        'image': 'Imagen',
        'video': 'Video',
        'document': 'Documento',
        'selectImages': 'Seleccionar imágenes',
        'uploadImages': 'Subir imágenes',
        'selectFolder': 'Seleccionar carpeta',
        'selectFolderMessage': 'Por favor selecciona la carpeta para subir imágenes',
        'uploadConfirm': '¿Estás seguro de que deseas subir todas las imágenes?',
        'uploading': 'Subiendo imágenes',
        'uploadingMessage': 'Un momento, tus imágenes se están subiendo...',
        'deleteConfirm': '¿Estás seguro de que deseas eliminar esta imagen?',
        'uploadError': 'Algo salió mal al subir tus imágenes',
        'dragDrop': 'Arrastra y suelta imágenes aquí',
        'addImages': 'Agregar imágenes',
        'loadError': 'Error al obtener imágenes de la base de datos',
        'deleteSuccess': 'Imagen eliminada correctamente del almacenamiento',
        'deleteError': 'Error al eliminar la imagen',
        'selectImageSource': 'Seleccionar fuente de imagen',
        'takePhoto': 'Tomar foto',
        'fromGallery': 'Elegir de la galería',
        'mediaLibrary': 'Biblioteca de medios',
        'other': '$value',
      },
    );
    return '$_temp0';
  }

  @override
  String nSettings(String value) {
    String _temp0 = intl.Intl.selectLogic(
      value,
      {
        '0': 'No se encontró configuración',
        '1': 'Configuración',
        'all': 'Configuración del negocio',
        'free': 'Umbral de envío gratis',
        'tax': 'Tasa de impuesto',
        'shipping': 'Costo de envío',
        'shopActive': 'Tienda activa',
        'shopInactive': 'Tienda inactiva',
        'shopActiveDescription': 'Cuando está inactiva, la tienda y los productos están ocultos para los clientes.',
        'other': '$value',
      },
    );
    return '$_temp0';
  }

  @override
  String nProfiles(String value) {
    String _temp0 = intl.Intl.selectLogic(
      value,
      {
        '0': 'No se encontró perfil',
        '1': 'Perfil',
        'uname': 'Nombre de usuario',
        'status': 'Estado',
        'other': '$value',
      },
    );
    return '$_temp0';
  }

  @override
  String nDashboard(String value) {
    String _temp0 = intl.Intl.selectLogic(
      value,
      {
        'title': 'Panel de control',
        'salesTotal': 'Total de ventas',
        'averageSales': 'Valor promedio de pedido',
        'totalOrders': 'Total de pedidos',
        'activeProducts': 'Productos activos',
        'visitors': 'Visitantes',
        'sinceLastMonth': 'Desde el mes pasado',
        'noData': '--',
        'other': '$value',
      },
    );
    return '$_temp0';
  }

  @override
  String get create => 'Crear';

  @override
  String get cancel => 'Cancelar';

  @override
  String get confirm => 'Confirmar';

  @override
  String get save => 'Guardar';

  @override
  String get update => 'Actualizar';

  @override
  String get featured => 'Destacado';

  @override
  String get name => 'Nombre';

  @override
  String get bizname => 'Nombre del negocio';

  @override
  String get searchHere => 'Buscar aquí';

  @override
  String get error => 'Error';

  @override
  String get success => 'Éxito';

  @override
  String get actions => 'Acciones';

  @override
  String get date => 'Fecha';

  @override
  String get role => 'Rol';

  @override
  String get registered => 'Registrado';

  @override
  String get fetchDataError => '¡Ocurrió un error al obtener los datos!';

  @override
  String get deleteItemError => '¡Ocurrió un error al eliminar el elemento!';

  @override
  String get updateItemError => '¡Ocurrió un error al actualizar el elemento!';

  @override
  String get createItemError => '¡Ocurrió un error al crear el elemento!';

  @override
  String get deleteItem => 'Eliminar elemento';

  @override
  String get deleteAsk => '¿Estás seguro de que deseas eliminar este elemento?';

  @override
  String get itemDeleted => 'Elemento eliminado';

  @override
  String get deleteSuccess => 'El elemento fue eliminado correctamente';

  @override
  String get updateSuccess => 'El elemento fue actualizado correctamente';

  @override
  String get createSuccess => 'El elemento fue creado correctamente';

  @override
  String nFrontshop(String value) {
    String _temp0 = intl.Intl.selectLogic(
      value,
      {
        'home': 'Inicio',
        'store': 'Tienda',
        'wishlist': 'Lista de deseos',
        'profile': 'Perfil',
        'search': 'Buscar',
        'cart': 'Carrito',
        'checkout': 'Pago',
        'checkoutAmount': 'Pagar',
        'orders': 'Mis pedidos',
        'productDetails': 'Detalles del producto',
        'reviews': 'Reseñas',
        'reviewsAndRatings': 'Reseñas y valoraciones',
        'brands': 'Marcas',
        'shops': 'Tiendas',
        'brandsAndShops': 'Marcas y tiendas',
        'categories': 'Categorías',
        'popularCategories': 'Categorías populares',
        'allProducts': 'Todos los productos',
        'featuredProducts': 'Productos destacados',
        'popularProducts': 'Productos populares',
        'specialOffer': 'Oferta especial',
        'viewAll': 'Ver todo',
        'addToCart': 'Agregar al carrito',
        'buyNow': 'Comprar ahora',
        'placeOrder': 'Realizar pedido',
        'orderReview': 'Revisión del pedido',
        'orderSuccess': '¡Éxito! Tu pedido ha sido realizado',
        'price': 'Precio',
        'stock': 'Stock',
        'status': 'Estado',
        'inStock': 'En stock',
        'outOfStock': 'Sin stock',
        'description': 'Descripción',
        'attributes': 'Atributos',
        'variations': 'Variación',
        'colors': 'Colores',
        'size': 'Talla',
        'quantity': 'Cantidad',
        'subtotal': 'Subtotal',
        'total': 'Precio total',
        'shippingFee': 'Tarifa de envío',
        'taxFee': 'Tarifa de impuesto',
        'paymentMethod': 'Método de pago',
        'billingAddress': 'Dirección de facturación',
        'change': 'Cambiar',
        'close': 'Cerrar',
        'noDataFound': '¡No se encontraron datos!',
        'youMightLike': 'Te podría gustar',
        'featuredBrands': 'Marcas destacadas',
        'apply': 'Aplicar',
        'clear': 'Limpiar',
        'filter': 'Filtrar',
        'sortBy': 'Ordenar por',
        'priceLowest': 'Precio: de menor a mayor',
        'priceHighest': 'Precio: de mayor a menor',
        'newest': 'Más reciente',
        'popular': 'Popular',
        'rating': 'Valoración',
        'ratingAndShare': 'Valoración y compartir',
        'share': 'Compartir',
        'writeReview': 'Escribir una reseña',
        'submitReview': 'Enviar reseña',
        'rateYourPurchases': 'Valora tus compras',
        'ratingsFromVerifiedPurchases': 'Las valoraciones y reseñas son de personas que han comprado este producto.',
        'noReviewsYet': 'Aún no hay reseñas.',
        'alreadyReviewed': 'Ya has reseñado este producto.',
        'replyToReview': 'Responder a la reseña',
        'writeYourReply': 'Escribe tu respuesta...',
        'shopRating': 'Valoración de la tienda',
        'lowStock': 'Stock bajo',
        'lowStockWarning': 'Solo quedan #n en stock',
        'showMore': 'Mostrar más',
        'showLess': 'Mostrar menos',
        'readMore': 'Leer más',
        'other': '$value',
      },
    );
    return '$_temp0';
  }

  @override
  String nFrontProfile(String value) {
    String _temp0 = intl.Intl.selectLogic(
      value,
      {
        'title': 'Perfil',
        'accountDetails': 'Detalles de la cuenta',
        'username': 'Nombre de usuario',
        'email': 'Correo electrónico',
        'currency': 'Moneda',
        'language': 'Idioma',
        'deleteAccount': 'Eliminar cuenta',
        'editUsername': 'Editar nombre de usuario',
        'save': 'Guardar',
        'usernameEmpty': 'El nombre de usuario no puede estar vacío',
        'selectCurrency': 'Seleccionar moneda',
        'selectLanguage': 'Seleccionar idioma',
        'english': 'English',
        'french': 'Français',
        'es': 'Español',
        'other': '$value',
      },
    );
    return '$_temp0';
  }

  @override
  String nFrontSettings(String value) {
    String _temp0 = intl.Intl.selectLogic(
      value,
      {
        'account': 'Cuenta',
        'myEasyriz': 'Mi Easyriz',
        'myAddresses': 'Mis direcciones',
        'myAddressesSub': 'Establecer dirección de entrega',
        'myCart': 'Mi carrito',
        'myCartSub': 'Gestionar artículos en el carrito',
        'myOrders': 'Mis pedidos',
        'myOrdersSub': 'Seguir el estado e historial de tus pedidos',
        'goToShop': 'Ir a mi tienda',
        'signIn': 'Iniciar sesión',
        'signUp': 'Registrarse',
        'logout': 'Cerrar sesión',
        'appVersion': 'Versión de la app',
        'build': 'Compilación',
        'preferences': 'Preferencias',
        'biometricSignIn': 'Iniciar sesión con biometría',
        'biometricSignInSub': 'Usa huella dactilar o Face ID para desbloquear la app',
        'biometricConfirmEnable': 'Confirma para habilitar el inicio de sesión biométrico',
        'biometricUnlock': 'Desbloquear con biometría',
        'biometricUnlockPrompt': 'Usa tu biometría para desbloquear EasyRiz',
        'biometricFailed': 'Autenticación biométrica fallida',
        'signInWithPassword': 'Iniciar sesión con contraseña',
        'welcomeBack': 'Bienvenido de vuelta',
        'other': '$value',
      },
    );
    return '$_temp0';
  }

  @override
  String noCurrencyProducts(String currency) {
    return 'No hay productos disponibles en $currency. Cambia tu moneda en la configuración del perfil.';
  }

  @override
  String noCurrencyProductsIn(String context, String currency) {
    return 'No hay productos en $context en $currency.';
  }

  @override
  String get selectLanguage => 'Seleccionar idioma';

  @override
  String get language => 'Idioma';

  @override
  String get homeAppbarTitle => '¿Un buen día para comprar?';

  @override
  String get homeAppbarSubTitle => 'El vitreo es inofensivo';

  @override
  String get searchProducts => 'Buscar productos ...';

  @override
  String get searchBrands => 'Buscar marcas ...';

  @override
  String get checkProductsByShop => 'Ver productos por tienda';

  @override
  String get orDivider => 'o';

  @override
  String get continueWithGoogle => 'Continuar con Google';

  @override
  String get noAccount => '¿No tienes una cuenta? ';

  @override
  String get goToAppMenu => 'Menú de la app';

  @override
  String get goToAppMenuPrefix => 'Ir al ';

  @override
  String get installAppBannerMessage => 'Get the EasyRiz app for a better experience';

  @override
  String get installAppBannerAction => 'Get the app';

  @override
  String get installAppBannerDismiss => 'Dismiss';
}
