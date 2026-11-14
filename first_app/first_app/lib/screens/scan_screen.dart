import 'package:flutter/material.dart' hide Text;
import 'package:mobile_scanner/mobile_scanner.dart';

import '../theme.dart';
import '../widgets/common.dart';
import '../i18n.dart';

/// مسح QR المنطقة (الثابت في نقطة الاستلام والإرجاع). يرجّع كود المنطقة مثل KZ1A2B3C.
/// الـ QR نفسه رابط للموقع (scan.php?code=...)، فيشتغل كذلك من كاميرا الجوال العادية.
class ScanScreen extends StatefulWidget {
  final String title;
  const ScanScreen({super.key, required this.title});
  @override
  State<ScanScreen> createState() => _ScanScreenState();
}

class _ScanScreenState extends State<ScanScreen> {
  final controller = MobileScannerController(detectionSpeed: DetectionSpeed.noDuplicates);
  final manual = TextEditingController();
  bool done = false;

  static String? extractCode(String raw) => ScanScreenCode.extract(raw);

  void _finish(String? code) {
    if (done) return;
    if (code == null) {
      showMsg(context, 'هذا مو QR منطقة من خطوة حاج.', error: true);
      return;
    }
    done = true;
    Navigator.pop(context, code);
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.title)),
      body: Column(children: [
        Expanded(
          child: Stack(alignment: Alignment.center, children: [
            MobileScanner(
              controller: controller,
              onDetect: (capture) {
                for (final b in capture.barcodes) {
                  final v = b.rawValue;
                  if (v != null) {
                    _finish(extractCode(v));
                    break;
                  }
                }
              },
              errorBuilder: (context, error) => Container(
                color: Colors.black87,
                alignment: Alignment.center,
                padding: const EdgeInsets.all(24),
                child: const Text('ما قدرنا نفتح الكاميرا. اسمح للتطبيق باستخدام الكاميرا أو اكتب الكود تحت.',
                    textAlign: TextAlign.center, style: TextStyle(color: Colors.white)),
              ),
            ),
            Container(
              width: 240,
              height: 240,
              decoration: BoxDecoration(border: Border.all(color: AppTheme.secondaryColor, width: 4), borderRadius: BorderRadius.circular(24)),
            ),
            Positioned(
              bottom: 20,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                decoration: BoxDecoration(color: Colors.black54, borderRadius: BorderRadius.circular(20)),
                child: const Text('وجّه الكاميرا على QR المنطقة', style: TextStyle(color: Colors.white)),
              ),
            ),
          ]),
        ),
        SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(children: [
              Expanded(child: TextField(controller: manual, decoration: InputDecoration(labelText: tr('أو اكتب كود المنطقة المطبوع تحت QR')))),
              const SizedBox(width: 8),
              SizedBox(
                width: 96,
                child: ElevatedButton(onPressed: () => _finish(extractCode(manual.text)), child: const Text('متابعة')),
              ),
            ]),
          ),
        ),
      ]),
    );
  }
}

/// استخراج كود المنطقة من نص الـ QR (رابط كامل أو كود)
class ScanScreenCode {
  static String? extract(String raw) => RegExp(r'KZ[0-9A-Z]{4,18}', caseSensitive: false).firstMatch(raw)?.group(0)?.toUpperCase();
}
