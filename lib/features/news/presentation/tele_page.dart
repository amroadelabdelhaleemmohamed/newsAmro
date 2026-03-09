import 'package:dr_amr_adel_news/core/router/app_router.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:url_launcher/url_launcher.dart';

class TelePage extends StatefulWidget {
  const TelePage({super.key});

  @override
  State<TelePage> createState() => _TelePageState();
}

class _TelePageState extends State<TelePage> {
  @override
  /*
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) {
        Navigator.pushReplacementNamed(context, AppRouter.homeRoute);
      }
    });
  }*/
  final Uri phone = Uri.parse("tel:+201223454907");
  final Uri phone2 = Uri.parse("tel:+201016094121");
  final Uri whatsapp = Uri.parse("https://wa.me/201223454907");

  final Uri whatsapp2 = Uri.parse("https://wa.me/201016094121");
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF0A84FF),
      body: Center(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              minRadius: 30.0,
              maxRadius: 70.0,
              backgroundImage: AssetImage('assets/maain.png'),
            ),
            SizedBox(height: 20),
            Text(
              "برمجة صيانة بيع كمبيوتر",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            SizedBox(height: 20),
            Text(
              "اسيوط منفلوط شارع اول شارع العشرين",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            SizedBox(height: 20),
            Text(
              "Mob 01223454907 - 011475571601",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: Colors.white,
                  ),
                  child: IconButton(
                    onPressed: () async {
                      await launchUrl(phone);
                    },
                    icon: Icon(Icons.phone, color: Colors.black),
                  ),
                ),
                SizedBox(width: 20),
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: Colors.white,
                  ),
                  child: IconButton(
                    onPressed: () async {
                      await launchUrl(phone2);
                    },
                    icon: Icon(Icons.phone, color: Colors.black),
                  ),
                ),
              ],
            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: Colors.white,
                  ),
                  child: IconButton(
                    onPressed: () async {
                      await launchUrl(whatsapp);
                    },
                    icon: Icon(FontAwesomeIcons.whatsapp, color: Colors.black),
                  ),
                ),
                SizedBox(width: 20),
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: Colors.white,
                  ),
                  child: IconButton(
                    onPressed: () async {
                      await launchUrl(whatsapp2);
                    },
                    icon: Icon(FontAwesomeIcons.whatsapp, color: Colors.black),
                  ),
                ),
              ],
            ),
            SizedBox(height: 20),
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                color: Colors.white,
              ),
              child: IconButton(
                onPressed: () {
                  Navigator.pushReplacementNamed(context, AppRouter.homeRoute);
                },
                icon: Icon(Icons.home, color: Colors.black),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
