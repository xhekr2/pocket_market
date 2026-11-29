import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:pocket_market_module_a_refactor/models/detail_model.dart';
import 'package:pocket_market_module_a_refactor/models/product_model.dart';
import 'package:pocket_market_module_a_refactor/repositories/auth_repository.dart';
import 'package:pocket_market_module_a_refactor/repositories/product_repository.dart';
import 'package:pocket_market_module_a_refactor/store.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AppController extends ChangeNotifier {
  final AuthRepository authRepository;
  final ProductRepository productRepository;
  final SharedPreferences preferences;

  bool isLoading = false;
  bool validTkn = false;
  List<ProductModel> products = [];
  List<ProductModel> favorites = [];
  Timer? _timer;
  int unreadCount = 0;
  int page = 0;
  int size = 12;
  String categories = '';
  String sort = 'latest';
  String search = '';

  new({
    required this.authRepository,
    required this.productRepository,
    required this.preferences,
  });

  Future<DetailModel?> getDetailById(int modelId) async {
    return await productRepository.getDetail(modelId);
  }

  Future<void> getFavorites() async {
    favorites = await productRepository.getFavorite();
    notifyListeners();
  }

  Future<void> getNotification() async {
    notifyListeners();
  }

  Future<void> getProduct() async {
    page = 1;
    products = await productRepository.getProduct(
      page: page,
      category: categories,
      size: size,
      sort: sort,
      search: search,
    );
    notifyListeners();
  }

  Future<void> getProductMore() async {
    isLoading = true;
    notifyListeners();
    page++;
    products.addAll(
      await productRepository.getProduct(
        page: page,
        category: categories,
        size: size,
        sort: sort,
        search: search,
      ),
    );
    isLoading = false;
    notifyListeners();
  }

  Future<void> init() async {
    tkn = preferences.getString(tknKey);
    validTkn = await authRepository.validTkn();
    if (validTkn) polling();
  }

  Future<void> login(Map body) async {
    await authRepository.login(body, preferences);
    polling();
  }

  void polling() {
    if (_timer != null) return;
    _timer = Timer.periodic(
      const Duration(seconds: 30),
      (timer) async => await getNotification(),
    );
  }

  Future<void> refresh() async {
    page = 1;
    size = 12;
    categories = '';
    sort = 'latest';
    search = '';
    products = await productRepository.getProduct();
    notifyListeners();
  }

  Future<void> setCategory(String categories) async {
    this.categories = categories;
    await getProduct();
  }

  Future<void> setQuery(String query) async {
    search = query;
    await getProduct();
  }

  Future<void> setSort(String sort) async {
    this.sort = sort;
    await getProduct();
  }

  Future<void> signup(Map body) async => await authRepository.signup(body);

  Future<void> toggleFav(ProductModel model) async {
    final data = await productRepository.toggleFav(model);
    final index = products.indexWhere((e) => e.id == model.id);
    if (index == -1) return;
    products[index] = model.copyWith(isFavorite: data);
    notifyListeners();
  }

  Future<void> removeFav(ProductModel model) async {
    final data = await productRepository.toggleFav(model);
    if (data) return;
    favorites.removeWhere((element) => element.id == model.id);
    final index = products.indexWhere((e) => e.id == model.id);
    if (index != -1) {
      products[index] = products[index].copyWith(isFavorite: false);
    }
    notifyListeners();
  }
}
