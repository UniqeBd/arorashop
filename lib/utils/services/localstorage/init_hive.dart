import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:path_provider/path_provider.dart';
import 'addCart_model.dart';
import 'keys.dart';

var storedLocalCartItem;
Future initHive() async {
  await Hive.initFlutter();

  // Web compatibility: Only use directory operations on non-web platforms
  if (!kIsWeb) {
    // Get the application documents directory
    final dir = await getApplicationDocumentsDirectory();
    // Check if the directory exists, if not, create it
    if (!await Directory(dir.path).exists()) {
      await Directory(dir.path).create(recursive: true);
    }
    Hive.init(dir.path);
  }

  Hive.registerAdapter(AddCartModelAdapter());
  storedLocalCartItem = await Hive.openBox<AddCartModel>(Keys.myCartData);
  await Hive.openBox(Keys.hiveinit);
}
