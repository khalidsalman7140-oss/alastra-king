import 'package:flutter/material.dart';
import 'package:alostoura_app/screens/admin_login_screen.dart';
import 'package:alostoura_app/screens/chat_screen.dart';

class HomeScreen extends StatelessWidget {
  static const routeName = '/home';

  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('الأسطورة للدعاية والإعلان'),
        actions: [
          IconButton(
            icon: const Icon(Icons.admin_panel_settings),
            onPressed: () {
              Navigator.of(context).pushNamed(AdminLoginScreen.routeName);
            },
          )
        ],
      ),
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: const AssetImage('assets/alastora.png'),
            fit: BoxFit.cover,
            colorFilter: ColorFilter.mode(Colors.black54, BlendMode.darken),
          ),
        ),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                height: 160,
                margin: const EdgeInsets.all(16),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.88),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 40,
                      backgroundImage: const AssetImage('assets/IMG-20241204-WA0031.jpg'),
                      backgroundColor: Colors.grey.shade200,
                      onBackgroundImageError: (_, __) {},
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: const [
                          Text('خالد سلمان', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                          SizedBox(height: 8),
                          Text('مصمم ومطور تطبيق الأسطورة', style: TextStyle(fontSize: 14)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                height: 40,
                color: Colors.deepPurple.shade700,
                child: const Center(
                  child: Text(
                    'جمعة مباركة - عروض خاصة كل أسبوع!',
                    style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            Container(
              margin: const EdgeInsets.all(16),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.06),
                    blurRadius: 12,
                    offset: const Offset(0, 8),
                  )
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('أهلاً بك في الأسطورة', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 10),
                  const Text('تصفح الخدمات، ارسل طلبك، وتواصل مع الوكيل الذكي مباشرةً.') ,
                  const SizedBox(height: 18),
                  ElevatedButton.icon(
                    icon: const Icon(Icons.chat_bubble_rounded),
                    label: const Text('الدردشة مع الوكيل الذكي'),
                    onPressed: () {
                      Navigator.of(context).pushNamed(ChatScreen.routeName);
                    },
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                children: List.generate(3, (index) {
                  final titles = ['خدمات تصميم', 'إعلانات متحركة', 'حجز أماكن التجار'];
                  final subtitles = ['عروض اليوم', 'إعلانات ومشاركات فورية', 'نشر إعلانك داخل التطبيق'];
                  return Card(
                    margin: const EdgeInsets.only(bottom: 12),
                    child: ListTile(
                      leading: CircleAvatar(backgroundColor: Colors.deepPurple.shade100, child: Text((index + 1).toString())),
                      title: Text(titles[index]),
                      subtitle: Text(subtitles[index]),
                      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                    ),
                  );
                }),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
