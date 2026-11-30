import 'package:bookly/core/failures/errors.dart';
import 'package:bookly/features/orders_history/data/models/order_history_item_preview_model.dart';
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

  Future<Either<Failure, List<OrderHistoryItemPreviewModel>>>
  getOrderHistoryItems(int orderId) async {
    try {
      final response = await supabase
          .from('order_items')
          .select('''
          quantity,
          unit_price,
          books (
            title,
            image_url,
            authors (
              first_name,
              last_name
            )
          )
        ''')
          .eq('order_id', orderId)
          .order('order_item_id');

      final items = (response as List).map((row) {
        final book = row['books'] as Map<String, dynamic>;
        final author = book['authors'] as Map<String, dynamic>?;

        return OrderHistoryItemPreviewModel.fromJson({
          'imageUrl': book['image_url'] ?? '',
          'title': book['title'],
          'author': author == null
              ? ''
              : '${author['first_name']} ${author['last_name']}'.trim(),
          'price': row['unit_price'],
          'quantity': row['quantity'],
        });
      }).toList();

      return Right(items);
    } on PostgrestException catch (e) {
      return Left(SupabaseFailure(e.message));
    } catch (e) {
      return Left(SupabaseFailure(e.toString()));
    }
  }
}
