import 'package:shared_preferences/shared_preferences.dart';
import 'package:teccod/utils/storage/storage.dart';

class StorageImpl implements Storage {
  Future<SharedPreferences> _getPrefs() async {
    return await SharedPreferences.getInstance();
  }

  // MARK: - UserId

  @override
  Future<int?> getUserId() async {
    final prefs = await _getPrefs();
    return prefs.getInt('userId');
  }

  @override
  Future<bool> saveUserId(int userId) async {
    final prefs = await _getPrefs();
    return prefs.setInt('userId', userId);
  }

  @override
  Future<bool> deleteUserId() async {
    final prefs = await _getPrefs();
    return prefs.remove('userId');
  }
}
