import 'package:flutter/material.dart';
import 'package:alostoura_app/screens/home_screen.dart';

class OnboardingVideoScreen extends StatelessWidget {
  static const routeName = '/onboarding';

  const OnboardingVideoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('مرحباً بك في الأسطورة')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              height: 220,
              decoration: BoxDecoration(
                color: Colors.deepPurple.shade50,
                borderRadius: BorderRadius.circular(18),
              ),
              child: const Center(
                child: Text(
                  'هنا سيظهر فيديو شرح التطبيق للمستخدم الجديد',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 18, color: Colors.black87),
                ),
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'كيفية استخدام التطبيق:
- حفظ البريد مرة واحدة.
- التفاعل مع الوكيل الذكي.
- حجز الأماكن وإدارة الإعلانات.
- تفعيل الإشعارات الأسبوعية.',
              style: TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).pushReplacementNamed(HomeScreen.routeName);
              },
              child: const Text('ابدأ الآن'),
            ),
          ],
        ),
      ),
    );
  }
}
