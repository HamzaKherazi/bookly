import 'package:bookly/core/failures/errors.dart';
import 'package:bookly/features/orders_history/data/models/order_history_preview_model.dart';
import 'package:dartz/dartz.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class OrderHistoryRepo {
  final SupabaseClient supabase;

  OrderHistoryRepo(this.supabase);

  Future<Either<Failure, List<OrderHistoryPreviewModel>>>
  getOrdersHistory() async {
    try {
      final response = await supabase.rpc('get_orders_history');

      final orders = (response as List)
          .map(
            (json) => OrderHistoryPreviewModel.fromJson(
              Map<String, dynamic>.from(json),
            ),
          )
          .toList();

      return right(orders);
    } catch (e) {
      return left(SupabaseFailure(e.toString()));
    }
  }
}
