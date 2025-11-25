import 'dart:io';
import 'package:path_provider/path_provider.dart';

class FileHelper {
  static Future<File> _getFile() async {
    final dir = await getApplicationSupportDirectory();
    return File("${dir.path}/user.txt");
  }

  static Future<void> saveUsername(String name) async {
    final file = await _getFile();
    await file.writeAsString(name);
  }

  static Future<String?> readUsername() async {
    try {
      final file = await _getFile();
      return await file.readAsString();
    } catch (e) {
      return null;
    }
  }

  static Future<void> deleteUser() async {
    final file = await _getFile();
    if (await file.exists()) {
      await file.delete();
    }
  }
}
