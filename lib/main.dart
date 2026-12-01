import 'package:flutter/material.dart';
import 'widgets/responsive_layout.dart';
import 'screens/welcome_screen.dart';
import 'screens/login_screen.dart';
import 'screens/dashboard_screen.dart';
import 'screens/web_dashboard_screen.dart';
import 'screens/web_inventory_screen.dart';
import 'screens/reports_web_screen.dart';
import 'screens/reports_screen.dart';
import 'screens/team_management_screen.dart';
import 'screens/alerts_screen.dart';
import 'screens/inventory_screen.dart';
import 'screens/register_flow_wrapper.dart';

void main() {
  runApp(const PerdaZeroApp());
}

enum AuthState { welcome, login, authenticated }

class PerdaZeroApp extends StatefulWidget {
  const PerdaZeroApp({super.key});

  @override
  State<PerdaZeroApp> createState() => _PerdaZeroAppState();
}

class _PerdaZeroAppState extends State<PerdaZeroApp> {
  ThemeMode _themeMode = ThemeMode.light;
  AuthState _authState = AuthState.welcome;

  void _toggleDarkMode(bool isDark) {
    setState(() {
      _themeMode = isDark ? ThemeMode.dark : ThemeMode.light;
    });
  }

  void _goToLogin() {
    setState(() {
      _authState = AuthState.login;
    });
  }

  void _onLoginSuccess() {
    setState(() {
      _authState = AuthState.authenticated;
    });
  }

  void _logout() {
    setState(() {
      _authState = AuthState.welcome;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'PerdaZero — Gestão de Perdas e Validades',
      debugShowCheckedModeBanner: false,
      themeMode: _themeMode,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: const Color(0xFF00B779),
        brightness: Brightness.light,
        scaffoldBackgroundColor: const Color(0xFFF8FAFC),
        appBarTheme: const AppBarTheme(
          centerTitle: false,
          elevation: 0,
        ),
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: const Color(0xFF00B779),
        brightness: Brightness.dark,
        appBarTheme: const AppBarTheme(
          centerTitle: false,
          elevation: 0,
        ),
      ),
      home: _buildScreen(),
    );
  }

  Widget _buildScreen() {
    switch (_authState) {
      case AuthState.welcome:
        return WelcomeScreen(
          onEnterStore: _goToLogin,
        );
      case AuthState.login:
        return LoginScreen(
          onLoginSuccess: _onLoginSuccess,
        );
      case AuthState.authenticated:
        return MainShell(
          isDarkMode: _themeMode == ThemeMode.dark,
          onToggleDarkMode: _toggleDarkMode,
          onLogout: _logout,
        );
    }
  }
}

class MainShell extends StatefulWidget {
  final bool isDarkMode;
  final ValueChanged<bool> onToggleDarkMode;
  final VoidCallback onLogout;

  const MainShell({
    super.key,
    required this.isDarkMode,
    required this.onToggleDarkMode,
    required this.onLogout,
  });

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _currentIndex = 0;

  void _navigateToTab(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDesktopOrWeb = MediaQuery.of(context).size.width >= 800;

    final List<Widget> webScreens = [
      WebDashboardScreen(
        onNavigateToRegister: () => _navigateToTab(4),
        onNavigateToInventory: () => _navigateToTab(1),
      ),
      WebInventoryScreen(
        onNewLot: () => _navigateToTab(4),
      ),
      const ReportsWebScreen(),
      const TeamManagementScreen(),
      RegisterFlowWrapper(
        onFinishFlow: () => _navigateToTab(0),
      ),
    ];

    final List<Widget> mobileScreens = [
      DashboardScreen(
        onNavigateToRegister: () => _navigateToTab(5),
        onNavigateToInventory: () => _navigateToTab(2),
        onNavigateToAlerts: () => _navigateToTab(1),
        onNavigateToReports: () => _navigateToTab(3),
        onNavigateToTeam: () => _navigateToTab(4),
      ),
      AlertsScreen(
        onBack: () => _navigateToTab(0),
      ),
      InventoryScreen(
        initialFilter: 'Todos',
        onBack: () => _navigateToTab(0),
      ),
      ReportsScreen(
        onBack: () => _navigateToTab(0),
      ),
      const TeamManagementScreen(),
      RegisterFlowWrapper(
        onFinishFlow: () => _navigateToTab(0),
      ),
    ];

    final currentScreens = isDesktopOrWeb ? webScreens : mobileScreens;

    return ResponsiveLayout(
      selectedIndex: _currentIndex,
      onDestinationSelected: (index) {
        setState(() {
          _currentIndex = index;
        });
      },
      onQuickAdd: () {
        setState(() {
          _currentIndex = isDesktopOrWeb ? 4 : 5;
        });
      },
      onLogout: widget.onLogout,
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 200),
        child: currentScreens[_currentIndex < currentScreens.length ? _currentIndex : 0],
      ),
    );
  }
}
