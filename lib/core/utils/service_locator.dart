import 'package:bookly/features/book_details/data/repos/book_details_repo.dart';
import 'package:bookly/features/book_details/data/repos/reviews_repo.dart';
import 'package:bookly/features/book_request/data/repos/request_repo.dart';
import 'package:bookly/features/cart/data/repos/cart_repo.dart';
import 'package:bookly/features/explore/data/repos/explore_repo.dart';
import 'package:bookly/features/favorites/data/repos/favorites_repo.dart';
import 'package:bookly/features/home/data/repos/home_repo.dart';
import 'package:bookly/features/order/data/repos/order_repo.dart';
import 'package:bookly/features/orders_history/data/repos/order_history_repo.dart';
import 'package:bookly/features/payment/data/repos/city_repo.dart';
import 'package:bookly/features/profile/data/repos/profile_info_repo.dart';
import 'package:bookly/features/profile/data/repos/stats_repo.dart';
import 'package:bookly/features/promos/data/repos/promos_repo.dart';
import 'package:get_it/get_it.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

final getIt = GetIt.instance;

void setupDependencies() {
  getIt.registerSingleton<SupabaseClient>(Supabase.instance.client);
  getIt.registerSingleton<ExploreRepo>(ExploreRepo(getIt<SupabaseClient>()));
  getIt.registerSingleton<BookDetailsRepo>(
    BookDetailsRepo(getIt<SupabaseClient>()),
  );
  getIt.registerSingleton<ReviewsRepo>(ReviewsRepo(getIt<SupabaseClient>()));
  getIt.registerSingleton<PromosRepo>(PromosRepo(getIt<SupabaseClient>()));
  getIt.registerSingleton<HomeRepo>(HomeRepo(getIt<SupabaseClient>()));
  getIt.registerSingleton<CartRepo>(CartRepo(getIt<SupabaseClient>()));
  getIt.registerSingleton<OrderRepo>(OrderRepo(getIt<SupabaseClient>()));
  getIt.registerSingleton<CitiesRepo>(CitiesRepo(getIt<SupabaseClient>()));
  getIt.registerSingleton<FavoritesRepo>(
    FavoritesRepo(getIt<SupabaseClient>()),
  );
  getIt.registerSingleton<StatsRepo>(StatsRepo(getIt<SupabaseClient>()));
  getIt.registerSingleton<RequestRepo>(RequestRepo(getIt<SupabaseClient>()));
  getIt.registerSingleton<ProfileInfoRepo>(
    ProfileInfoRepo(getIt<SupabaseClient>()),
  );
  getIt.registerSingleton<OrderHistoryRepo>(
    OrderHistoryRepo(getIt<SupabaseClient>()),
  );
}
