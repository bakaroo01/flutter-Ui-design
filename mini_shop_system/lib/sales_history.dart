import 'package:flutter/material.dart';

import 'app_colors.dart';
import 'customer_list.dart';
import 'product.dart';
import 'sale.dart';
import 'sale_details.dart';

class SalesHistoryScreen extends StatefulWidget {
  const SalesHistoryScreen({super.key});

  @override
  State<SalesHistoryScreen> createState() => _SalesHistoryScreenState();
}

class _SalesHistoryScreenState extends State<SalesHistoryScreen> {
  SalesFilter _filter = SalesFilter.all;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      bottomNavigationBar: const _SalesBottomNav(),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(24, 16, 24, 32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Sales History',
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                  ),
                  _AddSaleButton(
                    onPressed: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => const SaleScreen(),
                        ),
                      );
                    },
                  ),
                ],
              ),
              const SizedBox(height: 16),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    _MonthFilterButton(
                      label: 'This Month',
                      onPressed: () {},
                    ),
                    const SizedBox(width: 12),
                    _FilterChip(
                      label: 'All',
                      isSelected: _filter == SalesFilter.all,
                      onSelected: () {
                        setState(() => _filter = SalesFilter.all);
                      },
                    ),
                    const SizedBox(width: 10),
                    _FilterChip(
                      label: 'Paid',
                      isSelected: _filter == SalesFilter.paid,
                      onSelected: () {
                        setState(() => _filter = SalesFilter.paid);
                      },
                    ),
                    const SizedBox(width: 10),
                    _FilterChip(
                      label: 'Unpaid',
                      isSelected: _filter == SalesFilter.unpaid,
                      onSelected: () {
                        setState(() => _filter = SalesFilter.unpaid);
                      },
                    ),
                    const SizedBox(width: 10),
                    _FilterChip(
                      label: 'Partial',
                      isSelected: _filter == SalesFilter.partial,
                      onSelected: () {
                        setState(() => _filter = SalesFilter.partial);
                      },
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              ..._buildSaleCards(context),
            ],
          ),
        ),
      ),
    );
  }

  List<Widget> _buildSaleCards(BuildContext context) {
    final cards = <Widget>[];
    for (var i = 0; i < _sales.length; i++) {
      final sale = _sales[i];
      if (_filter != SalesFilter.all &&
          _filter != sale.status.filterValue) {
        continue;
      }
      cards.add(_SaleCard(sale: sale));
      if (i != _sales.length - 1) {
        cards.add(const SizedBox(height: 16));
      }
    }
    return cards;
  }
}

class _AddSaleButton extends StatelessWidget {
  const _AddSaleButton({required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 42,
      width: 42,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.green,
          foregroundColor: Colors.white,
          elevation: 2,
          padding: EdgeInsets.zero,
          shape: const CircleBorder(),
        ),
        child: const Icon(Icons.add, size: 24),
      ),
    );
  }
}

class _MonthFilterButton extends StatelessWidget {
  const _MonthFilterButton({required this.label, required this.onPressed});

  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return TextButton.icon(
      onPressed: onPressed,
      style: TextButton.styleFrom(
        backgroundColor: AppColors.greenSoft,
        foregroundColor: AppColors.greenDark,
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: const BorderSide(color: AppColors.green),
        ),
      ),
      icon: const Icon(Icons.calendar_month_outlined, size: 18),
      label: Row(
        children: [
          Text(
            label,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
          ),
          const SizedBox(width: 6),
          const Icon(Icons.keyboard_arrow_down_rounded, size: 18),
        ],
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  const _FilterChip({
    required this.label,
    required this.isSelected,
    required this.onSelected,
  });

  final String label;
  final bool isSelected;
  final VoidCallback onSelected;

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
      onSelected: (_) => onSelected(),
      selectedColor: AppColors.greenSoft,
      backgroundColor: Colors.white,
      side: const BorderSide(color: AppColors.chipBorder),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      showCheckmark: false,
    );
  }
}

class _SaleCard extends StatelessWidget {
  const _SaleCard({required this.sale});

  final _SaleData sale;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.cardMuted,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.line),
      ),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          '#${sale.orderNumber}',
                          style: Theme.of(context)
                              .textTheme
                              .titleSmall
                              ?.copyWith(
                                fontWeight: FontWeight.w800,
                              ),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          sale.dateLabel,
                          style: Theme.of(context)
                              .textTheme
                              .bodySmall
                              ?.copyWith(
                                color: AppColors.textMuted,
                                fontWeight: FontWeight.w600,
                              ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      sale.customerName,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w800,
                          ),
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        Icon(
                          sale.method == PaymentMethod.cash
                              ? Icons.payments_outlined
                              : Icons.credit_card,
                          size: 16,
                          color: AppColors.textMuted,
                        ),
                        const SizedBox(width: 6),
                        Text(
                          sale.methodLabel,
                          style: Theme.of(context)
                              .textTheme
                              .bodySmall
                              ?.copyWith(
                                color: AppColors.textMuted,
                                fontWeight: FontWeight.w600,
                              ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              IconButton(
                icon: const Icon(Icons.remove_red_eye_outlined, size: 18),
                color: AppColors.textMuted,
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => SaleDetailsScreen(
                        orderNumber: sale.orderNumber,
                        customerName: sale.customerName,
                        dateLabel: sale.dateLabel,
                        amountLabel: sale.amountLabel,
                        statusLabel: sale.status.label,
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Text(
                sale.amountLabel,
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Divider(color: AppColors.line, height: 1),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: _AmountColumn(
                  label: 'Paid',
                  value: sale.paidLabel,
                  valueColor: sale.status == SaleStatus.paid
                      ? AppColors.green
                      : AppColors.textPrimary,
                ),
              ),
              Expanded(
                child: _AmountColumn(
                  label: 'Due',
                  value: sale.dueLabel,
                  valueColor: sale.status == SaleStatus.unpaid
                      ? AppColors.red
                      : AppColors.textPrimary,
                ),
              ),
              _StatusPill(status: sale.status),
            ],
          ),
        ],
      ),
    );
  }
}

class _AmountColumn extends StatelessWidget {
  const _AmountColumn({
    required this.label,
    required this.value,
    required this.valueColor,
  });

  final String label;
  final String value;
  final Color valueColor;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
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
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: valueColor,
                fontWeight: FontWeight.w700,
              ),
        ),
      ],
    );
  }
}

class _StatusPill extends StatelessWidget {
  const _StatusPill({required this.status});

  final SaleStatus status;

  @override
  Widget build(BuildContext context) {
    final statusColor = status.color;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: statusColor.withOpacity(0.15),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: statusColor),
      ),
      child: Text(
        status.label,
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
              color: statusColor,
              fontWeight: FontWeight.w700,
            ),
      ),
    );
  }
}

class _SalesBottomNav extends StatelessWidget {
  const _SalesBottomNav();

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: 2,
      onTap: (index) {
        if (index == 0) {
          Navigator.of(context).popUntil((route) => route.isFirst);
        } else if (index == 1) {
          Navigator.of(context).push(
            MaterialPageRoute(builder: (_) => const ProductScreen()),
          );
        } else if (index == 3) {
          Navigator.of(context).push(
            MaterialPageRoute(builder: (_) => const CustomerListScreen()),
          );
        }
      },
      items: const [
        BottomNavigationBarItem(
          icon: Icon(Icons.home_rounded),
          label: 'Home',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.inventory_2_outlined),
          label: 'Product',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.shopping_cart_outlined),
          label: 'Sales',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.people_alt_outlined),
          label: 'Customer',
        ),
      ],
    );
  }
}

enum SalesFilter { all, paid, unpaid, partial }

enum SaleStatus { paid, unpaid, partial }

extension on SaleStatus {
  String get label {
    switch (this) {
      case SaleStatus.paid:
        return 'PAID';
      case SaleStatus.unpaid:
        return 'UNPAID';
      case SaleStatus.partial:
        return 'PARTIAL';
    }
  }

  Color get color {
    switch (this) {
      case SaleStatus.paid:
        return AppColors.green;
      case SaleStatus.unpaid:
        return AppColors.red;
      case SaleStatus.partial:
        return const Color(0xFFF6B23E);
    }
  }

  SalesFilter get filterValue {
    switch (this) {
      case SaleStatus.paid:
        return SalesFilter.paid;
      case SaleStatus.unpaid:
        return SalesFilter.unpaid;
      case SaleStatus.partial:
        return SalesFilter.partial;
    }
  }
}

enum PaymentMethod { card, cash }

class _SaleData {
  const _SaleData({
    required this.orderNumber,
    required this.dateLabel,
    required this.customerName,
    required this.method,
    required this.amountLabel,
    required this.paidLabel,
    required this.dueLabel,
    required this.status,
  });

  final String orderNumber;
  final String dateLabel;
  final String customerName;
  final PaymentMethod method;
  final String amountLabel;
  final String paidLabel;
  final String dueLabel;
  final SaleStatus status;

  String get methodLabel {
    switch (method) {
      case PaymentMethod.card:
        return 'Card Payment';
      case PaymentMethod.cash:
        return 'Cash';
    }
  }
}

const List<_SaleData> _sales = [
  _SaleData(
    orderNumber: '453',
    dateLabel: 'Today 8-Jan-2026',
    customerName: 'Duniyo',
    method: PaymentMethod.card,
    amountLabel: r'$467',
    paidLabel: r'$467',
    dueLabel: r'$0.00',
    status: SaleStatus.paid,
  ),
  _SaleData(
    orderNumber: '452',
    dateLabel: 'Yesterday 7-Jan-2026',
    customerName: 'Nuurto',
    method: PaymentMethod.cash,
    amountLabel: r'$320',
    paidLabel: r'$100',
    dueLabel: r'$220',
    status: SaleStatus.partial,
  ),
  _SaleData(
    orderNumber: '453',
    dateLabel: 'Yesterday 7-Jan-2026',
    customerName: 'Nuur',
    method: PaymentMethod.card,
    amountLabel: r'$500',
    paidLabel: r'$0',
    dueLabel: r'$500',
    status: SaleStatus.unpaid,
  ),
];
