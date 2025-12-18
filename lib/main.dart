import 'package:flutter/material.dart';
import 'dart:html' as html;

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Student Profile',
      theme: ThemeData(
        primarySwatch: Colors.indigo,
        useMaterial3: true,
      ),
      home: const ProfilePage(),
    );
  }
}

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          // ===== Sidebar =====
          Container(
            width: 260,
            color: Colors.indigo.shade700,
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text(
                  'SKILLS',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 20),
                SkillBar(title: 'Video Editing', value: 0.8),
                SkillBar(title: 'Graphic Design', value: 0.8),
                SkillBar(title: 'Coding', value: 0.5),
              ],
            ),
          ),

          // ===== Main Content =====
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(32),
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 80,
                    backgroundImage: NetworkImage(
                      'https://scontent.futh1-1.fna.fbcdn.net/v/t39.30808-6/590269607_2056637655072611_1974880254267951977_n.jpg?_nc_cat=104&ccb=1-7&_nc_sid=6ee11a&_nc_ohc=AvcBzkFotcIQ7kNvwEoFL5e&_nc_oc=Adm7Wt4bZ8SRwGWGpWw5Mp34FeOLFLmhGJQ1j07fJTOxG2YEi1Te47AfPr2dL_zqQWw&_nc_zt=23&_nc_ht=scontent.futh1-1.fna&_nc_gid=1DZwDgtfT4vId177K1stWg&oh=00_AfkQ3kGUJ07SxFJm3R5z_5xgdQa-UFhfTMrww85f-F4hVw&oe=6949E5F0',
                    ),
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    'นายธนบดี ภาคภูมิ',
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),
                  const InfoText(
                    label: 'รหัสนักศึกษา',
                    value: '663450175-9',
                  ),
                  const InfoText(
                    label: 'หลักสูตร',
                    value: 'วิทยาการคอมพิวเตอร์และสารสนเทศ',
                  ),
                  const InfoText(
                    label: 'มหาวิทยาลัย',
                    value: 'มหาวิทยาลัยขอนแก่น วิทยาเขตหนองคาย',
                  ),

                  const SizedBox(height: 30),

                  // ===== Social Section (GitHub + Facebook + Instagram) =====
                  Expanded(
                    child: Card(
                      elevation: 3,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(
                              Icons.share,
                              size: 60,
                              color: Colors.indigo,
                            ),
                            const SizedBox(height: 16),
                            const Text(
                              'Social Profiles',
                              style: TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 24),

                            // ===== GitHub =====
                            ElevatedButton.icon(
                              onPressed: () {
                                html.window.open(
                                  'https://github.com/MuckyBinn',
                                  '_blank',
                                );
                              },
                              icon: const Icon(Icons.code),
                              label: const Text('GitHub'),
                              style: ElevatedButton.styleFrom(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 28,
                                  vertical: 14,
                                ),
                              ),
                            ),

                            const SizedBox(height: 12),

                            // ===== Facebook =====
                            ElevatedButton.icon(
                              onPressed: () {
                                html.window.open(
                                  'https://www.facebook.com/mark.pakpoom.35/',
                                  '_blank',
                                );
                              },
                              icon: const Icon(Icons.facebook),
                              label: const Text('Facebook'),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.blue,
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 28,
                                  vertical: 14,
                                ),
                              ),
                            ),

                            const SizedBox(height: 12),

                            // ===== Instagram =====
                            ElevatedButton.icon(
                              onPressed: () {
                                html.window.open(
                                  'https://www.instagram.com/mucky_binn/',
                                  '_blank',
                                );
                              },
                              icon: const Icon(Icons.camera_alt),
                              label: const Text('Instagram'),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.pink,
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 28,
                                  vertical: 14,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ===== Info Text =====
class InfoText extends StatelessWidget {
  final String label;
  final String value;

  const InfoText({
    super.key,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Text(
        '$label : $value',
        style: const TextStyle(fontSize: 16),
        textAlign: TextAlign.center,
      ),
    );
  }
}

// ===== Skill Bar =====
class SkillBar extends StatelessWidget {
  final String title;
  final double value;

  const SkillBar({
    super.key,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '$title (${(value * 100).toInt()}%)',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 6),
          LinearProgressIndicator(
            value: value,
            backgroundColor: Colors.white30,
            color: Colors.white,
            minHeight: 8,
          ),
        ],
      ),
    );
  }
}
