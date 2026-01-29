// .......................................................................IMPORTANT FILE.........................................................................................
import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:trackwise_new/databases_section/database_backend.dart';
import 'package:trackwise_new/home_screens/fetch_user_data.dart';
import 'package:trackwise_new/home_screens/styled_input_container.dart';
import 'package:trackwise_new/login/login_logic.dart';
import 'package:trackwise_new/home_screens/user_expenses.dart';
import '../styles/style.dart';
import '../styled_buttons.dart/button_elevated.dart';
import '../page_transitions/page_transiton.dart';
import '../databases_section/database_ui.dart';
import 'package:sqflite/sqflite.dart';

class AddExpensesUi extends StatefulWidget {
  final GlobalKey<FetchUserDataState> globalKey;
  const AddExpensesUi({super.key, required this.globalKey});

  @override
  State<AddExpensesUi> createState() => _AddExpensesUiState();
}

class _AddExpensesUiState extends State<AddExpensesUi> {
  final ScrollController _scrollController = ScrollController();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final DatabaseBackend helper = DatabaseBackend();
  final Box box = Hive.box('userExpenses');
  SharedPreferences? prefs;

  // sqflite variables.
  Database? db;
  int remainingAmount = 0;
  int spentAmount = 0;
  int totalAmount = 0;
  final TextEditingController expenseTitle = TextEditingController();
  final TextEditingController amount = TextEditingController();

  @override
  void dispose() {
    expenseTitle.dispose();
    amount.dispose();
    _scrollController.dispose();
    if (db != null && db!.isOpen) db!.close();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    initPrefs();
  }

  Future<void> initPrefs() async {
    prefs = await SharedPreferences.getInstance();
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: formKey,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          StyledInputContainer(
            color: Color.fromARGB(255, 243, 170, 196),
            width: 300,
            child: LoginLogic(
              information: 'Expense Title',
              controller: expenseTitle,
              type: TextInputType.name,
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Expense title is required';
                } else if (RegExp(r'[0-9]').hasMatch(value.trim())) {
                  return 'Digits are not allowed';
                }
                return null;
              },
            ),
          ),
          SizedBox(height: 10.0),
          StyledInputContainer(
            color: const Color.fromARGB(255, 243, 170, 196),
            width: 300,
            child: LoginLogic(
              information: 'Amount',
              controller: amount,
              type: TextInputType.number,
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Amount is required';
                } else if (!RegExp(r'^\d+$').hasMatch(value.trim())) {
                  return 'Special characters are not allowed';
                }
                return null;
              },
            ),
          ),
          SizedBox(height: 10.0),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color.fromARGB(255, 243, 170, 196),
              minimumSize: Size(100, 50),
              elevation: 10.0,
            ),
            onPressed: () {
              if (formKey.currentState!.validate()) {
                addData(context);
              }
            },
            child: Icon(
              Icons.add,
              color: myTheme.iconTheme.color,
              size: myTheme.iconTheme.size,
            ),
          ),
          SizedBox(height: 30.0),
          if (box.isNotEmpty)
            SizedBox(
              height: MediaQuery.of(context).size.height * 0.2,
              child: Scrollbar(
                notificationPredicate: (notification) {
                  return true;
                },
                controller: _scrollController,
                thumbVisibility: true,
                child: UserExpenses(
                  scrollController: _scrollController,
                  globalKey: widget.globalKey,
                ),
              ),
            ),
          SizedBox(height: 10.0),
          if (box.isNotEmpty)
            Container(
              margin: EdgeInsets.only(top: 20.0),
              child: ButtonElevated(
                message: 'Save Data',
                icon: Icons.save_alt,
                onPressed: () async {
                  db ??= await helper.openConnection();
                  if (db!.isOpen) {
                    // Recalculate from prefs before saving
                    totalAmount =
                        int.tryParse(prefs?.getString('userAmount') ?? '0') ??
                        0;
                    remainingAmount =
                        int.tryParse(
                          prefs?.getString('remainingAmount') ?? '0',
                        ) ??
                        0;
                    spentAmount =
                        int.tryParse(prefs?.getString('spentAmount') ?? '0') ??
                        0;

                    await helper.insertData(
                      db!,
                      totalAmount,
                      remainingAmount,
                      spentAmount,
                      int.tryParse(amount.text) ?? 0,
                      expenseTitle.text,
                    );
                  }
                  showSavedData();
                },
              ),
            ),
        ],
      ),
    );
  }

  void showSavedData() async {
    if (mounted) {
      // ignore: use_build_context_synchronously
      pageTransition(context, DatabaseUi());
    } else {
      return;
    }
  }

  void addData(BuildContext context) async {
    remainingAmount =
        int.tryParse(
          prefs!.getString('remainingAmount') ??
              prefs!.getString('userAmount') ??
              '0',
        ) ??
        0;
    if (prefs == null) return;
    spentAmount = int.tryParse(prefs!.getString('spentAmount') ?? '0') ?? 0;
    int expenseValue = int.tryParse(amount.text) ?? 0;
    totalAmount = int.tryParse(prefs!.getString('userAmount') ?? '') ?? 0;

    remainingAmount -= expenseValue;
    spentAmount += expenseValue;

    if (remainingAmount >= 0 &&
        expenseValue <= totalAmount &&
        expenseValue != 0 &&
        spentAmount <= totalAmount) {
      if (expenseTitle.text.isNotEmpty && amount.text.isNotEmpty) {
        await box.add({'title': expenseTitle.text, 'amount': amount.text});
        setState(() {});
      }

      await prefs!.setString('remainingAmount', remainingAmount.toString());
      await prefs!.setString('spentAmount', spentAmount.toString());

      widget.globalKey.currentState?.loadUserData();
    } else {
      // ignore: use_build_context_synchronously
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: Color.fromARGB(255, 240, 167, 167),
          padding: EdgeInsets.all(30.0),
          content: Text(
            'Insufficient balance.',
            style: TextStyle(color: Colors.pinkAccent, fontSize: 20.0),
            textAlign: TextAlign.center,
          ),
        ),
      );
    }
  }
}
