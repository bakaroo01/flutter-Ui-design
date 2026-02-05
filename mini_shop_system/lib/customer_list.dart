import 'package:flutter/material.dart';

import 'app_colors.dart';
import 'customer.dart';
import 'customer_profile.dart';
import 'product.dart';
import 'sales_history.dart';

class CustomerListScreen extends StatefulWidget {
  const CustomerListScreen({super.key});

  @override
  State<CustomerListScreen> createState() => _CustomerListScreenState();
}

class _CustomerListScreenState extends State<CustomerListScreen> {
  CustomerFilter _filter = CustomerFilter.all;
  final TextEditingController _searchController = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final allCount = _customers.length;
    final activeCount = _customers.where((c) => c.isActive).length;
    final dueCount = _customers.where((c) => c.dueAmount > 0).length;

    final visibleCustomers = _customers.where((customer) {
      if (_filter == CustomerFilter.due && customer.dueAmount == 0) {
        return false;
      }
      if (_filter == CustomerFilter.active && !customer.isActive) {
        return false;
      }
      if (_query.trim().isEmpty) {
        return true;
      }
      final q = _query.toLowerCase();
      return customer.name.toLowerCase().contains(q) ||
          customer.phone.toLowerCase().contains(q);
    }).toList();

    final cards = <Widget>[];
    for (var i = 0; i < visibleCustomers.length; i++) {
      final customer = visibleCustomers[i];
      cards.add(
        GestureDetector(
          onTap: () {
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => CustomerProfileScreen(
                  name: customer.name,
                  phone: customer.phone,
                  totalSpentLabel: customer.totalSpentLabel,
                  dueLabel: customer.dueLabel,
                ),
              ),
            );
          },
          child: _CustomerCard(customer: customer),
        ),
      );
      if (i != visibleCustomers.length - 1) {
        cards.add(const SizedBox(height: 16));
      }
    }

    return Scaffold(
      backgroundColor: AppColors.background,
      bottomNavigationBar: const _CustomerBottomNav(),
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
                    'Customers',
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                  ),
                  _AddCustomerButton(
                    onPressed: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => const CustomerScreen(),
                        ),
                      );
                    },
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: _SummaryCard(
                      label: 'Total',
                      value: allCount.toString(),
                      icon: Icons.people_alt_rounded,
                      iconBackground: AppColors.blueSoft,
                      iconColor: AppColors.blue,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _SummaryCard(
                      label: 'Active',
                      value: activeCount.toString(),
                      icon: Icons.check_circle_outline,
                      iconBackground: AppColors.greenSoft,
                      iconColor: AppColors.greenDark,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _SummaryCard(
                      label: 'Due',
                      value: dueCount.toString(),
                      icon: Icons.warning_amber_rounded,
                      iconBackground: AppColors.redSoft,
                      iconColor: AppColors.red,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              TextField(
                controller: _searchController,
                onChanged: (value) {
                  setState(() => _query = value);
                },
                decoration: InputDecoration(
                  hintText: 'Search by name or phone...',
                  hintStyle: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppColors.textMuted,
                        fontWeight: FontWeight.w600,
                      ),
                  prefixIcon:
                      const Icon(Icons.search, color: AppColors.textMuted),
                  filled: true,
                  fillColor: AppColors.searchBackground,
                  contentPadding: const EdgeInsets.symmetric(vertical: 12),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              const SizedBox(height: 16),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    _FilterChip(
                      label: 'All ($allCount)',
                      isSelected: _filter == CustomerFilter.all,
                      onSelected: () {
                        setState(() => _filter = CustomerFilter.all);
                      },
                    ),
                    const SizedBox(width: 12),
                    _FilterChip(
                      label: 'Active ($activeCount)',
                      isSelected: _filter == CustomerFilter.active,
                      onSelected: () {
                        setState(() => _filter = CustomerFilter.active);
                      },
                    ),
                    const SizedBox(width: 12),
                    _FilterChip(
                      label: 'Due ($dueCount)',
                      isSelected: _filter == CustomerFilter.due,
                      onSelected: () {
                        setState(() => _filter = CustomerFilter.due);
                      },
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              ...cards,
            ],
          ),
        ),
      ),
    );
  }
}

class _AddCustomerButton extends StatelessWidget {
  const _AddCustomerButton({required this.onPressed});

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

class _SummaryCard extends StatelessWidget {
  const _SummaryCard({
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
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.line),
      ),
      child: Row(
        children: [
          Container(
            height: 34,
            width: 34,
            decoration: BoxDecoration(
              color: iconBackground,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: iconColor, size: 18),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppColors.textMuted,
                        fontWeight: FontWeight.w600,
                      ),
                ),
                const SizedBox(height: 2),
                Text(
                  value,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                ),
              ],
            ),
          ),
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

class _CustomerCard extends StatelessWidget {
  const _CustomerCard({required this.customer});

  final _CustomerData customer;

  @override
  Widget build(BuildContext context) {
    final dueColor = customer.dueAmount > 0 ? AppColors.red : AppColors.green;
    final initials = customer.name.isEmpty
        ? '?'
        : customer.name.trim().split(' ').map((e) => e[0]).take(2).join();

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
              CircleAvatar(
                radius: 24,
                backgroundColor: AppColors.greenSoft,
                child: Text(
                  initials.toUpperCase(),
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppColors.greenDark,
                        fontWeight: FontWeight.w800,
                      ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      customer.name,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w800,
                          ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      customer.phone,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: AppColors.textMuted,
                            fontWeight: FontWeight.w600,
                          ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Last order ${customer.lastOrderLabel}',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: AppColors.textMuted,
                            fontWeight: FontWeight.w600,
                          ),
                    ),
                  ],
                ),
              ),
              Icon(Icons.remove_red_eye_outlined,
                  size: 18, color: AppColors.textMuted),
            ],
          ),
          const SizedBox(height: 12),
          Divider(color: AppColors.line, height: 1),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: _AmountColumn(
                  label: 'Total Spent',
                  value: customer.totalSpentLabel,
                  valueColor: AppColors.textPrimary,
                ),
              ),
              Expanded(
                child: _AmountColumn(
                  label: 'Due',
                  value: customer.dueLabel,
                  valueColor: dueColor,
                ),
              ),
              _StatusPill(
                label: customer.dueAmount > 0 ? 'DUE' : 'ACTIVE',
                color: customer.dueAmount > 0
                    ? AppColors.red
                    : AppColors.green,
              ),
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
  const _StatusPill({required this.label, required this.color});

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.15),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color),
      ),
      child: Text(
        label,
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
              color: color,
              fontWeight: FontWeight.w700,
            ),
      ),
    );
  }
}

class _CustomerBottomNav extends StatelessWidget {
  const _CustomerBottomNav();

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: 3,
      onTap: (index) {
        if (index == 0) {
          Navigator.of(context).popUntil((route) => route.isFirst);
        } else if (index == 1) {
          Navigator.of(context).push(
            MaterialPageRoute(builder: (_) => const ProductScreen()),
          );
        } else if (index == 2) {
          Navigator.of(context).push(
            MaterialPageRoute(builder: (_) => const SalesHistoryScreen()),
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

enum CustomerFilter { all, active, due }

class _CustomerData {
  const _CustomerData({
    required this.name,
    required this.phone,
    required this.lastOrderLabel,
    required this.totalSpentLabel,
    required this.dueLabel,
    required this.dueAmount,
    required this.isActive,
  });

  final String name;
  final String phone;
  final String lastOrderLabel;
  final String totalSpentLabel;
  final String dueLabel;
  final double dueAmount;
  final bool isActive;
}

const List<_CustomerData> _customers = [
  _CustomerData(
    name: 'Amina Yusuf',
    phone: '+1 323 555 0191',
    lastOrderLabel: '#2034 · Jan 8, 2026',
    totalSpentLabel: r'$1,420',
    dueLabel: r'$0.00',
    dueAmount: 0,
    isActive: true,
  ),
  _CustomerData(
    name: 'Mohamed Ali',
    phone: '+1 415 555 0147',
    lastOrderLabel: '#2031 · Jan 7, 2026',
    totalSpentLabel: r'$870',
    dueLabel: r'$120',
    dueAmount: 120,
    isActive: true,
  ),
  _CustomerData(
    name: 'Fatima Nur',
    phone: '+1 646 555 0123',
    lastOrderLabel: '#2028 · Jan 5, 2026',
    totalSpentLabel: r'$2,050',
    dueLabel: r'$0.00',
    dueAmount: 0,
    isActive: false,
  ),
  _CustomerData(
    name: 'Nuurto',
    phone: '+1 212 555 0188',
    lastOrderLabel: '#2022 · Dec 30, 2025',
    totalSpentLabel: r'$560',
    dueLabel: r'$80',
    dueAmount: 80,
    isActive: true,
  ),
];
