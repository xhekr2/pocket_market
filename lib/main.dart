import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pocket_market_module_a_refactor/controllers/app_controller.dart';
import 'package:pocket_market_module_a_refactor/controllers/app_state_provider.dart';
import 'package:pocket_market_module_a_refactor/repositories/auth_repository.dart';
import 'package:pocket_market_module_a_refactor/repositories/product_repository.dart';
import 'package:pocket_market_module_a_refactor/screens/login_screen.dart';
import 'package:pocket_market_module_a_refactor/screens/main_screen.dart';
import 'package:pocket_market_module_a_refactor/store.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setPreferredOrientations([.portraitDown, .portraitUp]);

  final preferences = await SharedPreferences.getInstance();

  final authRepository = AuthRepository();
  final productRepository = ProductRepository();

  final controller = AppController(
    authRepository: authRepository,
    productRepository: productRepository,
    preferences: preferences,
  );

  await controller.init();

  runApp(
    AppStateProvider(
      controller: controller,
      child: MaterialApp(
        navigatorKey: naviKey,
        home: controller.validTkn ? MainScreen() : LoginScreen(),
        theme: ThemeData(
          scaffoldBackgroundColor: bgColor,
          appBarTheme: AppBarTheme(
            backgroundColor: bgColor,
            surfaceTintColor: Colors.transparent,
          ),
        ),
        debugShowCheckedModeBanner: false,
      ),
    ),
  );
}
