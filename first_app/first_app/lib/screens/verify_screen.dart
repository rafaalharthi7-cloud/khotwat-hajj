import 'dart:typed_data';

import 'package:flutter/material.dart' hide Text;
import 'package:image_picker/image_picker.dart';

import '../api.dart';
import '../theme.dart';
import '../widgets/common.dart';
import '../i18n.dart';

/// إثبات الاستحقاق — نفس قسم «إثبات الاستحقاق» في account.php
/// العربات لكبار السن (60 فأكثر) وذوي الإعاقة: الحاج يرفع صورة بطاقة الإعاقة أو الهوية،
/// وفريق خطوة حاج يراجعها. الصورة سرية ولا يشوفها إلا الفريق.
class VerifyScreen extends StatefulWidget {
  const VerifyScreen({super.key});
  @override
  State<VerifyScreen> createState() => _VerifyScreenState();
}

class _VerifyScreenState extends State<VerifyScreen> {
  static const minAge = 60;
  String type = 'age';
  final birth = TextEditingController();
  Uint8List? bytes;
  String filename = 'proof.jpg';
  bool loading = false;

  @override
  void initState() {
    super.initState();
    final u = Api.I.user!;
    type = u.verifyType ?? 'age';
    if (u.birthYear != null) birth.text = '${u.birthYear}';
  }

  Future<void> _pick(ImageSource src) async {
    try {
      final f = await ImagePicker().pickImage(source: src, maxWidth: 1800, imageQuality: 80);
      if (f == null) return;
      final b = await f.readAsBytes();
      if (!mounted) return;
      setState(() {
        bytes = b;
        filename = f.name.isNotEmpty ? f.name : 'proof.jpg';
      });
    } catch (_) {
      if (mounted) showMsg(context, 'تعذّر فتح الكاميرا أو الصور.', error: true);
    }
  }

  Future<void> _submit() async {
    final by = int.tryParse(birth.text.trim());
    final year = DateTime.now().year;
    if (type == 'age') {
      if (by == null || by < 1900 || by > year) return showAlertDialog(context, 'اكتب سنة الميلاد بالأرقام (مثال: 1955).');
      if (year - by < minAge) return showAlertDialog(context, 'خدمة كبار السن لمن عمره $minAge سنة فأكثر. لو عندك إعاقة أو حالة صحية اختر «ذوي الإعاقة».');
    }
    if (bytes == null) return showAlertDialog(context, 'أرفق صورة الإثبات.');
    setState(() => loading = true);
    final r = await Api.I.uploadVerification(type, by, bytes!, filename);
    if (!mounted) return;
    setState(() => loading = false);
    if (r.ok) {
      showMsg(context, r.message);
      Navigator.pop(context, true);
    } else {
      await showAlertDialog(context, r.message);
    }
  }

  Widget _status() {
    final u = Api.I.user!;
    switch (u.verifyStatus) {
      case 'approved':
        return const Notice('حسابك موثّق ✓ تقدر تحجز عربة في أي وقت.');
      case 'pending':
        return const Notice('إثباتك قيد المراجعة. تقدر تحجز الحين، وبيوصلك تنبيه بعد المراجعة.', warning: true);
      case 'rejected':
        return Notice('تم رفض الإثبات${u.verifyNote != null ? ': ${u.verifyNote}' : ''}. ارفع صورة أوضح.', error: true);
      default:
        return const Notice('قبل أول حجز ارفع إثبات الاستحقاق.', warning: true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final approved = Api.I.user!.verifyStatus == 'approved';
    return Scaffold(
      appBar: AppBar(title: const Text('إثبات الاستحقاق')),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        _status(),
        const Text('العربات مخصصة لكبار السن ($minAge سنة فأكثر) وذوي الإعاقة. الصورة سرية، ولا يشوفها إلا فريق خطوة حاج.',
            style: TextStyle(color: AppTheme.muted, height: 1.6)),
        const SizedBox(height: 12),
        if (!approved) ...[
          AppCard(
            padding: EdgeInsets.zero,
            child: RadioGroup<String>(
              groupValue: type,
              onChanged: (v) => setState(() => type = v ?? 'age'),
              child: const Column(children: [
                RadioListTile<String>(
                  value: 'age',
                  title: Text('كبار السن'),
                  subtitle: Text('صورة الهوية أو جواز السفر'),
                  secondary: Icon(Icons.elderly, color: AppTheme.primaryColor),
                ),
                Divider(height: 1),
                RadioListTile<String>(
                  value: 'disability',
                  title: Text('ذوي الإعاقة'),
                  subtitle: Text('بطاقة إعاقة أو تقرير طبي'),
                  secondary: Icon(Icons.accessible, color: AppTheme.primaryColor),
                ),
              ]),
            ),
          ),
          CustomTextField(
            label: tr(type == 'age' ? 'سنة الميلاد' : 'سنة الميلاد (اختياري)'),
            controller: birth,
            keyboardType: TextInputType.number,
            icon: Icons.cake_outlined,
          ),
          AppCard(
            child: Column(children: [
              if (bytes != null)
                ClipRRect(borderRadius: BorderRadius.circular(12), child: Image.memory(bytes!, height: 200, fit: BoxFit.contain))
              else
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 18),
                  child: Icon(Icons.badge_outlined, size: 56, color: AppTheme.muted),
                ),
              const SizedBox(height: 10),
              Row(children: [
                Expanded(child: CustomButton(text: 'تصوير', icon: Icons.photo_camera_outlined, outlined: true, onPressed: () => _pick(ImageSource.camera))),
                const SizedBox(width: 10),
                Expanded(child: CustomButton(text: 'من الصور', icon: Icons.photo_library_outlined, outlined: true, onPressed: () => _pick(ImageSource.gallery))),
              ]),
            ]),
          ),
          CustomButton(text: 'رفع الإثبات', icon: Icons.upload, loading: loading, onPressed: _submit),
        ],
      ]),
    );
  }
}
