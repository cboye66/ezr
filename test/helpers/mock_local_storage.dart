import 'package:easyriz/utils/local_storage/storage_utility.dart';
import 'package:mocktail/mocktail.dart';

class MockEasyRLocalStorage extends Mock implements EasyRLocalStorage {
  final Map<String, dynamic> _store = {};

  @override
  Future<void> writeData<T>(String key, T value) async {
    _store[key] = value;
  }

  @override
  T? readData<T>(String key) {
    final value = _store[key];
    if (value == null) return null;
    return value as T?;
  }

  @override
  Future<void> removeData(String key) async {
    _store.remove(key);
  }

  @override
  Future<void> clearAll() async {
    _store.clear();
  }
}
