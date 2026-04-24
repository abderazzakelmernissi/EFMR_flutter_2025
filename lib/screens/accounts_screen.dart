import 'package:efm_flutter/classes/accounts.dart';
import 'package:efm_flutter/screens/allaccountsscreen.dart';
import 'package:flutter/material.dart';
import '../classes/account.dart';

class AccountsScreen extends StatefulWidget {
  final String accountsAsJson;

  AccountsScreen({required this.accountsAsJson});

  @override
  _AccountsScreenState createState() => _AccountsScreenState();
}

class _AccountsScreenState extends State<AccountsScreen> {
  late List<Account> accountsList;
  int index = 0;

  @override
  void initState() {
    super.initState();
    accountsList = accounts(widget.accountsAsJson);
  }

  @override
  Widget build(BuildContext context) {
    final account = accountsList[index];
    final total = accountsList.length;

    return Scaffold(
      appBar: AppBar(title: Text('Account Info')),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text('${index + 1} / $total'),
          SizedBox(height: 10),
          Text(account.toString()),
          SizedBox(height: 10),
          Image.asset(
            account.isWeakPassword() ? 'assets/Weak.png' : 'assets/Strong.png',
            height: 40,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (index > 0)
                ElevatedButton(
                  onPressed: () => setState(() => index--),
                  child: Text('<'),
                ),
              SizedBox(width: 10),
              if (index < total - 1)
                ElevatedButton(
                  onPressed: () => setState(() => index++),
                  child: Text('>'),
                ),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              ElevatedButton(
                onPressed:
                    () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => AllAccountsScreen(accountsList),
                      ),
                    ),
                child: Text('All Accounts'),
              ),
              ElevatedButton(
                onPressed: () {
                  final weakCount =
                      accountsList.where((a) => a.isWeakPassword()).length;
                  showDialog(
                    context: context,
                    builder:
                        (_) => AlertDialog(
                          title: Text('Statistics'),
                          content: Text(
                            'You have:\n- ${accountsList.length} account(s),\n- $weakCount account(s) with weak password(s).',
                          ),
                        ),
                  );
                },
                child: Text('Statistics'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
