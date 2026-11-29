import '../helpers/user_info.dart';

/// Login dummy sesuai modul: username "admin", password "admin".
class LoginService {
  Future<bool> login(String username, String password) async {
    if (username != 'admin' || password != 'admin') {
      return false;
    }

    final UserInfo userInfo = UserInfo();
    await userInfo.setToken('admin');
    await userInfo.setUserID('1');
    await userInfo.setUsername('admin');
    return true;
  }
}
