abstract class Storage {
  Future<int?> getUserId();
  Future<bool> saveUserId(int userId);
  Future<bool> deleteUserId();
}
