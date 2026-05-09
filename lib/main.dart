import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:qr_flutter/qr_flutter.dart';

void main() {
  runApp(const MyLinksHubApp());
}

class MyLinksHubApp extends StatelessWidget {
  const MyLinksHubApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Ahmed Ibrahim | Personal Hub',
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: const Color(0xFF1A73E8),
        scaffoldBackgroundColor: const Color(0xFFF8F9FA),
      ),
      home: const ProfileScreen(),
    );
  }
}

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  // --- بياناتك الشخصية ---
  final String fullName = "Ahmed Ibrahim";
  final String jobTitle = "Software Developer";
  final String phoneNumber = "+966579380698";
  
  // الروابط
  final String rootWebsiteUrl = "https://ahmedibrahim.great-site.net/"; // الرابط الرئيسي
  final String telegramUrl = "https://t.me/Ahmed_alfaky95"; // رابط التيليجرام
  final String linkedinUrl = "https://www.linkedin.com/in/ahmedalfaky95/";
  final String githubUrl = "https://github.com/Ahmedalfaky95";
  final String currentHubUrl = "https://ahmedibrahim.great-site.net/links2/"; // رابط الصفحة الحالية للـ QR

  // دالة فتح الروابط الخارجية
  Future<void> _launchURL(String url) async {
    final Uri uri = Uri.parse(url);
    try {
      if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
        debugPrint('Could not launch $url');
      }
    } catch (e) {
      debugPrint('Error: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 60.0),
          child: Container(
            constraints: const BoxConstraints(maxWidth: 480),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // --- قسم الصورة الشخصية ---
                Container(
                  padding: const EdgeInsets.all(5),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 20,
                        offset: Offset(0, 8),
                      )
                    ],
                  ),
                  child: CircleAvatar(
                    radius: 65,
                    backgroundColor: Colors.grey[200],
                    backgroundImage: const AssetImage('images/logo.jpg'),
                  ),
                ),
                const SizedBox(height: 25),
                Text(
                  fullName,
                  style: const TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.w900,
                    color: Color(0xFF202124),
                    letterSpacing: -0.5,
                  ),
                ),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                  decoration: BoxDecoration(
                    color: const Color(0xFF1A73E8).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: Text(
                    jobTitle.toUpperCase(),
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1A73E8),
                      letterSpacing: 1.2,
                    ),
                  ),
                ),
                const SizedBox(height: 45),

                // --- قسم الروابط المحدث ---
                _buildModernLinkButton(Icons.language, "My Main Website", rootWebsiteUrl, Colors.blue),
                _buildModernLinkButton(Icons.send, "Telegram", telegramUrl, const Color(0xFF26A8E7)),
                _buildModernLinkButton(Icons.code, "GitHub - My Projects", githubUrl, const Color(0xFF24292E)),
                _buildModernLinkButton(Icons.work, "LinkedIn Profile", linkedinUrl, const Color(0xFF0077B5)),
                _buildModernLinkButton(Icons.chat_bubble_outline, "WhatsApp Messenger", "https://wa.me/${phoneNumber.replaceAll('+', '')}", const Color(0xFF25D366)),
                _buildModernLinkButton(Icons.phone_iphone, "Direct Phone Call", "tel:$phoneNumber", Colors.indigo),
                
                const SizedBox(height: 35),
                TextButton.icon(
                  onPressed: () => _showQRCode(context),
                  icon: const Icon(Icons.qr_code_2, size: 22, color: Color(0xFF5F6368)),
                  label: const Text(
                    "Show My QR Code",
                    style: TextStyle(color: Color(0xFF5F6368), fontSize: 15),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildModernLinkButton(IconData icon, String title, String url, Color accentColor) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 18.0),
      child: InkWell(
        onTap: () => _launchURL(url),
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 22),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.grey.shade100),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.03),
                blurRadius: 10,
                offset: const Offset(0, 5),
              )
            ],
          ),
          child: Row(
            children: [
              Icon(icon, color: accentColor, size: 26),
              const SizedBox(width: 18),
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF3C4043),
                  ),
                ),
              ),
              Icon(Icons.chevron_right, color: Colors.grey[400], size: 18),
            ],
          ),
        ),
      ),
    );
  }

  void _showQRCode(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
      ),
      builder: (context) => Container(
        padding: const EdgeInsets.fromLTRB(40, 40, 40, 30),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              "My Digital Hub",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            const Text("Scan to view my professional links", textAlign: TextAlign.center),
            const SizedBox(height: 30),
            QrImageView(
              data: currentHubUrl,
              version: QrVersions.auto,
              size: 200.0,
              eyeStyle: const QrEyeStyle(
                eyeShape: QrEyeShape.circle,
                color: Color(0xFF1A73E8),
              ),
            ),
            const SizedBox(height: 10),
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Close"),
            ),
          ],
        ),
      ),
    );
  }
}