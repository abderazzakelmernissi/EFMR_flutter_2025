import 'dart:convert';

import 'package:efm_flutter/classes/account.dart';

List<Account> accounts(String jsonStr) {
  final List<dynamic> data = json.decode(jsonStr);
  return data
      .map((item) => Account(login: item['login'], password: item['password']))
      .toList();
}
