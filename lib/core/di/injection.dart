import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../network/api_client.dart';
import '../storage/local_storage.dart';
import '../storage/token_storage.dart';

// Auth
import '../../features/auth/data/datasources/auth_remote_datasource.dart';
import '../../features/auth/data/repositories/auth_repository_impl.dart';
import '../../features/auth/domain/repositories/auth_repository.dart';
import '../../features/auth/domain/usecases/check_auth.dart';
import '../../features/auth/domain/usecases/get_current_user.dart';
import '../../features/auth/domain/usecases/login.dart';
import '../../features/auth/domain/usecases/logout.dart';
import '../../features/auth/domain/usecases/register.dart';
import '../../features/auth/domain/usecases/update_profile.dart';
import '../../features/auth/presentation/bloc/auth_bloc.dart';

// Products
import '../../features/products/data/datasources/product_remote_datasource.dart';
import '../../features/products/data/repositories/product_repository_impl.dart';
import '../../features/products/domain/repositories/product_repository.dart';
import '../../features/products/domain/usecases/get_product_detail.dart';
import '../../features/products/domain/usecases/get_products.dart';
import '../../features/products/presentation/bloc/products_bloc.dart';

// Categories
import '../../features/categories/data/datasources/category_remote_datasource.dart';
import '../../features/categories/data/repositories/category_repository_impl.dart';
import '../../features/categories/domain/repositories/category_repository.dart';
import '../../features/categories/domain/usecases/get_categories.dart';
import '../../features/categories/presentation/bloc/categories_bloc.dart';

// Cart
import '../../features/cart/data/datasources/cart_remote_datasource.dart';
import '../../features/cart/data/repositories/cart_repository_impl.dart';
import '../../features/cart/domain/repositories/cart_repository.dart';
import '../../features/cart/domain/usecases/add_to_cart.dart';
import '../../features/cart/domain/usecases/get_cart.dart';
import '../../features/cart/domain/usecases/remove_from_cart.dart';
import '../../features/cart/domain/usecases/update_cart_item.dart';
import '../../features/cart/presentation/bloc/cart_bloc.dart';

// Wishlist
import '../../features/wishlist/data/datasources/wishlist_remote_datasource.dart';
import '../../features/wishlist/data/repositories/wishlist_repository_impl.dart';
import '../../features/wishlist/domain/repositories/wishlist_repository.dart';
import '../../features/wishlist/domain/usecases/add_to_wishlist.dart';
import '../../features/wishlist/domain/usecases/get_wishlist.dart';
import '../../features/wishlist/domain/usecases/remove_from_wishlist.dart';
import '../../features/wishlist/presentation/bloc/wishlist_bloc.dart';

// Orders
import '../../features/orders/data/datasources/order_remote_datasource.dart';
import '../../features/orders/data/repositories/order_repository_impl.dart';
import '../../features/orders/domain/repositories/order_repository.dart';
import '../../features/orders/domain/usecases/create_order.dart';
import '../../features/orders/domain/usecases/get_order_detail.dart';
import '../../features/orders/domain/usecases/get_orders.dart';
import '../../features/orders/presentation/bloc/orders_bloc.dart';

// Addresses
import '../../features/addresses/data/datasources/address_remote_datasource.dart';
import '../../features/addresses/data/repositories/address_repository_impl.dart';
import '../../features/addresses/domain/repositories/address_repository.dart';
import '../../features/addresses/domain/usecases/add_address.dart';
import '../../features/addresses/domain/usecases/delete_address.dart';
import '../../features/addresses/domain/usecases/get_addresses.dart';
import '../../features/addresses/domain/usecases/update_address.dart';
import '../../features/addresses/presentation/bloc/addresses_bloc.dart';

// Checkout
import '../../features/checkout/data/datasources/checkout_remote_datasource.dart';
import '../../features/checkout/data/repositories/checkout_repository_impl.dart';
import '../../features/checkout/domain/repositories/checkout_repository.dart';
import '../../features/checkout/domain/usecases/checkout_usecases.dart';
import '../../features/checkout/presentation/bloc/checkout_bloc.dart';

final sl = GetIt.instance;

Future<void> init() async {
  // ============================================================================
  // External Dependencies
  // ============================================================================

  // SharedPreferences
  final sharedPreferences = await SharedPreferences.getInstance();
  sl.registerLazySingleton<SharedPreferences>(() => sharedPreferences);

  // FlutterSecureStorage
  const secureStorage = FlutterSecureStorage(
    aOptions: AndroidOptions(encryptedSharedPreferences: true),
  );
  sl.registerLazySingleton<FlutterSecureStorage>(() => secureStorage);

  // ============================================================================
  // Core
  // ============================================================================

  // Storage
  sl.registerLazySingleton<TokenStorage>(() => TokenStorage(sl()));
  sl.registerLazySingleton<LocalStorage>(() => LocalStorage(sl()));

  // Network
  sl.registerLazySingleton<ApiClient>(() => ApiClient(sl()));

  // ============================================================================
  // Features - Auth
  // ============================================================================

  // Data sources
  sl.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSourceImpl(sl()),
  );

  // Repositories
  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(
      remoteDataSource: sl(),
      tokenStorage: sl(),
      localStorage: sl(),
    ),
  );

  // Use cases
  sl.registerLazySingleton(() => Login(sl()));
  sl.registerLazySingleton(() => Register(sl()));
  sl.registerLazySingleton(() => Logout(sl()));
  sl.registerLazySingleton(() => GetCurrentUser(sl()));
  sl.registerLazySingleton(() => CheckAuth(sl()));
  sl.registerLazySingleton(() => UpdateProfile(sl()));

  // Bloc
  sl.registerFactory(
    () => AuthBloc(
      login: sl(),
      register: sl(),
      logout: sl(),
      getCurrentUser: sl(),
      checkAuth: sl(),
      updateProfile: sl(),
    ),
  );

  // ============================================================================
  // Features - Products
  // ============================================================================

  // Data sources
  sl.registerLazySingleton<ProductRemoteDataSource>(
    () => ProductRemoteDataSourceImpl(sl()),
  );

  // Repositories
  sl.registerLazySingleton<ProductRepository>(
    () => ProductRepositoryImpl(sl()),
  );

  // Use cases
  sl.registerLazySingleton(() => GetProducts(sl()));
  sl.registerLazySingleton(() => GetProductDetail(sl()));

  // Bloc
  sl.registerFactory(
    () => ProductsBloc(getProducts: sl(), getProductDetail: sl()),
  );

  // ============================================================================
  // Features - Categories
  // ============================================================================

  // Data sources
  sl.registerLazySingleton<CategoryRemoteDataSource>(
    () => CategoryRemoteDataSourceImpl(sl()),
  );

  // Repositories
  sl.registerLazySingleton<CategoryRepository>(
    () => CategoryRepositoryImpl(sl()),
  );

  // Use cases
  sl.registerLazySingleton(() => GetCategories(sl()));

  // Bloc
  sl.registerFactory(() => CategoriesBloc(getCategories: sl()));

  // ============================================================================
  // Features - Cart
  // ============================================================================

  // Data sources
  sl.registerLazySingleton<CartRemoteDataSource>(
    () => CartRemoteDataSourceImpl(sl()),
  );

  // Repositories
  sl.registerLazySingleton<CartRepository>(() => CartRepositoryImpl(sl()));

  // Use cases
  sl.registerLazySingleton(() => GetCart(sl()));
  sl.registerLazySingleton(() => AddToCart(sl()));
  sl.registerLazySingleton(() => UpdateCartItem(sl()));
  sl.registerLazySingleton(() => RemoveFromCart(sl()));

  // Bloc
  sl.registerFactory(
    () => CartBloc(
      getCart: sl(),
      addToCart: sl(),
      updateCartItem: sl(),
      removeFromCart: sl(),
    ),
  );

  // ============================================================================
  // Features - Wishlist
  // ============================================================================

  // Data sources
  sl.registerLazySingleton<WishlistRemoteDataSource>(
    () => WishlistRemoteDataSourceImpl(sl()),
  );

  // Repositories
  sl.registerLazySingleton<WishlistRepository>(
    () => WishlistRepositoryImpl(sl()),
  );

  // Use cases
  sl.registerLazySingleton(() => GetWishlist(sl()));
  sl.registerLazySingleton(() => AddToWishlist(sl()));
  sl.registerLazySingleton(() => RemoveFromWishlist(sl()));

  // Bloc
  sl.registerFactory(
    () => WishlistBloc(
      getWishlist: sl(),
      addToWishlist: sl(),
      removeFromWishlist: sl(),
    ),
  );

  // ============================================================================
  // Features - Orders
  // ============================================================================

  // Data sources
  sl.registerLazySingleton<OrderRemoteDataSource>(
    () => OrderRemoteDataSourceImpl(sl()),
  );

  // Repositories
  sl.registerLazySingleton<OrderRepository>(() => OrderRepositoryImpl(sl()));

  // Use cases
  sl.registerLazySingleton(() => CreateOrder(sl()));
  sl.registerLazySingleton(() => GetOrders(sl()));
  sl.registerLazySingleton(() => GetOrderDetail(sl()));

  // Bloc
  sl.registerFactory(
    () => OrdersBloc(createOrder: sl(), getOrders: sl(), getOrderDetail: sl()),
  );

  // ============================================================================
  // Features - Addresses
  // ============================================================================

  // Data sources
  sl.registerLazySingleton<AddressRemoteDataSource>(
    () => AddressRemoteDataSourceImpl(sl()),
  );

  // Repositories
  sl.registerLazySingleton<AddressRepository>(
    () => AddressRepositoryImpl(sl()),
  );

  // Use cases
  sl.registerLazySingleton(() => GetAddresses(sl()));
  sl.registerLazySingleton(() => AddAddress(sl()));
  sl.registerLazySingleton(() => UpdateAddress(sl()));
  sl.registerLazySingleton(() => DeleteAddress(sl()));

  // Bloc
  sl.registerFactory(
    () => AddressesBloc(
      getAddresses: sl(),
      addAddress: sl(),
      updateAddress: sl(),
      deleteAddress: sl(),
    ),
  );

  // ============================================================================
  // Features - Checkout
  // ============================================================================

  // Data sources
  sl.registerLazySingleton<CheckoutRemoteDataSource>(
    () => CheckoutRemoteDataSourceImpl(sl()),
  );

  // Repositories
  sl.registerLazySingleton<CheckoutRepository>(
    () => CheckoutRepositoryImpl(sl()),
  );

  // Use cases
  sl.registerLazySingleton(() => CreateCheckoutSession(sl()));
  sl.registerLazySingleton(() => GetPaymentStatus(sl()));
  sl.registerLazySingleton(() => VerifyPayment(sl()));
  sl.registerLazySingleton(() => DirectCheckout(sl()));

  // Bloc
  sl.registerFactory(
    () => CheckoutBloc(
      createCheckoutSession: sl(),
      getPaymentStatus: sl(),
      verifyPayment: sl(),
      directCheckout: sl(),
    ),
  );
}
