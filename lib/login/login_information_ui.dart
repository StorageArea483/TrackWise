import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:trackwise_new/home_screens/home_screen.dart';
import 'package:trackwise_new/home_screens/styled_input_container.dart';
import 'package:trackwise_new/login/login_logic.dart';
import 'package:trackwise_new/page_transitions/page_transiton.dart';
import '../styled_buttons.dart/button_elevated.dart';

class LoginInformationUi extends StatefulWidget {
  const LoginInformationUi({super.key});

  @override
  State<LoginInformationUi> createState() => _LoginInformationUiState();
}

class _LoginInformationUiState extends State<LoginInformationUi> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  final TextEditingController nameController = TextEditingController();
  final TextEditingController amountController = TextEditingController();

  @override
  void dispose() {
    nameController.dispose();
    amountController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          StyledInputContainer(
            color: const Color.fromARGB(255, 243, 170, 196),
            width: 400,
            child: LoginLogic(
              information: 'Enter your name',
              controller: nameController,
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Name is required';
                } else if (RegExp(r'[0-9]').hasMatch(value.trim())) {
                  return 'Digits are not allowed';
                }
                return null;
              },
              type: TextInputType.name,
            ),
          ),
          StyledInputContainer(
            color: const Color.fromARGB(255, 243, 170, 196),
            width: 400,
            child: LoginLogic(
              information: 'Initial amount to manage',
              controller: amountController,
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Amount is required';
                } else if (!RegExp(r'^\d+$').hasMatch(value.trim())) {
                  return 'Special characters are not allowed';
                }
                return null;
              },
              type: TextInputType.number,
            ),
          ),
          ButtonElevated(
            message: 'Submit Data',
            icon: Icons.check_circle_outline,
            onPressed: () => validateInput(),
          ),
        ],
      ),
    );
  }

  void validateInput() {
    if (_formKey.currentState!.validate()) {
      FocusScope.of(context).unfocus();
      saveUserData();
    }
  }

  Future<void> saveUserData() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString('userName', nameController.text);
    await prefs.setString('userAmount', amountController.text);

    if (mounted) {
      pageTransition(context, HomeScreen());
    } else {
      return;
    }
  }
}
