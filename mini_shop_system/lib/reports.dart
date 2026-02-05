import 'package:flutter/material.dart';

import 'app_colors.dart';

class ReportsScreen extends StatelessWidget {
  const ReportsScreen({super.key});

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
                    'Reports',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: const [
                    _RangeChip(label: 'This Month', isSelected: true),
                    SizedBox(width: 10),
                    _RangeChip(label: 'Last 30 Days', isSelected: false),
                    SizedBox(width: 10),
                    _RangeChip(label: 'Custom', isSelected: false),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              Row(
                children: const [
                  Expanded(
                    child: _KpiCard(
                      label: 'Total Sales',
                      value: r'$8,420',
                      icon: Icons.savings_rounded,
                      iconBackground: AppColors.greenSoft,
                      iconColor: AppColors.greenDark,
                    ),
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: _KpiCard(
                      label: 'Orders',
                      value: '143',
                      icon: Icons.receipt_long_rounded,
                      iconBackground: AppColors.blueSoft,
                      iconColor: AppColors.blue,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: const [
                  Expanded(
                    child: _KpiCard(
                      label: 'Avg. Order',
                      value: r'$58.90',
                      icon: Icons.bar_chart_rounded,
                      iconBackground: AppColors.greenSoft,
                      iconColor: AppColors.greenDark,
                    ),
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: _KpiCard(
                      label: 'Due',
                      value: r'$320',
                      icon: Icons.warning_amber_rounded,
                      iconBackground: AppColors.redSoft,
                      iconColor: AppColors.red,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 22),
              Text(
                'Sales Trend',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
              ),
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.card,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppColors.line),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: const [
                    _MiniBar(height: 36),
                    _MiniBar(height: 48),
                    _MiniBar(height: 28),
                    _MiniBar(height: 60),
                    _MiniBar(height: 42),
                    _MiniBar(height: 70),
                    _MiniBar(height: 54),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              Text(
                'Top Products',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
              ),
              const SizedBox(height: 12),
              const _ListCard(
                items: [
                  _ListItemData('Organic Honey Jar', '124 sold'),
                  _ListItemData('Tomato Ketchup', '98 sold'),
                  _ListItemData('Peanut Butter Jar', '76 sold'),
                ],
              ),
              const SizedBox(height: 20),
              Text(
                'Low Stock',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
              ),
              const SizedBox(height: 12),
              const _ListCard(
                items: [
                  _ListItemData('Peanut Butter Jar', 'Only 4 left'),
                  _ListItemData('Milk Powder', 'Only 2 left'),
                  _ListItemData('Canned Tuna', 'Out of stock'),
                ],
              ),
              const SizedBox(height: 20),
              Text(
                'Top Customers',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
              ),
              const SizedBox(height: 12),
              const _ListCard(
                items: [
                  _ListItemData('Amina Yusuf', r'$1,420'),
                  _ListItemData('Fatima Nur', r'$1,050'),
                  _ListItemData('Mohamed Ali', r'$870'),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _RangeChip extends StatelessWidget {
  const _RangeChip({required this.label, required this.isSelected});

  final String label;
  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    final color = isSelected ? AppColors.greenDark : AppColors.textPrimary;
    return ChoiceChip(
      label: Text(
        label,
        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: color,
              fontWeight: FontWeight.w700,
            ),
      ),
      selected: isSelected,
      onSelected: (_) {},
      selectedColor: AppColors.greenSoft,
      backgroundColor: Colors.white,
      side: const BorderSide(color: AppColors.chipBorder),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      showCheckmark: false,
    );
  }
}

class _KpiCard extends StatelessWidget {
  const _KpiCard({
    required this.label,
    required this.value,
    required this.icon,
    required this.iconBackground,
    required this.iconColor,
  });

  final String label;
  final String value;
  final IconData icon;
  final Color iconBackground;
  final Color iconColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.line),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 34,
            width: 34,
            decoration: BoxDecoration(
              color: iconBackground,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: iconColor, size: 20),
          ),
          const SizedBox(height: 12),
          Text(
            label,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: AppColors.textMuted,
                  fontWeight: FontWeight.w600,
                ),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
          ),
        ],
      ),
    );
  }
}

class _MiniBar extends StatelessWidget {
  const _MiniBar({required this.height});

  final double height;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 12,
      height: height,
      decoration: BoxDecoration(
        color: AppColors.greenSoft,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppColors.green),
      ),
    );
  }
}

class _ListCard extends StatelessWidget {
  const _ListCard({required this.items});

  final List<_ListItemData> items;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.line),
      ),
      child: Column(
        children: [
          for (var i = 0; i < items.length; i++) ...[
            _ListRow(item: items[i]),
            if (i != items.length - 1)
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 8),
                child: Divider(height: 1, color: AppColors.line),
              ),
          ],
        ],
      ),
    );
  }
}

class _ListRow extends StatelessWidget {
  const _ListRow({required this.item});

  final _ListItemData item;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          item.title,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w700,
              ),
        ),
        Text(
          item.value,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: AppColors.textMuted,
                fontWeight: FontWeight.w600,
              ),
        ),
      ],
    );
  }
}

class _ListItemData {
  const _ListItemData(this.title, this.value);

  final String title;
  final String value;
}
