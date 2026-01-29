import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:intl/intl.dart';
import 'package:trackwise_new/styles/style.dart';

class FetchUserData extends StatefulWidget {
  const FetchUserData({super.key});

  @override
  State<FetchUserData> createState() => FetchUserDataState();
}

class FetchUserDataState extends State<FetchUserData> {
  int amount = 0;
  String nameValue = '';
  String amountValue = '';
  int remainingAmount = 0;
  int amountSpent = 0;
  bool toggle = true;
  bool buttonToggle = true;
  final controller = TextEditingController();

  @override
  void initState() {
    super.initState();
    loadUserData();
  }

  String formatCurrency(int value) {
    final formatter = NumberFormat('#,###');
    return formatter.format(value);
  }

  Future<void> loadUserData() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    String userName = prefs.getString('userName') ?? '';
    String userAmount = prefs.getString('userAmount') ?? '';
    if (userName != '' &&
        userName.isNotEmpty &&
        userAmount != '' &&
        userAmount.isNotEmpty) {
      setState(() {
        nameValue = userName;
        amountValue = userAmount;
        remainingAmount =
            int.tryParse(
              prefs.getString('remainingAmount') ??
                  prefs.getString('userAmount') ??
                  '',
            ) ??
            0;
        amountSpent = int.tryParse(prefs.getString('spentAmount') ?? '') ?? 0;
      });
    }
  }

  void setTotalAmount(int value, String addedValue) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.setString('userAmount', value.toString());
    remainingAmount += int.tryParse(addedValue) ?? 0;
    prefs.setString('remainingAmount', remainingAmount.toString());
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('👋 Welcome, $nameValue!'),
        Row(
          children: [
            toggle
                ? Text(
                  '💰 Total Amount: Rs. ${formatCurrency(int.tryParse(amountValue) ?? 0)}',
                )
                : SizedBox(
                  width: 165,
                  height: 30,
                  child: TextField(
                    cursorHeight: 13,
                    controller: controller,
                    autofocus: true,
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      hintText: '➕ Add more expense',
                      hintStyle: TextStyle(
                        fontSize: myTheme.textTheme.bodyMedium!.fontSize,
                        color: myTheme.textTheme.bodyMedium!.color,
                      ),
                    ),
                    style: TextStyle(
                      fontSize: myTheme.textTheme.bodyMedium!.fontSize,
                      color: myTheme.textTheme.bodyMedium!.color,
                    ),
                  ),
                ),
            buttonToggle
                ? IconButton(
                  icon: Icon(Icons.edit),
                  onPressed: () {
                    setState(() {
                      toggle = false;
                      buttonToggle = false;
                    });
                  },
                )
                : IconButton(
                  icon: Icon(Icons.check),
                  onPressed: () {
                    setState(() {
                      if (RegExp(r'^\d+$').hasMatch(controller.text.trim())) {
                        amount = int.tryParse(amountValue) ?? 0;
                        amount += int.tryParse(controller.text) ?? 0;
                        amountValue = amount.toString();
                        setTotalAmount(amount, controller.text);
                        buttonToggle = true;
                        toggle = true;
                      } else if (controller.text.isEmpty ||
                          controller.text.trim().isEmpty) {
                        buttonToggle = true;
                        toggle = true;
                      }
                    });
                  },
                ),
          ],
        ),
        Text('📃 Remaining: Rs. ${formatCurrency(remainingAmount)}'),
        SizedBox(height: 10),
        Text('💳 Spent: Rs. ${formatCurrency(amountSpent)}'),
      ],
    );
  }
}
