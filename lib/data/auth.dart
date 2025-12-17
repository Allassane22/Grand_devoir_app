import 'package:gestion_librairie/data/users.dart';

bool cheickLoggin(String username, String password) {
  return users.any(
    (users) => users["username"] == username && users["password"] == password,
  );
}
