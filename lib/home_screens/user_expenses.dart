import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:trackwise_new/home_screens/fetch_user_data.dart';
import 'package:trackwise_new/home_screens/table_data.dart';
import '../styles/style.dart';

class UserExpenses extends StatefulWidget {
  final ScrollController scrollController;
  final GlobalKey<FetchUserDataState> globalKey;
  const UserExpenses({
    super.key,
    required this.scrollController,
    required this.globalKey,
  });

  @override
  State<UserExpenses> createState() => _UserExpensesState();
}

class _UserExpensesState extends State<UserExpenses> {
  final Box box = Hive.box('userExpenses');
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Header table
        TableData(),
        Expanded(
          child: ListView.builder(
            controller: widget.scrollController,
            itemCount: box.length,
            itemBuilder: (context, index) {
              final Map<dynamic, dynamic> expense = box.getAt(index);
              return Table(
                border: TableBorder.all(color: Colors.black26, width: 1),
                columnWidths: {
                  0: FlexColumnWidth(2),
                  1: FlexColumnWidth(2),
                  2: FlexColumnWidth(2),
                },
                children: [
                  TableRow(
                    children: [
                      Padding(
                        padding: EdgeInsets.symmetric(vertical: 20),
                        child: Text(
                          expense['title'] ?? '',
                          textAlign: TextAlign.center,
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.symmetric(vertical: 20.0),
                        child: Text(
                          expense['amount'] ?? '',
                          textAlign: TextAlign.center,
                        ),
                      ),
                      IconButton(
                        onPressed: () => deleteData(index, expense['amount']),
                        icon: Icon(
                          Icons.delete,
                          color: myTheme.iconTheme.color,
                        ),
                      ),
                    ],
                  ),
                ],
              );
            },
          ),
        ),
      ],
    );
  }

  void deleteData(int index, String? amount) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    int expenseAmount = int.tryParse(amount ?? '') ?? 0;
    int remainingAmount =
        int.tryParse(prefs.getString('remainingAmount') ?? '0') ?? 0;
    int spentAmount = int.tryParse(prefs.getString('spentAmount') ?? '0') ?? 0;
    int totalAmount = int.tryParse(prefs.getString('userAmount') ?? '0') ?? 0;
    // ignore: unused_local_variable
    bool flag = false;

    void deleteExpense() async {
      if (flag) {
        await box.deleteAt(index);
      }
      setState(() {});
    }

    remainingAmount += expenseAmount;
    spentAmount -= expenseAmount;

    if (spentAmount <= totalAmount &&
        spentAmount >= 0 &&
        remainingAmount <= totalAmount) {
      await prefs.setString('remainingAmount', remainingAmount.toString());
      await prefs.setString('spentAmount', spentAmount.toString());
      flag = true;
      deleteExpense();
      widget.globalKey.currentState?.loadUserData();
    }
  }
}
