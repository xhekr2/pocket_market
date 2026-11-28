import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pocket_market_module_a_refactor/controllers/app_controller.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setPreferredOrientations([.portraitDown, .portraitUp]);

  final controller = AppController();

  runApp(AppStateProvider(controller: controller, child: MaterialApp()));
}