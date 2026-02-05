import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_colors.dart';
import 'dashboard.dart';
import 'login.dart';

export 'add_product.dart';
export 'customer.dart';
export 'customer_list.dart';
export 'dashboard.dart';
export 'product.dart';
export 'profile.dart';
export 'reports.dart';
export 'sale.dart';
export 'sales_history.dart';
export 'sample_data.dart';
export 'login.dart';
export 'staff.dart';
export 'stock_movements.dart';
export 'customer_profile.dart';
export 'sale_details.dart';

void main() {
  runApp(const MiniShopApp());
}

class MiniShopApp extends StatelessWidget {
  const MiniShopApp({super.key});

  @override
  Widget build(BuildContext context) {
    final baseTheme = ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: AppColors.background,
      colorScheme: ColorScheme.fromSeed(seedColor: AppColors.green),
    );

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Mini Shop System',
      theme: baseTheme.copyWith(
        textTheme: GoogleFonts.manropeTextTheme(baseTheme.textTheme).apply(
          bodyColor: AppColors.textPrimary,
          displayColor: AppColors.textPrimary,
        ),
        bottomNavigationBarTheme: const BottomNavigationBarThemeData(
          backgroundColor: Colors.white,
          selectedItemColor: AppColors.green,
          unselectedItemColor: AppColors.textPrimary,
          selectedLabelStyle: TextStyle(fontWeight: FontWeight.w600),
          unselectedLabelStyle: TextStyle(fontWeight: FontWeight.w600),
          type: BottomNavigationBarType.fixed,
        ),
      ),
      home: const LoginScreen(),
    );
  }
}
