import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:food_app/core/services/notification_service.dart';

import 'package:food_app/features/orders/data/repo/orders_repository.dart';
import 'package:food_app/features/orders/domain/repo/repo.dart';
import 'package:food_app/features/orders/domain/usecase/get_orders_use_case.dart';
import 'package:food_app/features/orders/presentation/controller/bloc/order_bloc.dart';

import 'package:food_app/features/profile/presentation/controller/bloc/profile_bloc.dart';

import 'package:get_it/get_it.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

// ============================================================
// Auth
// ============================================================

import 'package:food_app/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:food_app/features/auth/data/repositories/auth_repository_impl.dart';

import 'package:food_app/features/auth/domain/repositories/auth_repository.dart';
import 'package:food_app/features/auth/domain/usecases/login_use_case.dart';
import 'package:food_app/features/auth/domain/usecases/logout_use_case.dart';
import 'package:food_app/features/auth/domain/usecases/register_use_case.dart';
import 'package:food_app/features/auth/domain/usecases/is_logged_in_use_case.dart';

import 'package:food_app/features/auth/presentation/controller/auth_bloc.dart';

// ============================================================
// Profile
// ============================================================

import 'package:food_app/features/profile/data/datasources/profile_remote_data_source.dart';
import 'package:food_app/features/profile/data/repositories/profile_repository_impl.dart';

import 'package:food_app/features/profile/domain/repositories/profile_repository.dart';
import 'package:food_app/features/profile/domain/usecases/get_profile_use_case.dart';
import 'package:food_app/features/profile/domain/usecases/update_profile_use_case.dart';

// ============================================================
// Home - Category
// ============================================================

import 'package:food_app/features/home/data/datasources/category_remote_data_source.dart';
import 'package:food_app/features/home/data/repositories/category_repository_impl.dart';

import 'package:food_app/features/home/domain/repo/category_repository.dart';
import 'package:food_app/features/home/domain/usecase/get_categories_use_case.dart';

import 'package:food_app/features/home/presentation/controller/filter/bloc/filter_bloc.dart';

// ============================================================
// Home - Products
// ============================================================

import 'package:food_app/features/home/data/datasources/product_remote_data_source.dart';
import 'package:food_app/features/home/data/repositories/product_repository_impl.dart';

import 'package:food_app/features/home/domain/repo/product_repository.dart';
import 'package:food_app/features/home/domain/usecase/get_products_use_case.dart';
import 'package:food_app/features/home/domain/usecase/get_products_by_category_usecase.dart';
import 'package:food_app/features/home/domain/usecase/search_products_use_case.dart';

import 'package:food_app/features/home/presentation/controller/products/bloc/products_bloc.dart';

// ============================================================
// Product - Toppings
// ============================================================

import 'package:food_app/features/product/data/datasources/topping_remote_data_source.dart';
import 'package:food_app/features/product/data/repositories/topping_repository_impl.dart';

import 'package:food_app/features/product/domain/repo/topping_repository.dart';
import 'package:food_app/features/product/domain/usecase/get_toppings_use_case.dart';

import 'package:food_app/features/product/presentation/controller/topping/bloc/topping_bloc.dart';

// ============================================================
// Product - Side Options
// ============================================================

import 'package:food_app/features/product/data/datasources/side_option.remote_data_source.dart';
import 'package:food_app/features/product/data/repositories/side_option_repository_impl.dart';

import 'package:food_app/features/product/domain/repo/side_option_repository.dart';
import 'package:food_app/features/product/domain/usecase/get_side_options_use_case.dart';

import 'package:food_app/features/product/presentation/controller/option_side/bloc/side_option_bloc.dart';

// ============================================================
// Product - Add To Cart
// ============================================================

import 'package:food_app/features/product/data/datasources/cart_remote_data_source.dart';
import 'package:food_app/features/product/data/repositories/cart_repository_impl.dart';

import 'package:food_app/features/product/domain/repo/cart_repository.dart';
import 'package:food_app/features/product/domain/usecase/add_to_cart_use_case.dart';

import 'package:food_app/features/product/presentation/controller/add_tp_cart/bloc/add_cart_bloc.dart';

// ============================================================
// Cart - Get Cart Items
// ============================================================

import 'package:food_app/features/cart/data/datasources/cart_remote_data_source_cart.dart';
import 'package:food_app/features/cart/data/repositories/cart_repository_cart_impl.dart';

import 'package:food_app/features/cart/domain/repo/cart_repository_cart.dart';
import 'package:food_app/features/cart/domain/usecase/get_cart_items_use_case_cart.dart';

import 'package:food_app/features/cart/presentation/controller/get_cart_items/bloc/git_cart_items_cart_bloc.dart';

// ============================================================
// Pay Now
// ============================================================

import 'package:food_app/features/pay_now/data/datasources/pay_now_remote_data_source.dart';
import 'package:food_app/features/pay_now/data/repo/pay_now_repository_impl.dart';

import 'package:food_app/features/pay_now/domain/repo/pay_now_repository.dart';
import 'package:food_app/features/pay_now/domain/usecases/pay_now_use_case.dart';

import 'package:food_app/features/pay_now/presentation/controller/checkout/bloc/checkout_bloc.dart';

// ============================================================
// Orders
// ============================================================

import 'package:food_app/features/orders/data/datasourse/OrdersRemoteDataSource.dart';

// ============================================================
// Notifications
// ============================================================

import 'package:food_app/features/notifications/data/datasources/notification_remote_data_source.dart';
import 'package:food_app/features/notifications/data/repositories/notification_repository_impl.dart';

import 'package:food_app/features/notifications/domain/repositories/notification_repository.dart';
import 'package:food_app/features/notifications/domain/usecases/get_fcm_token_use_case.dart';
import 'package:food_app/features/notifications/domain/usecases/request_notification_permission_use_case.dart';

import 'package:food_app/features/notifications/presentation/bloc/notification_bloc.dart';

// ============================================================
// GetIt
// ============================================================

final GetIt sl = GetIt.instance;

void setupServiceLocator() {
  // ============================================================
  // Supabase
  // ============================================================

  sl.registerLazySingleton<SupabaseClient>(() => Supabase.instance.client);

  // ============================================================
  // Auth
  // ============================================================

  sl.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSourceImpl(sl<SupabaseClient>()),
  );

  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(sl<AuthRemoteDataSource>()),
  );

  sl.registerLazySingleton<RegisterUseCase>(
    () => RegisterUseCase(sl<AuthRepository>()),
  );

  sl.registerLazySingleton<LoginUseCase>(
    () => LoginUseCase(sl<AuthRepository>()),
  );

  sl.registerLazySingleton<LogoutUseCase>(
    () => LogoutUseCase(sl<AuthRepository>()),
  );

  sl.registerLazySingleton<IsLoggedInUseCase>(
    () => IsLoggedInUseCase(sl<AuthRepository>()),
  );

  sl.registerFactory<AuthBloc>(
    () => AuthBloc(
      registerUseCase: sl<RegisterUseCase>(),
      loginUseCase: sl<LoginUseCase>(),
      logoutUseCase: sl<LogoutUseCase>(),
      isLoggedInUseCase: sl<IsLoggedInUseCase>(),
    ),
  );

  // ============================================================
  // Profile
  // ============================================================

  sl.registerLazySingleton<ProfileRemoteDataSource>(
    () => ProfileRemoteDataSourceImpl(sl<SupabaseClient>()),
  );

  sl.registerLazySingleton<ProfileRepository>(
    () => ProfileRepositoryImpl(sl<ProfileRemoteDataSource>()),
  );

  // ---------------- Get Profile ----------------

  sl.registerLazySingleton<GetProfileUseCase>(
    () => GetProfileUseCase(sl<ProfileRepository>()),
  );

  // ---------------- Update Profile ----------------

  sl.registerLazySingleton<UpdateProfileUseCase>(
    () => UpdateProfileUseCase(sl<ProfileRepository>()),
  );

  // ---------------- Profile Bloc ----------------

  sl.registerFactory<ProfileBloc>(
    () => ProfileBloc(
      getProfileUseCase: sl<GetProfileUseCase>(),
      updateProfileUseCase: sl<UpdateProfileUseCase>(),
    ),
  );

  // ============================================================
  // Category
  // ============================================================

  sl.registerLazySingleton<CategoryRemoteDataSource>(
    () => CategoryRemoteDataSourceImpl(sl<SupabaseClient>()),
  );

  sl.registerLazySingleton<CategoryRepository>(
    () => CategoryRepositoryImpl(sl<CategoryRemoteDataSource>()),
  );

  sl.registerLazySingleton<GetCategoriesUseCase>(
    () => GetCategoriesUseCase(sl<CategoryRepository>()),
  );

  sl.registerFactory<CategoryBloc>(
    () => CategoryBloc(sl<GetCategoriesUseCase>()),
  );

  // ============================================================
  // Products
  // ============================================================

  sl.registerLazySingleton<ProductRemoteDataSource>(
    () => ProductRemoteDataSourceImpl(sl<SupabaseClient>()),
  );

  sl.registerLazySingleton<ProductRepository>(
    () => ProductRepositoryImpl(sl<ProductRemoteDataSource>()),
  );

  sl.registerLazySingleton<GetProductsUseCase>(
    () => GetProductsUseCase(sl<ProductRepository>()),
  );

  sl.registerLazySingleton<GetProductsByCategoryUseCase>(
    () => GetProductsByCategoryUseCase(sl<ProductRepository>()),
  );

  sl.registerLazySingleton<SearchProductsUseCase>(
    () => SearchProductsUseCase(sl<ProductRepository>()),
  );

  sl.registerFactory<ProductBloc>(
    () => ProductBloc(
      getProductsUseCase: sl<GetProductsUseCase>(),
      getProductsByCategoryUseCase: sl<GetProductsByCategoryUseCase>(),
      searchProductsUseCase: sl<SearchProductsUseCase>(),
    ),
  );

  // ============================================================
  // Toppings
  // ============================================================

  sl.registerLazySingleton<ToppingRemoteDataSource>(
    () => ToppingRemoteDataSourceImpl(sl<SupabaseClient>()),
  );

  sl.registerLazySingleton<ToppingRepository>(
    () => ToppingRepositoryImpl(sl<ToppingRemoteDataSource>()),
  );

  sl.registerLazySingleton<GetToppingsUseCase>(
    () => GetToppingsUseCase(sl<ToppingRepository>()),
  );

  sl.registerFactory<ToppingBloc>(() => ToppingBloc(sl<GetToppingsUseCase>()));

  // ============================================================
  // Side Options
  // ============================================================

  sl.registerLazySingleton<SideOptionRemoteDataSource>(
    () => SideOptionRemoteDataSourceImpl(sl<SupabaseClient>()),
  );

  sl.registerLazySingleton<SideOptionRepository>(
    () => SideOptionRepositoryImpl(sl<SideOptionRemoteDataSource>()),
  );

  sl.registerLazySingleton<GetSideOptionsUseCase>(
    () => GetSideOptionsUseCase(sl<SideOptionRepository>()),
  );

  sl.registerFactory<SideOptionBloc>(
    () => SideOptionBloc(sl<GetSideOptionsUseCase>()),
  );

  // ============================================================
  // Product Cart - Add To Cart
  // ============================================================

  sl.registerLazySingleton<CartRemoteDataSource>(
    () => CartRemoteDataSourceImpl(sl<SupabaseClient>()),
  );

  sl.registerLazySingleton<CartRepository>(
    () => CartRepositoryImpl(sl<CartRemoteDataSource>()),
  );

  sl.registerLazySingleton<AddToCartUseCase>(
    () => AddToCartUseCase(sl<CartRepository>()),
  );

  sl.registerFactory<CartBloc>(() => CartBloc(sl<AddToCartUseCase>()));

  // ============================================================
  // Cart - Get Cart Items
  // ============================================================

  sl.registerLazySingleton<CartRemoteDataSourceCart>(
    () => CartRemoteDataSourceCartImpl(supabase: sl<SupabaseClient>()),
  );

  sl.registerLazySingleton<CartRepositoryCart>(
    () => CartRepositoryCartImpl(sl<CartRemoteDataSourceCart>()),
  );

  sl.registerLazySingleton<GetCartItemsCartUseCase>(
    () => GetCartItemsCartUseCase(repository: sl<CartRepositoryCart>()),
  );

  sl.registerFactory<GitcartitemscartBloc>(
    () => GitcartitemscartBloc(
      getCartItemsCartUseCase: sl<GetCartItemsCartUseCase>(),
    ),
  );

  // ============================================================
  // Pay Now
  // ============================================================

  sl.registerLazySingleton<PayNowRemoteDataSource>(
    () => PayNowRemoteDataSourceImpl(sl<SupabaseClient>()),
  );

  sl.registerLazySingleton<PayNowRepository>(
    () => PayNowRepositoryImpl(sl<PayNowRemoteDataSource>()),
  );

  sl.registerLazySingleton<PayNowUseCase>(
    () => PayNowUseCase(sl<PayNowRepository>()),
  );

  sl.registerFactory<PayNowBloc>(
    () => PayNowBloc(payNowUseCase: sl<PayNowUseCase>()),
  );

  // ============================================================
  // Orders
  // ============================================================

  sl.registerLazySingleton<OrdersRemoteDataSource>(
    () => OrdersRemoteDataSourceImpl(sl<SupabaseClient>()),
  );

  sl.registerLazySingleton<OrdersRepository>(
    () => OrdersRepositoryImpl(sl<OrdersRemoteDataSource>()),
  );

  sl.registerLazySingleton<GetOrdersUseCase>(
    () => GetOrdersUseCase(sl<OrdersRepository>()),
  );

  sl.registerFactory<OrdersBloc>(
    () => OrdersBloc(getOrdersUseCase: sl<GetOrdersUseCase>()),
  );

  // ============================================================
  // Notifications
  // ============================================================

  // ---------------- Firebase Messaging ----------------

  sl.registerLazySingleton<FirebaseMessaging>(() => FirebaseMessaging.instance);

  // ---------------- Local Notification Service ----------------

  sl.registerLazySingleton<NotificationService>(() => NotificationService());

  // ---------------- Notification Remote Data Source ----------------

  sl.registerLazySingleton<NotificationRemoteDataSource>(
    () => NotificationRemoteDataSource(
      firebaseMessaging: sl<FirebaseMessaging>(),
    ),
  );

  // ---------------- Notification Repository ----------------

  sl.registerLazySingleton<NotificationRepository>(
    () => NotificationRepositoryImpl(
      remoteDataSource: sl<NotificationRemoteDataSource>(),
    ),
  );

  // ---------------- Request Permission UseCase ----------------

  sl.registerLazySingleton<RequestNotificationPermissionUseCase>(
    () => RequestNotificationPermissionUseCase(
      repository: sl<NotificationRepository>(),
    ),
  );

  // ---------------- Get FCM Token UseCase ----------------

  sl.registerLazySingleton<GetFcmTokenUseCase>(
    () => GetFcmTokenUseCase(repository: sl<NotificationRepository>()),
  );

  // ---------------- Notification Bloc ----------------

  sl.registerFactory<NotificationBloc>(
    () => NotificationBloc(
      requestNotificationPermissionUseCase:
          sl<RequestNotificationPermissionUseCase>(),
      getFcmTokenUseCase: sl<GetFcmTokenUseCase>(),
    ),
  );
}
