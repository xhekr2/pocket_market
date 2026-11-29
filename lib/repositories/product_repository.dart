import 'dart:convert';

import 'package:pocket_market_module_a_refactor/models/detail_model.dart';
import 'package:pocket_market_module_a_refactor/models/product_model.dart';
import 'package:pocket_market_module_a_refactor/store.dart';

class ProductRepository {
  Future<List<ProductModel>> getProduct({
    int page = 1,
    int size = 12,
    String sort = "latest",
    String category = '',
    String search = '',
  }) async {
    try {
      final res = await g('/products', {
        "page": page,
        "sort": sort,
        "size": size,
        "category": category,
        "search": search,
      });
      final body = jsonDecode(res.body);
      if (res.statusCode != 200) {
        showToast(body['message']);
        return .empty();
      }
      return (body['items'] as List)
          .map((e) => ProductModel.fromJson(e))
          .toList();
    } catch (e) {
      print(e);
    }
    return .empty();
  }

  Future<bool> toggleFav(ProductModel model) async {
    final prev = model.isFavorite;
    try {
      final res = prev
          ? await d('/favorites/${model.id}')
          : await po('/favorites/${model.id}', {});
      final body = jsonDecode(res.body);
      if (res.statusCode != 200) {
        showToast(body['message']);
        return prev;
      }
      print('return try2 -. ${body['isFavorite']}');
      return body['isFavorite'];
    } catch (e) {
      print(e);
    }
    return prev;
  }

  Future<DetailModel?> getDetail(int id) async {
    try {
      final res = await g('/products/$id');
      final body = jsonDecode(res.body);
      if (res.statusCode != 200) {
        showToast(body['message']);
        return null;
      }
      return DetailModel.fromJson(body);
    } catch (e) {
      print(e);
    }
    return null;
  }

  Future<List<ProductModel>> getFavorite() async {
    try {
      final res = await g('/favorites');
      final body = jsonDecode(res.body);
      if (res.statusCode != 200) {
        showToast(body['message']);
        return .empty();
      }
      return (body['items'] as List)
          .map((e) => ProductModel.fromJson(e))
          .toList();
    } catch (e) {
      print(e);
    }
    return .empty();
  }
}
