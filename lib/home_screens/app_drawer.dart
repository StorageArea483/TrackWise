import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';
import 'package:trackwise_new/about_section/about.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:trackwise_new/page_transitions/page_transiton.dart';
import 'package:trackwise_new/login/login_screen.dart';
import 'package:hive/hive.dart';

class AppDrawer extends StatefulWidget {
  const AppDrawer({super.key});

  @override
  State<AppDrawer> createState() => AppDrawerState();
}

class AppDrawerState extends State<AppDrawer> {
  final String playStoreUrl =
      "https://play.google.com/store/apps/details?id=com.trackwise";
  final Box box = Hive.box('userExpenses');
  String? name = '';

  @override
  void initState() {
    super.initState();
    loadData();
  }

  Future<void> loadData() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    String userName = prefs.getString('userName') ?? '';
    if (mounted && userName != '' && userName.isNotEmpty) {
      setState(() {
        name = prefs.getString('userName') ?? '';
      });
    }
  }

  Future<void> clearData() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    await pref.remove('userName');
    await pref.remove('userAmount');
    await pref.remove('showChart');
    await box.clear();
    if (mounted) {
      pageTransition(context, LoginScreen());
    } else {
      return;
    }
  }

  Future<void> _launchUrl() async {
    final Uri uri = Uri.parse(playStoreUrl);

    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      // ignore: use_build_context_synchronously
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Could not open $playStoreUrl',
            style: TextStyle(color: Colors.pinkAccent, fontSize: 20.0),
            textAlign: TextAlign.center,
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.zero,
      children: [
        UserAccountsDrawerHeader(
          decoration: BoxDecoration(color: Colors.pinkAccent),
          accountName: Text(
            name ?? '',
            style: TextStyle(color: Colors.white, fontSize: 18),
          ),
          accountEmail: null,
          currentAccountPicture: CircleAvatar(
            backgroundColor: Colors.white,
            child: Text(
              (name != null && name!.isNotEmpty) ? name![0].toUpperCase() : '?',
              style: TextStyle(fontSize: 30, color: Colors.pinkAccent),
            ),
          ),
        ),

        // Share
        ListTile(
          leading: Icon(Icons.share, color: Colors.pinkAccent),
          title: Text(
            "Share",
            style: TextStyle(
              inherit: false,
              color: Colors.pinkAccent,
              fontSize: 20.0,
            ),
          ),
          onTap: () {
            showDialog(
              context: context,
              builder: (context) {
                return AlertDialog(
                  title: Text('Share with Friends'),
                  actions: [
                    Text(
                      'Please click Share button to share app on Twitter, Whatsapp, Facebook or other social media',
                      style: TextStyle(
                        color: Colors.black,
                        inherit: false,
                        fontSize: 15.0,
                      ),
                    ),
                    SizedBox(height: 30.0),
                    TextButton(
                      onPressed: () async {
                        await SharePlus.instance.share(
                          ShareParams(
                            text:
                                'Manage your expenses with Track Wise \ndownload it for free on Play Store and App Store',
                          ),
                        );
                      },
                      child: const Text('Share'),
                    ),
                    TextButton(
                      onPressed: () => Navigator.of(context).pop(),
                      child: const Text('Cancel'),
                    ),
                  ],
                );
              },
            );
          },
        ),

        // Settings
        ListTile(
          leading: Icon(Icons.stars, color: Colors.pinkAccent),
          title: Text(
            "Rate Us",
            style: TextStyle(
              inherit: false,
              color: Colors.pinkAccent,
              fontSize: 20.0,
            ),
          ),
          onTap: () {
            showDialog(
              context: context,
              builder: (context) {
                return AlertDialog(
                  title: Text('Enjoying TrackWise?'),
                  actions: [
                    Text(
                      'If you like our app, please give it a 5 stars rating in Google Play and App Store',
                      style: TextStyle(
                        color: Colors.black,
                        inherit: false,
                        fontSize: 15.0,
                      ),
                    ),
                    TextButton(
                      onPressed: () => _launchUrl(),
                      child: Text('Rate'),
                    ),
                    TextButton(
                      onPressed: () => Navigator.of(context).pop(),
                      child: const Text('Cancel'),
                    ),
                  ],
                );
              },
            );
          },
        ),

        // About
        ListTile(
          leading: Icon(Icons.info, color: Colors.pinkAccent),
          title: Text(
            "About",
            style: TextStyle(
              inherit: false,
              color: Colors.pinkAccent,
              fontSize: 20.0,
            ),
          ),
          onTap: () {
            if (mounted) {
              pageTransition(context, About());
            } else {
              return;
            }
          },
        ),

        // Logout
        ListTile(
          leading: Icon(Icons.logout, color: Colors.pinkAccent),
          title: Text(
            "Logout",
            style: TextStyle(
              inherit: false,
              color: Colors.pinkAccent,
              fontSize: 20.0,
            ),
          ),
          onTap: () => clearData(),
        ),
      ],
    );
  }
}
