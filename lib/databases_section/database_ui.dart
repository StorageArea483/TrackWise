import 'package:flutter/material.dart';
import 'package:trackwise_new/home_screens/home_screen.dart';
import 'package:trackwise_new/home_screens/styled_input_container.dart';
import 'package:trackwise_new/page_transitions/page_transiton.dart';
import 'package:trackwise_new/splash_screens/text_rich.dart';
import '../databases_section/database_backend.dart';
import 'package:sqflite/sqflite.dart';
import '../styles/style.dart';

class DatabaseUi extends StatefulWidget {
  const DatabaseUi({super.key});

  @override
  State<DatabaseUi> createState() => _DatabaseUiState();
}

class _DatabaseUiState extends State<DatabaseUi> {
  final DatabaseBackend helper = DatabaseBackend();
  DateTime now = DateTime.now();
  Database? db;
  int count = 0;
  bool isOpen = false;
  List<Map<String, Object?>>? list;

  @override
  void initState() {
    super.initState();
    initDB();
  }

  Future<void> initDB() async {
    db = await helper.openConnection();
    count = await helper.itemsNumber(db!);
    list = await helper.showData(db, count);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFC1CC),
      appBar: AppBar(
        title: TextRich(firstWord: 'Track', lastWord: 'Wise'),
        centerTitle: true,
        leading: IconButton(
          onPressed: () {
            pageTransition(context, HomeScreen());
          },
          icon: Icon(Icons.arrow_back),
        ),
      ),
      body: SingleChildScrollView(
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxHeight: MediaQuery.of(context).size.height,
          ),
          child: ListView.builder(
            itemCount: count,
            itemBuilder: (context, index) {
              return StyledInputContainer(
                color: Color.fromARGB(255, 243, 170, 196),
                width: 300,
                child: TextButton(
                  onPressed: () {
                    setState(() {
                      isOpen = true;
                    });
                  },
                  child:
                      !isOpen
                          ? Text(
                            '${now.year}-${now.month}-${now.day}',
                            style: myTheme.textTheme.bodySmall,
                          )
                          : Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Total Amount: ${list![index]['total_amount']}',
                              ),
                              SizedBox(height: 20.0),
                              Text(
                                'Total Amount: ${list![index]['remaining_amount']}',
                              ),
                              SizedBox(height: 20.0),
                              Text(
                                'Total Amount: ${list![index]['spent_amount']}',
                              ),
                              SizedBox(height: 20.0),
                              Text(
                                'Total Amount: ${list![index]['expense_amount']}',
                              ),
                              SizedBox(height: 20.0),
                              Text(
                                'Total Amount: ${list![index]['expense_title']}',
                              ),
                            ],
                          ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
