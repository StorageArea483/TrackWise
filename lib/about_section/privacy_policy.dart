import 'package:flutter/material.dart';
import 'package:trackwise_new/about_section/about.dart';
import 'package:trackwise_new/page_transitions/page_transiton.dart';
import 'package:trackwise_new/splash_screens/text_rich.dart';

class PrivacyPolicy extends StatefulWidget {
  const PrivacyPolicy({super.key});

  @override
  State<PrivacyPolicy> createState() => _PrivacyPolicyState();
}

class _PrivacyPolicyState extends State<PrivacyPolicy> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: TextRich(firstWord: 'Track', lastWord: 'Wise'),
        centerTitle: true,
        leading: IconButton(
          onPressed: () {
            if (mounted) {
              pageTransition(context, const About());
            } else {
              return;
            }
          },
          icon: const Icon(Icons.arrow_back),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Privacy Policy",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                inherit: false,
                color: Colors.black,
              ),
            ),
            const SizedBox(height: 12),

            const Text(
              "TrackWise respects and values your privacy. This Privacy Policy explains "
              "how our expense tracker app works and how we handle your information. "
              "By using TrackWise, you agree to the terms described in this policy.",
              style: TextStyle(inherit: false, color: Colors.black),
            ),
            const SizedBox(height: 20),

            const Text(
              "1. No Personal Information Collected",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
                inherit: false,
                color: Colors.black,
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              "TrackWise does not collect, store, or share any personal information from "
              "its users. We do not require you to provide sensitive details such as your "
              "name, email, phone number, or financial account information. The data you "
              "enter in the app stays only on your device unless you choose to back it up "
              "manually using third-party services (e.g., Google Drive or iCloud).",
              style: TextStyle(inherit: false, color: Colors.black),
            ),
            const SizedBox(height: 20),

            const Text(
              "2. No Unauthorized Access",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
                inherit: false,
                color: Colors.black,
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              "Our app does not request unnecessary permissions such as access to your "
              "documents, files, photos, media, or other private data. TrackWise only "
              "uses the permissions necessary for the app to function properly. If you "
              "ever notice our app requesting irrelevant permissions, you may report it "
              "directly through the Google Play Store or Apple App Store.",
              style: TextStyle(inherit: false, color: Colors.black),
            ),
            const SizedBox(height: 20),

            const Text(
              "3. Data Security",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
                inherit: false,
                color: Colors.black,
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              "All information entered in the app is stored locally on your device. We do "
              "not have access to your expense records or any other details you input. "
              "You are responsible for keeping your device secure by using strong "
              "passwords, biometric locks, or other protective measures.",
              style: TextStyle(inherit: false, color: Colors.black),
            ),
            const SizedBox(height: 20),

            const Text(
              "4. Third-Party Services",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
                inherit: false,
                color: Colors.black,
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              "TrackWise does not share your information with any third-party services "
              "for advertising or tracking. If we ever integrate optional features that "
              "rely on third-party tools (for example, cloud backups), you will be "
              "informed and allowed to choose whether or not to use them.",
              style: TextStyle(inherit: false, color: Colors.black),
            ),
            const SizedBox(height: 20),

            const Text(
              "5. Children’s Privacy",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
                inherit: false,
                color: Colors.black,
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              "TrackWise is suitable for users of all ages and does not knowingly collect "
              "information from children. Since no personal data is collected, parents "
              "can feel assured that their child’s privacy is protected while using our app.",
              style: TextStyle(inherit: false, color: Colors.black),
            ),
            const SizedBox(height: 20),

            const Text(
              "6. Changes to This Privacy Policy",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
                inherit: false,
                color: Colors.black,
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              "We may update this Privacy Policy from time to time to reflect improvements "
              "in our app or legal requirements. Whenever significant changes are made, we "
              "will notify users by updating the Privacy Policy on this page with a new "
              "“Last Updated” date.",
              style: TextStyle(inherit: false, color: Colors.black),
            ),
            const SizedBox(height: 20),

            const Text(
              "7. Contact Us",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
                inherit: false,
                color: Colors.black,
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              "If you have any concerns, questions, or complaints about this Privacy Policy "
              "or how TrackWise handles your data, you can reach out to us via our support email. "
              "We take your privacy seriously and will address your concerns promptly.",
              style: TextStyle(inherit: false, color: Colors.black),
            ),
            const SizedBox(height: 20),

            const Text(
              "Last Updated: August 2025",
              style: TextStyle(
                fontStyle: FontStyle.italic,
                inherit: false,
                color: Colors.black,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
