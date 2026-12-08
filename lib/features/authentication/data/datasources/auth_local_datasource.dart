abstract interface class AuthLocalDataSource {
  Future<void> saveMpin(String mpin);
  Future<String?> getMpin();
}

class AuthLocalDataSourceImpl implements AuthLocalDataSource {
  String? _cachedMpin;

  @override
  Future<void> saveMpin(String mpin) async {
    _cachedMpin = mpin;
  }

  @override
  Future<String?> getMpin() async => _cachedMpin;
}

