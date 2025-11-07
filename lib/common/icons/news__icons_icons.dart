import 'package:flutter/widgets.dart';

class NewsIcons {
  NewsIcons._();

  static const _kFontFam = 'News_Icons';
  static const String? _kFontPkg = null;

  static const IconData news = IconData(
    0xe801,
    fontFamily: _kFontFam,
    fontPackage: _kFontPkg,
  );
  static const IconData favourites = IconData(
    0xe803,
    fontFamily: _kFontFam,
    fontPackage: _kFontPkg,
  );
}
