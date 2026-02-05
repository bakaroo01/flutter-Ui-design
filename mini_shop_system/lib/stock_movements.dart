import 'package:flutter/material.dart';

import 'app_colors.dart';

class StockMovementsScreen extends StatelessWidget {
  const StockMovementsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(24, 16, 24, 32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back_ios_new_rounded),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    'Stock Movements',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              const _MovementCard(
                product: 'Sugar',
                quantity: 2,
                direction: MovementDirection.out,
                reason: 'Sale #101',
                dateLabel: 'Today · 9:20 AM',
              ),
              const SizedBox(height: 12),
              const _MovementCard(
                product: 'Tomato Ketchup',
                quantity: 10,
                direction: MovementDirection.inward,
                reason: 'Restock',
                dateLabel: 'Yesterday · 4:10 PM',
              ),
              const SizedBox(height: 12),
              const _MovementCard(
                product: 'Canned Tuna',
                quantity: 3,
                direction: MovementDirection.out,
                reason: 'Damaged',
                dateLabel: 'Yesterday · 2:32 PM',
              ),
              const SizedBox(height: 12),
              const _MovementCard(
                product: 'Milk Powder',
                quantity: 1,
                direction: MovementDirection.out,
                reason: 'Sale #104',
                dateLabel: 'Jan 7, 2026 · 11:00 AM',
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MovementCard extends StatelessWidget {
  const _MovementCard({
    required this.product,
    required this.quantity,
    required this.direction,
    required this.reason,
    required this.dateLabel,
  });

  final String product;
  final int quantity;
  final MovementDirection direction;
  final String reason;
  final String dateLabel;

  @override
  Widget build(BuildContext context) {
    final isIn = direction == MovementDirection.inward;
    final color = isIn ? AppColors.green : AppColors.red;
    final sign = isIn ? '+' : '-';
    final label = isIn ? 'Stock In' : 'Stock Out';

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.cardMuted,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.line),
      ),
      child: Row(
        children: [
          Container(
            height: 38,
            width: 38,
            decoration: BoxDecoration(
              color: color.withOpacity(0.15),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(
              isIn ? Icons.arrow_downward : Icons.arrow_upward,
              color: color,
              size: 18,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  product,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                ),
                const SizedBox(height: 4),
                Text(
                  '$label · $reason',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppColors.textMuted,
                        fontWeight: FontWeight.w600,
                      ),
                ),
                const SizedBox(height: 4),
                Text(
                  dateLabel,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppColors.textMuted,
                        fontWeight: FontWeight.w600,
                      ),
                ),
              ],
            ),
          ),
          Text(
            '$sign$quantity',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: color,
                  fontWeight: FontWeight.w800,
                ),
          ),
        ],
      ),
    );
  }
}

enum MovementDirection { inward, out }
