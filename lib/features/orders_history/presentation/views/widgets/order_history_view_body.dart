import 'package:bookly/core/helpers/show_snack_bar.dart';
import 'package:bookly/core/utils/service_locator.dart';
import 'package:bookly/features/orders_history/data/repos/order_history_repo.dart';
import 'package:bookly/features/orders_history/presentation/views/widgets/order_item_card.dart';
import 'package:bookly/features/orders_history/presentation/views/widgets/order_summary_card.dart';
import 'package:bookly/features/orders_history/presentation/views/widgets/status_filter_bar.dart';
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class OrderHistoryViewBody extends StatefulWidget {
  const OrderHistoryViewBody({super.key});

  @override
  State<OrderHistoryViewBody> createState() => _OrderHistoryViewBodyState();
}

class _OrderHistoryViewBodyState extends State<OrderHistoryViewBody> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      child: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(child: StatusFilterBar()),
          const SliverToBoxAdapter(child: SizedBox(height: 20)),
          SliverToBoxAdapter(child: OrderSummaryCard()),
          const SliverToBoxAdapter(child: SizedBox(height: 16)),
          SliverList(
            delegate: SliverChildBuilderDelegate(
              (context, index) => Padding(
                padding: const EdgeInsets.only(top: 10),
                child: OrderItemCard(),
              ),
              childCount: 10,
            ),
          ),
        ],
      ),
    );
  }
}
