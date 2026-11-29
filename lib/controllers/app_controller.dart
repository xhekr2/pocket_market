import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:pocket_market_module_a_refactor/models/product_model.dart';
import 'package:pocket_market_module_a_refactor/repositories/auth_repository.dart';
import 'package:pocket_market_module_a_refactor/repositories/product_repository.dart';
import 'package:pocket_market_module_a_refactor/store.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AppController extends ChangeNotifier {
  final AuthRepository authRepository;
  final ProductRepository productRepository;
  final SharedPreferences preferences;

  new({
    required this.authRepository,
    required this.productRepository,
    required this.preferences,
  });

  bool isLoading = false;
  bool validTkn = false;
  List<ProductModel> products = [];
  Timer? _timer;

  Future<void> init() async {
    tkn = preferences.getString(tknKey);
    validTkn = await authRepository.validTkn();
    if (validTkn) polling();
  }

  Future<void> login(Map body) async {
    await authRepository.login(body, preferences);
    polling();
  }

  Future<void> signup(Map body) async => await authRepository.signup(body);

  void polling() {
    if (_timer != null) return;
    _timer = Timer.periodic(
      const Duration(seconds: 30),
      (timer) async => await getNotification(),
    );
  }

  Future<void> getNotification() async {}
}
