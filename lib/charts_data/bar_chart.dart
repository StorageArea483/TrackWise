import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:trackwise_new/home_screens/home_screen.dart';
import 'package:trackwise_new/splash_screens/text_rich.dart';
import '../page_transitions/page_transiton.dart';

// ignore: must_be_immutable
class MyChart extends StatefulWidget {
  const MyChart({super.key});

  @override
  State<MyChart> createState() => MyChartState();
}

class MyChartState extends State<MyChart> {
  Box box = Hive.box('userExpenses');
  List<Map<dynamic, dynamic>> userData = [];
  @override
  void initState() {
    super.initState();
    for (int i = 0; i < box.length; ++i) {
      userData.add(box.getAt(i));
    }
    dialogBox();
  }

  void dialogBox() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final bool check = prefs.getBool('showChart') ?? false;
    if (!check) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        showDialog(
          context: context,
          builder:
              (context) => AlertDialog(
                title: Text("Tip"),
                content: Text(
                  "Please click the bars to see expenses names and amount.",
                  style: TextStyle(
                    color: Colors.black,
                    inherit: false,
                    fontSize: 15.0,
                  ),
                ),
                actions: [
                  TextButton(
                    child: Text("Got it"),
                    onPressed: () async {
                      await prefs.setBool('showChart', true);
                      // ignore: use_build_context_synchronously
                      Navigator.pop(context);
                    },
                  ),
                ],
              ),
        );
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFFFC1CC),
      appBar: AppBar(
        title: TextRich(firstWord: 'Track', lastWord: 'Wise'),
        centerTitle: true,
        leading: IconButton(
          onPressed: () => pageTransition(context, HomeScreen()),
          icon: Icon(Icons.arrow_back),
        ),
      ),
      body: Center(
        child: SizedBox(
          height: 200.0,
          width: double.infinity,
          child: BarChart(
            BarChartData(
              gridData: FlGridData(show: true),
              borderData: FlBorderData(show: true),
              titlesData: FlTitlesData(
                bottomTitles: AxisTitles(
                  axisNameSize: 26,
                  axisNameWidget: Text('Expenses'),
                  sideTitles: SideTitles(showTitles: false),
                ),
                leftTitles: AxisTitles(
                  sideTitles: SideTitles(showTitles: false),
                ),
                rightTitles: AxisTitles(
                  sideTitles: SideTitles(showTitles: false),
                ),
                topTitles: AxisTitles(
                  sideTitles: SideTitles(showTitles: false),
                ),
              ),
              barGroups:
                  userData.asMap().entries.map((item) {
                    int index = item.key;
                    double amount =
                        double.tryParse(userData[index]['amount'].toString()) ??
                        0.0;
                    return BarChartGroupData(
                      x: index,
                      barRods: [
                        BarChartRodData(
                          toY: amount,
                          color: Colors.pinkAccent,
                          borderRadius: BorderRadius.circular(20.0),
                          width: 29.0,
                        ),
                      ],
                    );
                  }).toList(),
              barTouchData: BarTouchData(
                touchTooltipData: BarTouchTooltipData(
                  fitInsideHorizontally: true,
                  fitInsideVertically: true,
                  tooltipRoundedRadius: 20.0,
                  getTooltipColor: (group) => Colors.pink[200]!,
                  maxContentWidth: 180.0,
                  getTooltipItem: (group, groupIndex, rod, rodIndex) {
                    String expenseTitle = userData[group.x]['title'];
                    int amount = (rod.toY).toInt();
                    return BarTooltipItem(
                      '$expenseTitle \n$amount',
                      TextStyle(
                        fontSize: 23.0,
                        fontWeight: FontWeight.bold,
                        color: Colors.pink,
                      ),
                    );
                  },
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
