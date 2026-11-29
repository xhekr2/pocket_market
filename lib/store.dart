import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:http/http.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

const tknKey = 'tkn_key';

const primary = Color(0xFFFF6B35);
const bgColor = Color(0xFFFEFEFE);
const onPrimary = Color(0xFFFFF1EA);
const secondary = Color(0xFFF7F7F8);
const onSecondary = Color(0xFF9CA3AF);
const title = Color(0xFF374151);
const error1 = Color(0xFFEF4444);
const error2 = Color(0xFFFCF0F0);

final baseUrl = 'http://10.0.2.2:8000';
final mc = MethodChannel('channel');

final naviKey = GlobalKey<NavigatorState>();

String? tkn;

String format(int n) => NumberFormat('#,###').format(n);

get header => {
  "Content-Type": "application/json",
  if (tkn != null) "Authorization": "Bearer $tkn",
};

Future<Response> d(String url) async {
  final res = await delete(.parse('$baseUrl$url'), headers: header);
  return res;
}

Future<Response> g(String url, [Map? p]) async {
  final uri = Uri.parse('$baseUrl$url').replace(
    queryParameters: p?.map((key, value) => MapEntry(key, value.toString())),
  );

  final res = await get(uri, headers: header);
  return res;
}

Future<Response> po(String url, body) async {
  final res = await post(
    .parse('$baseUrl$url'),
    headers: header,
    body: jsonEncode(body),
  );

  return res;
}

void pop() => naviKey.currentState?.pop();

void push(Widget p) =>
    naviKey.currentState?.push(MaterialPageRoute(builder: (context) => p));

void rePush(Widget p) => naviKey.currentState?.pushAndRemoveUntil(
  MaterialPageRoute(builder: (context) => p),
  (route) => false,
);

void showToast(String message) => mc.invokeMethod('toast', message);
