import 'package:material_ui/material_ui.dart';

Widget icon(String asset, {double? w, double? h, Color? c}) =>
    Image.asset('assets/icons/$asset.png', width: w, height: h ?? 24, color: c);

Widget image(String asset, {double? w, double? h, Color? c, BoxFit? f}) =>
    Image.asset(
      'assets/images/$asset.png',
      width: w,
      height: h ?? 24,
      color: c,
      fit: f,
    );

Widget imageNet(String url, {double? w, double? h, Color? c, BoxFit? f}) =>
    Image.network(url, width: w, height: h ?? 24, color: c, fit: f);
