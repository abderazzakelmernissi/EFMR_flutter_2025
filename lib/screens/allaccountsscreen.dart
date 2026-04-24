import 'package:flutter/material.dart';
import '../classes/account.dart';

class AllAccountsScreen extends StatelessWidget {
  final List<Account> accountsList;

  AllAccountsScreen(this.accountsList);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('All Accounts')),
      body: ListView.builder(
        itemCount: accountsList.length,
        itemBuilder:
            (_, i) => ListTile(title: Text(accountsList[i].toString())),
      ),
    );
  }
}
