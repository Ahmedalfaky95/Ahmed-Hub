# Ahmed Hub — Personal Links via QR Code

**Ahmed Hub** is a small Flutter app that works as a personal digital business card. Instead of handing out several links, you share one QR code: whoever scans it lands on a single clean page with all the ways to reach me and see my work.

🔗 **Live page:** [ahmedibrahim.great-site.net/links2](https://ahmedibrahim.great-site.net/links2/)

🌐 **Main website:** [ahmedibrahim.great-site.net](https://ahmedibrahim.great-site.net/)

## What it does

- Shows a profile card: photo, name and job title.
- One-tap buttons that open:
  - My main website
  - Telegram
  - GitHub (my projects)
  - LinkedIn
  - WhatsApp chat
  - A direct phone call
- **Show My QR Code** generates a QR code of the page link, ready to be scanned from another phone or printed on a card.
- Works as a mobile app (Android / iOS) and as a web page, from the same code.

## Built with

- [Flutter](https://flutter.dev) (Material 3)
- [`url_launcher`](https://pub.dev/packages/url_launcher) to open links, WhatsApp and phone calls
- [`qr_flutter`](https://pub.dev/packages/qr_flutter) to generate the QR code

## Run it

```bash
flutter pub get
flutter run            # mobile
flutter run -d chrome  # web
```

To use it for yourself, change the name, title and links at the top of `ProfileScreen` in `lib/main.dart`, and replace the photo in `images/`.

---

**بالعربية:** تطبيق Flutter يعمل كبطاقة تعريف رقمية. بدل مشاركة عدة روابط، تشارك رمز QR واحد، ومن يمسحه يفتح صفحة واحدة فيها موقعي وتيليجرام وGitHub وLinkedIn وواتساب والاتصال المباشر. يعمل كتطبيق جوال وكصفحة ويب من نفس الكود.
