import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const StudentProfile(),
    );
  }
}

class StudentProfile extends StatelessWidget {
  const StudentProfile({super.key});

  void _launchUrl(String url) async {
    final uri = Uri.parse(url);
    if (!await launchUrl(
      uri,
      mode: LaunchMode.externalApplication,
    )) {
      throw 'Could not launch $url';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue.shade50,
      appBar: AppBar(
        title: const Text('Student Profile'),
        centerTitle: true,
      ),
      body: Center(
        child: Card(
          elevation: 6,
          margin: const EdgeInsets.all(20),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // รูปโปรไฟล์
                const CircleAvatar(
                  radius: 60,
                  backgroundImage: AssetImage('assets/me.jpg'),
                ),

                const SizedBox(height: 16),

                // ข้อมูลนักศึกษา
                const Text(
                  'นายชูเกียรติ คำมณีจันทร์',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                const Text('รหัสนักศึกษา: 663450174-1'),
                const Text('หลักสูตร: วิทยาการคอมพิวเตอร์และสารสนเทศ'),
                const Text('มหาวิทยาลัย: มหาวิทยาลัยขอนแก่น วิทยาเขตหนองคาย'),

                const SizedBox(height: 20),

                // ปุ่ม Social Media
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ElevatedButton.icon(
                      icon: const Icon(Icons.code),
                      label: const Text('GitHub'),
                      onPressed: () {
                        _launchUrl('https://github.com/chukiatkrab');
                      },
                    ),
                    const SizedBox(width: 10),
                    ElevatedButton.icon(
                      icon: const Icon(Icons.facebook),
                      label: const Text('Facebook'),
                      onPressed: () {
                        _launchUrl('https://www.facebook.com/tranfaga.law.5?locale=th_TH');
                      },
                    ),
                    const SizedBox(width: 10),
                    ElevatedButton.icon(
                      icon: const Icon(Icons.camera_alt),
                      label: const Text('Instagram'),
                      onPressed: () {
                        _launchUrl('https://www.instagram.com/chuwu._p/');
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
