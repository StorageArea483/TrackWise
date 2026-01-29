import 'package:flutter/material.dart';
import 'package:trackwise_new/home_screens/add_expenses_ui.dart';
import 'package:trackwise_new/home_screens/app_drawer.dart';
import '../home_screens/fetch_user_data.dart';
import '../splash_screens/text_rich.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:trackwise_new/page_transitions/page_transiton.dart';
import 'package:trackwise_new/login/login_screen.dart';
import 'package:hive/hive.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final GlobalKey<FetchUserDataState> fetchuserData =
      GlobalKey<FetchUserDataState>();
  final GlobalKey<ScaffoldState> scaffoldState = GlobalKey<ScaffoldState>();
  final Box box = Hive.box('userExpenses');
  late SharedPreferences prefs;

  @override
  void initState() {
    super.initState();
    _initPrefsAndShowTip();
  }

  Future<void> _initPrefsAndShowTip() async {
    prefs = await SharedPreferences.getInstance();
    final bool check = prefs.getBool('guideTip') ?? false;

    if (!check && mounted) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        showDialog(
          context: context,
          builder: (context) {
            return AlertDialog(
              title: Text('Tip'),
              content: Text(
                'Your data will remain saved even when you close the application',
                style: TextStyle(
                  color: Colors.black,
                  inherit: false,
                  fontSize: 15.0,
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () async {
                    await prefs.setBool('guideTip', true);
                    if (mounted) {
                      // ignore: use_build_context_synchronously
                      Navigator.of(context).pop();
                    }
                  },
                  child: Text('Got it'),
                ),
              ],
            );
          },
        );
      });
    }
  }

  Future<void> clearData() async {
    await prefs.remove('userName');
    await prefs.remove('userAmount');
    await prefs.remove('remainingAmount');
    await prefs.remove('spentAmount');

    await box.clear();
    if (mounted) {
      pageTransition(context, LoginScreen());
    } else {
      return;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: scaffoldState,
      appBar: AppBar(
        title: TextRich(firstWord: 'Track', lastWord: 'Wise'),
        centerTitle: true,
        actions: [
          IconButton(onPressed: () => clearData(), icon: Icon(Icons.logout)),
        ],
        leading: IconButton(
          onPressed: () => scaffoldState.currentState?.openDrawer(),
          icon: Icon(Icons.menu),
        ),
      ),
      drawer: Drawer(
        backgroundColor: Color(0xFFFFC1CC),
        child: const AppDrawer(),
      ),
      backgroundColor: const Color(0xFFFFC1CC),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              FetchUserData(key: fetchuserData),
              SizedBox(height: 20.0),
              AddExpensesUi(globalKey: fetchuserData),
            ],
          ),
        ),
      ),
    );
  }
}
