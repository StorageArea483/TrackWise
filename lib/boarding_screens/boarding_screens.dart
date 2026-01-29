import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:trackwise_new/login/login_screen.dart';
import 'package:trackwise_new/page_transitions/page_transiton.dart';

class BoardingScreens extends StatefulWidget {
  const BoardingScreens({super.key});

  @override
  State<BoardingScreens> createState() => _BoardingScreensState();
}

class _BoardingScreensState extends State<BoardingScreens> {
  final List<AssetImage> imageList = [
    AssetImage('assets/boarding_icons/page-2.png'),
    AssetImage('assets/boarding_icons/page-3.png'),
    AssetImage('assets/boarding_icons/page-4.png'),
    AssetImage('assets/boarding_icons/page-1.png'),
  ];
  final PageController pageController = PageController();
  bool showPage = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView.builder(
        onPageChanged: (value) {
          setState(() {
            showPage = (value == imageList.length - 1);
          });
        },
        controller: pageController,
        itemCount: imageList.length,

        itemBuilder: (context, index) {
          return Container(
            margin: EdgeInsets.only(bottom: 130.0),
            decoration: BoxDecoration(
              image: DecorationImage(
                image: imageList[index],
                fit: BoxFit.cover,
              ),
            ),
          );
        },
      ),
      bottomSheet:
          (!showPage)
              ? Container(
                height: 130.0,
                padding: EdgeInsets.symmetric(horizontal: 20.0),
                child: Padding(
                  padding: EdgeInsets.only(bottom: 40.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      TextButton(
                        onPressed: () {
                          pageController.animateToPage(
                            imageList.length - 1,
                            duration: Duration(milliseconds: 600),
                            curve: Curves.easeIn,
                          );
                        },
                        child: Text('Skip'),
                      ),
                      SmoothPageIndicator(
                        controller: pageController,
                        count: imageList.length,
                        effect: WormEffect(
                          dotColor: Color(0xFFFFC1CC),
                          activeDotColor: Colors.pinkAccent,
                        ),
                        onDotClicked: (index) {
                          pageController.animateToPage(
                            index,
                            duration: Duration(milliseconds: 600),
                            curve: Curves.easeIn,
                          );
                        },
                      ),
                      TextButton(
                        onPressed: () {
                          pageController.animateToPage(
                            (pageController.page?.round() ?? 0) + 1,
                            duration: Duration(milliseconds: 600),
                            curve: Curves.easeIn,
                          );
                        },
                        child: Text('Next'),
                      ),
                    ],
                  ),
                ),
              )
              : Container(
                width: double.infinity,
                height: 130.0,
                color: Colors.pinkAccent,
                child: Padding(
                  padding: EdgeInsets.only(bottom: 40.0),
                  child: TextButton.icon(
                    icon: Icon(
                      Icons.start_rounded,
                      size: 25,
                      color: Color(0xFFFFC1CC),
                    ),
                    onPressed: () async {
                      final SharedPreferences prefs =
                          await SharedPreferences.getInstance();
                      await prefs.setBool('boardingPage', true);
                      if (mounted) {
                        // ignore: use_build_context_synchronously
                        pageTransition(context, LoginScreen());
                      } else {
                        return;
                      }
                    },
                    label: Text(
                      'Get Started',
                      style: TextStyle(
                        fontSize: 25,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFFFFC1CC),
                      ),
                    ),
                  ),
                ),
              ),
    );
  }
}
