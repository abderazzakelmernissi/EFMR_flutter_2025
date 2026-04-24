import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'screens/accounts_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  String accountsAsJsonString = await rootBundle.loadString(
    "assets/accounts.json",
  );
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      home: AccountsScreen(accountsAsJson: accountsAsJsonString),
    ),
  );
}
