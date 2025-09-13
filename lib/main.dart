import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'services/auth_provider.dart';
import 'screens/login_screen.dart';
import 'screens/league_dashboard.dart';
import 'screens/team_dashboard.dart';
import 'screens/admin_dashboard.dart';
import 'screens/test_input_screen.dart';
import 'utils/app_colors.dart';

void main() {
  runApp(const VolleyballDraftApp());
}

class VolleyballDraftApp extends StatelessWidget {
  const VolleyballDraftApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => AuthProvider(),
      child: MaterialApp(
        title: 'Draft Portal',
        theme: ThemeData(
          colorScheme: const ColorScheme.light(
            primary: AppColors.black,
            secondary: AppColors.white,
            surface: AppColors.white,
            onPrimary: AppColors.onPrimary,
            onSecondary: AppColors.onSecondary,
            onSurface: AppColors.primaryText,
          ),
          scaffoldBackgroundColor: AppColors.scaffoldBackground,
          useMaterial3: true,
        ),
        initialRoute: '/login',
        routes: {
          '/login': (context) => const LoginScreen(),
          '/test-input': (context) => const TestInputScreen(),
          '/league-dashboard': (context) => const LeagueDashboard(),
          '/team-dashboard': (context) => const TeamDashboard(),
          '/admin-dashboard': (context) => const AdminDashboard(),
        },
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}
