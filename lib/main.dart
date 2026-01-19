import 'package:flaword_admin/helper/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'controllers/providers/admin_notifier.dart';
import 'helper/app_theme.dart';
import 'view/widgets/generic_orders_screen.dart';
import 'view/orders/orders_by_status_screen.dart';
import 'view/products/add_product_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const ProviderScope(child: AdminApp()));
}

class AdminApp extends StatelessWidget {
  const AdminApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flaword Admin',
      theme: AppTheme.lightTheme,
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [Locale('ar', ''), Locale('en', '')],
      locale: const Locale('ar', ''),
      home: const SplashScreen(),
    );
  }
}

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _navigateToHome();
  }

  Future<void> _navigateToHome() async {
    await Future.delayed(const Duration(seconds: 2));
    if (!mounted) return;
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const AdminHomeScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset('assets/app_icon.png', width: 120, height: 120),
            const SizedBox(height: 124),
            const CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(AppColors.primary),
            ),
          ],
        ),
      ),
    );
  }
}

class AdminHomeScreen extends StatelessWidget {
  const AdminHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('لوحة التحكم')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: 5,
            children: [
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => GenericOrdersScreen(
                        title: 'الطلبات ذات الأولوية العالية',
                        provider: highPriorityOrdersProvider,
                        fetchFunction: (ref) => ref
                            .read(highPriorityOrdersProvider.notifier)
                            .fetchOrders(),
                      ),
                    ),
                  );
                },
                child: const Text('الطلبات ذات الأولوية العالية'),
              ),
              const SizedBox(height: 12),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => GenericOrdersScreen(
                        title: 'كل الطلبات ذات الأولوية العالية',
                        provider: allHighPriorityOrdersProvider,
                        fetchFunction: (ref) => ref
                            .read(allHighPriorityOrdersProvider.notifier)
                            .fetchOrders(),
                      ),
                    ),
                  );
                },
                child: const Text('كل الطلبات ذات الأولوية العالية'),
              ),
              const SizedBox(height: 12),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => GenericOrdersScreen(
                        title: 'الطلبات حسب التاريخ الأقرب',
                        provider: ordersMostNearbyDateProvider,
                        fetchFunction: (ref) => ref
                            .read(ordersMostNearbyDateProvider.notifier)
                            .fetchOrders(),
                      ),
                    ),
                  );
                },
                child: const Text('الطلبات حسب التاريخ الأقرب'),
              ),
              const SizedBox(height: 12),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const OrdersByStatusScreen(),
                    ),
                  );
                },
                child: const Text('الطلبات حسب الحالة'),
              ),
              const SizedBox(height: 24),
              const Divider(),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const AddProductScreen(),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                ),
                child: const Text('إضافة منتج جديد'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
