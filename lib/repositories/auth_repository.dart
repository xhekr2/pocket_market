import 'dart:convert';

import 'package:pocket_market_module_a_refactor/screens/main_screen.dart';
import 'package:pocket_market_module_a_refactor/store.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthRepository {
  Future<void> login(Map request, SharedPreferences pref) async {
    try {
      final res = await po('/auth/login', request);
      final body = jsonDecode(res.body);
      if (res.statusCode != 200) {
        showToast(body['message']);
        return;
      }
      showToast(body['message']);
      tkn = body['accessToken'];
      await pref.setString(tknKey, tkn!);
      rePush(MainScreen());
    } catch (e) {
      print(e);
    }
  }

  Future<void> signup(Map request) async {
    try {
      final res = await po('/auth/signup', request);
      final body = jsonDecode(res.body);
      if (res.statusCode != 201) {
        showToast(body['message']);
        return;
      }
      showToast(body['message']);
      pop();
    } catch (e) {
      print(e);
    }
  }

  Future<bool> validTkn() async {
    try {
      final res = await g('/users/me');
      if (res.statusCode == 200) return true;
    } catch (e) {
      print(e);
    }
    return false;
  }
}
