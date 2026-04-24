class Account {
  String login;
  String password;

  Account({required this.login, required this.password});

  String get getLogin => login;
  set setLogin(String l) => login = l;

  String get getPassword => password;
  set setPassword(String p) => password = p;

  @override
  String toString() {
    return '$login | $password';
  }

  bool isWeakPassword() {
    return password.length <= 3;
  }
}
