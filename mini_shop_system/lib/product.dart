import 'package:flutter/material.dart';

import 'add_product.dart';
import 'app_colors.dart';
import 'customer_list.dart';
import 'sales_history.dart';
import 'stock_movements.dart';

class ProductScreen extends StatefulWidget {
  const ProductScreen({super.key});

  @override
  State<ProductScreen> createState() => _ProductScreenState();
}

class _ProductScreenState extends State<ProductScreen> {
  ProductFilter _filter = ProductFilter.all;
  final TextEditingController _searchController = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final visibleProducts = _products.where((product) {
      switch (_filter) {
        case ProductFilter.lowStock:
          return product.status == StockStatus.lowStock;
        case ProductFilter.outOfStock:
          return product.status == StockStatus.outOfStock;
        case ProductFilter.all:
          return true;
      }
    }).where((product) {
      if (_query.trim().isEmpty) {
        return true;
      }
      return product.name.toLowerCase().contains(_query.toLowerCase());
    }).toList();

    final productCards = <Widget>[];
    for (var i = 0; i < visibleProducts.length; i++) {
      productCards.add(_ProductCard(product: visibleProducts[i]));
      if (i != visibleProducts.length - 1) {
        productCards.add(const SizedBox(height: 16));
      }
    }

    return Scaffold(
      bottomNavigationBar: const _ProductBottomNav(),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(24, 16, 24, 28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Products',
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                  ),
                  Row(
                    children: [
                      _HeaderIconButton(
                        icon: Icons.list_alt_rounded,
                        background: AppColors.card,
                        foreground: AppColors.textPrimary,
                        border: AppColors.line,
                        onPressed: () {
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (_) => const StockMovementsScreen(),
                            ),
                          );
                        },
                      ),
                      const SizedBox(width: 10),
                      _HeaderIconButton(
                        icon: Icons.add,
                        background: AppColors.green,
                        foreground: Colors.white,
                        border: AppColors.green,
                        onPressed: () {
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (_) => const AddProductScreen(),
                            ),
                          );
                        },
                      ),
                    ],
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
                  hintText: 'Search by name...',
                  hintStyle: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppColors.textMuted,
                        fontWeight: FontWeight.w600,
                      ),
                  prefixIcon: const Icon(Icons.search, color: AppColors.textMuted),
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
                      label: 'All Items',
                      isSelected: _filter == ProductFilter.all,
                      onSelected: () {
                        setState(() => _filter = ProductFilter.all);
                      },
                    ),
                    const SizedBox(width: 12),
                    _FilterChip(
                      label: 'Low Stock',
                      isSelected: _filter == ProductFilter.lowStock,
                      onSelected: () {
                        setState(() => _filter = ProductFilter.lowStock);
                      },
                    ),
                    const SizedBox(width: 12),
                    _FilterChip(
                      label: 'Out Of Stock',
                      isSelected: _filter == ProductFilter.outOfStock,
                      onSelected: () {
                        setState(() => _filter = ProductFilter.outOfStock);
                      },
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              Column(children: productCards),
            ],
          ),
        ),
      ),
    );
  }
}

class _HeaderIconButton extends StatelessWidget {
  const _HeaderIconButton({
    required this.icon,
    required this.background,
    required this.foreground,
    required this.border,
    required this.onPressed,
  });

  final IconData icon;
  final Color background;
  final Color foreground;
  final Color border;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 42,
      width: 42,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: background,
          foregroundColor: foreground,
          elevation: 1,
          padding: EdgeInsets.zero,
          shape: CircleBorder(
            side: BorderSide(color: border),
          ),
        ),
        child: Icon(icon, size: 22),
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
    final textStyle = Theme.of(context).textTheme.bodyMedium?.copyWith(
          color: isSelected ? AppColors.greenDark : AppColors.textPrimary,
          fontWeight: FontWeight.w700,
        );

    return ChoiceChip(
      label: Text(label, style: textStyle),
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

class _ProductCard extends StatelessWidget {
  const _ProductCard({required this.product});

  final _ProductData product;

  @override
  Widget build(BuildContext context) {
    final isLow = product.status == StockStatus.lowStock;
    final isOut = product.status == StockStatus.outOfStock;
    final stockColor = (isLow || isOut) ? AppColors.red : AppColors.greenDark;
    final stockIcon = isOut
        ? const Icon(Icons.remove_circle_outline, size: 14, color: AppColors.red)
        : isLow
            ? const Icon(Icons.warning_amber_rounded,
                size: 14, color: AppColors.red)
            : Container(
                width: 8,
                height: 8,
                decoration: const BoxDecoration(
                  color: AppColors.green,
                  shape: BoxShape.circle,
                ),
              );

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
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: SizedBox(
                  width: 64,
                  height: 64,
                  child: Image.asset(
                    product.imageAsset,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(
                      color: AppColors.line,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      product.name,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w800,
                          ),
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        stockIcon,
                        const SizedBox(width: 6),
                        Text(
                          product.stockLabel,
                          style:
                              Theme.of(context).textTheme.bodySmall?.copyWith(
                                    color: stockColor,
                                    fontWeight: FontWeight.w700,
                                  ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Text(
                product.price,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: _ActionButton(
                  label: product.primaryActionLabel,
                  icon: (isLow || isOut)
                      ? Icons.inventory_2_outlined
                      : Icons.edit,
                  background: AppColors.greenSoft,
                  foreground: AppColors.textPrimary,
                  onPressed: () {},
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _ActionButton(
                  label: 'Delete',
                  icon: Icons.delete_outline,
                  background: AppColors.redSoft,
                  foreground: AppColors.red,
                  onPressed: () {},
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  const _ActionButton({
    required this.label,
    required this.icon,
    required this.background,
    required this.foreground,
    required this.onPressed,
  });

  final String label;
  final IconData icon;
  final Color background;
  final Color foreground;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 36,
      child: TextButton.icon(
        onPressed: onPressed,
        style: TextButton.styleFrom(
          backgroundColor: background,
          foregroundColor: foreground,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        icon: Icon(icon, size: 18),
        label: Text(
          label,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w700,
              ),
        ),
      ),
    );
  }
}

class _ProductBottomNav extends StatelessWidget {
  const _ProductBottomNav();

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: 1,
      onTap: (index) {
        if (index == 0) {
          Navigator.of(context).popUntil((route) => route.isFirst);
        } else if (index == 2) {
          Navigator.of(context).push(
            MaterialPageRoute(builder: (_) => const SalesHistoryScreen()),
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

enum ProductFilter { all, lowStock, outOfStock }

enum StockStatus { inStock, lowStock, outOfStock }

class _ProductData {
  const _ProductData({
    required this.name,
    required this.price,
    required this.stockLabel,
    required this.status,
    required this.primaryActionLabel,
    required this.imageAsset,
  });

  final String name;
  final String price;
  final String stockLabel;
  final StockStatus status;
  final String primaryActionLabel;
  final String imageAsset;
}

const List<_ProductData> _products = [
  _ProductData(
    name: 'Hand Soap',
    price: r'$5',
    stockLabel: '20 in stock',
    status: StockStatus.inStock,
    primaryActionLabel: 'Edit',
    imageAsset: 'assets/images/products/hand_soap.jpg',
  ),
  _ProductData(
    name: 'Organic Honey Jar',
    price: r'$12',
    stockLabel: '34 in stock',
    status: StockStatus.inStock,
    primaryActionLabel: 'Edit',
    imageAsset: 'assets/images/products/honey_jar.jpg',
  ),
  _ProductData(
    name: 'Peanut Butter Jar',
    price: r'$9',
    stockLabel: 'Only 4 left',
    status: StockStatus.lowStock,
    primaryActionLabel: 'Restock',
    imageAsset: 'assets/images/products/peanut_butter_jar.jpg',
  ),
  _ProductData(
    name: 'Milk Powder',
    price: r'$8',
    stockLabel: 'Only 2 left',
    status: StockStatus.lowStock,
    primaryActionLabel: 'Restock',
    imageAsset: 'assets/images/products/milk_powder.jpg',
  ),
  _ProductData(
    name: 'Canned Tuna',
    price: r'$4',
    stockLabel: 'Out of stock',
    status: StockStatus.outOfStock,
    primaryActionLabel: 'Restock',
    imageAsset: 'assets/images/products/canned_tuna.jpg',
  ),
  _ProductData(
    name: 'Brown Bread Loaf',
    price: r'$3',
    stockLabel: '28 in stock',
    status: StockStatus.inStock,
    primaryActionLabel: 'Edit',
    imageAsset: 'assets/images/products/brown_bread_loaf.jpg',
  ),
  _ProductData(
    name: 'Tomato Ketchup',
    price: r'$6',
    stockLabel: '58 in stock',
    status: StockStatus.inStock,
    primaryActionLabel: 'Edit',
    imageAsset: 'assets/images/products/tomato_ketchup.jpg',
  ),
  _ProductData(
    name: 'Olive Cooking Oil',
    price: r'$7',
    stockLabel: '60 in stock',
    status: StockStatus.inStock,
    primaryActionLabel: 'Edit',
    imageAsset: 'assets/images/products/olive_cooking_oil.jpg',
  ),
];
