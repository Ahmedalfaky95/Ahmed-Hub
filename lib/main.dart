import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:qr_flutter/qr_flutter.dart';

void main() {
  runApp(const MyLinksHubApp());
}

// --- ألوان الواجهة (مأخوذة من خلفية الصورة الشخصية) ---
class HubColors {
  static const navy = Color(0xFF1A2A41);
  static const blue = Color(0xFF1F3A5F);
  static const ink = Color(0xFF14233A);
  static const muted = Color(0xFF56657A);
  static const line = Color(0xFFDFE5ED);
  static const sheet = Color(0xFFF5F7FA);
  static const chevron = Color(0xFF8D9AAC);
}

// --- أيقونات الشعارات الرسمية (fonts/HubIcons.ttf) ---
class HubIcons {
  static const _family = 'HubIcons';
  static const globe = IconData(0xe900, fontFamily: _family);
  static const telegram = IconData(0xe901, fontFamily: _family);
  static const github = IconData(0xe902, fontFamily: _family);
  static const linkedin = IconData(0xe903, fontFamily: _family);
  static const whatsapp = IconData(0xe904, fontFamily: _family);
  static const phone = IconData(0xe905, fontFamily: _family);
  static const qrcode = IconData(0xe906, fontFamily: _family);
  static const chevron = IconData(0xe907, fontFamily: _family);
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
        fontFamily: 'ReadexPro',
        colorScheme: ColorScheme.fromSeed(
          seedColor: HubColors.blue,
          primary: HubColors.blue,
        ),
        scaffoldBackgroundColor: HubColors.sheet,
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
  final String photo = "images/profile.jpg";

  // الروابط
  final String rootWebsiteUrl =
      "https://ahmedibrahim.great-site.net/"; // الرابط الرئيسي
  final String telegramUrl = "https://t.me/Ahmed_alfaky95"; // رابط التيليجرام
  final String linkedinUrl = "https://www.linkedin.com/in/ahmedalfaky95/";
  final String githubUrl = "https://github.com/Ahmedalfaky95";
  final String currentHubUrl =
      "https://ahmedalfaky95.github.io/Ahmed-Hub/"; // رابط الصفحة الحالية للـ QR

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
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        body: LayoutBuilder(
          builder: (context, size) {
            final bool wide = size.maxWidth >= 800;
            final double top = MediaQuery.paddingOf(context).top;
            final double avatar = wide ? 200 : 176; // قطر دائرة الصورة
            final double header = (wide ? 210 : 176) + top;
            final double overlap = avatar * 0.64;

            return SingleChildScrollView(
              child: Stack(
                alignment: Alignment.topCenter,
                children: [
                  Container(
                    width: double.infinity,
                    height: header,
                    color: HubColors.navy,
                  ),
                  Padding(
                    padding: EdgeInsets.fromLTRB(
                      22,
                      header - overlap,
                      22,
                      28 + MediaQuery.paddingOf(context).bottom,
                    ),
                    child: Column(
                      children: [
                        _buildAvatar(avatar),
                        const SizedBox(height: 18),
                        _buildDetails(context, wide ? 36 : 30),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  // --- الصورة الشخصية ---
  Widget _buildAvatar(double diameter) {
    return Container(
      width: diameter,
      height: diameter,
      padding: const EdgeInsets.all(5),
      decoration: const BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: Color(0x3814233A),
            blurRadius: 28,
            offset: Offset(0, 10),
          ),
        ],
      ),
      child: ClipOval(
        child: Image.asset(
          photo,
          fit: BoxFit.cover,
          filterQuality: FilterQuality.medium,
          semanticLabel: 'Portrait of $fullName',
        ),
      ),
    );
  }

  Widget _buildDetails(BuildContext context, double nameSize) {
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 460),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            fullName,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: nameSize,
              fontWeight: FontWeight.w600,
              color: HubColors.ink,
              letterSpacing: nameSize * -0.02,
              height: 1.15,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            jobTitle,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 16, color: HubColors.muted),
          ),
          const SizedBox(height: 22),

          // --- التواصل المباشر ---
          Row(
            children: [
              Expanded(
                child: FilledButton.icon(
                  style: FilledButton.styleFrom(
                    backgroundColor: HubColors.blue,
                    foregroundColor: Colors.white,
                    minimumSize: const Size(0, 52),
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    shape: _buttonShape,
                    textStyle: _buttonText,
                  ),
                  onPressed: () => _launchURL(
                    "https://wa.me/${phoneNumber.replaceAll('+', '')}",
                  ),
                  icon: const Icon(HubIcons.whatsapp, size: 20),
                  label: const Text("WhatsApp"),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _buildOutlinedButton(
                  HubIcons.phone,
                  "Call me",
                  () => _launchURL("tel:$phoneNumber"),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),

          // --- قسم الروابط ---
          _buildLinkRow(
            HubIcons.globe,
            "My website",
            "ahmedibrahim.great-site.net",
            rootWebsiteUrl,
            const Color(0xFF2F6FDE),
          ),
          const Divider(height: 1, color: HubColors.line),
          _buildLinkRow(
            HubIcons.linkedin,
            "LinkedIn",
            "ahmedalfaky95",
            linkedinUrl,
            const Color(0xFF0A66C2),
          ),
          const Divider(height: 1, color: HubColors.line),
          _buildLinkRow(
            HubIcons.github,
            "GitHub projects",
            "Ahmedalfaky95",
            githubUrl,
            const Color(0xFF1F2328),
          ),
          const Divider(height: 1, color: HubColors.line),
          _buildLinkRow(
            HubIcons.telegram,
            "Telegram",
            "@Ahmed_alfaky95",
            telegramUrl,
            const Color(0xFF229ED9),
          ),
          const SizedBox(height: 14),

          _buildOutlinedButton(
            HubIcons.qrcode,
            "Show my QR code",
            () => _showQRCode(context),
            background: Colors.white,
            border: HubColors.line,
          ),
        ],
      ),
    );
  }

  static final _buttonShape = RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(14),
  );

  static const _buttonText = TextStyle(
    fontFamily: 'ReadexPro',
    fontSize: 16,
    fontWeight: FontWeight.w600,
  );

  Widget _buildOutlinedButton(
    IconData icon,
    String label,
    VoidCallback onPressed, {
    Color? background,
    Color border = HubColors.blue,
  }) {
    return OutlinedButton.icon(
      style: OutlinedButton.styleFrom(
        backgroundColor: background,
        foregroundColor: HubColors.blue,
        minimumSize: const Size(0, 52),
        padding: const EdgeInsets.symmetric(horizontal: 12),
        side: BorderSide(color: border, width: 1.5),
        shape: _buttonShape,
        textStyle: _buttonText,
      ),
      onPressed: onPressed,
      icon: Icon(icon, size: 20),
      label: Text(label),
    );
  }

  Widget _buildLinkRow(
    IconData icon,
    String title,
    String handle,
    String url,
    Color brand,
  ) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () => _launchURL(url),
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 12),
          child: Row(
            children: [
              Container(
                width: 44,
                height: 44,
                alignment: Alignment.center,
                decoration: BoxDecoration(color: brand, shape: BoxShape.circle),
                child: Icon(icon, color: Colors.white, size: 23),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: HubColors.ink,
                      ),
                    ),
                    Text(
                      handle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 13.5,
                        color: HubColors.muted,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(HubIcons.chevron, color: HubColors.chevron, size: 13),
              const SizedBox(width: 4),
            ],
          ),
        ),
      ),
    );
  }

  void _showQRCode(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.white,
      isScrollControlled: true,
      constraints: const BoxConstraints(maxWidth: 460),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (context) => SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(28, 32, 28, 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                "My digital hub",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w600,
                  color: HubColors.ink,
                ),
              ),
              const SizedBox(height: 6),
              const Text(
                "Scan to open this page on another phone",
                textAlign: TextAlign.center,
                style: TextStyle(color: HubColors.muted),
              ),
              const SizedBox(height: 20),
              Center(
                child: QrImageView(
                  data: currentHubUrl,
                  version: QrVersions.auto,
                  size: 240.0,
                  eyeStyle: const QrEyeStyle(
                    eyeShape: QrEyeShape.square,
                    color: HubColors.blue,
                  ),
                  dataModuleStyle: const QrDataModuleStyle(
                    dataModuleShape: QrDataModuleShape.square,
                    color: HubColors.ink,
                  ),
                ),
              ),
              const SizedBox(height: 20),
              OutlinedButton(
                style: OutlinedButton.styleFrom(
                  foregroundColor: HubColors.blue,
                  minimumSize: const Size(0, 52),
                  side: const BorderSide(color: HubColors.blue, width: 1.5),
                  shape: _buttonShape,
                  textStyle: _buttonText,
                ),
                onPressed: () => Navigator.pop(context),
                child: const Text("Close"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
