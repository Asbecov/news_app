import 'package:flutter/material.dart';
import 'package:news_app/app/news_app.dart';
import 'package:news_app/common/di/injection_container.dart' as di;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize dependencies
  await di.initializeDependencies();

  runApp(const NewsApp());
}
