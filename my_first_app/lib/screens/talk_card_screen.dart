import 'package:flutter/material.dart';

import '../a11y.dart';
import '../theme.dart';

/// بطاقة التواصل للصم والبكم: جمل جاهزة تطلع كبيرة على الشاشة، والجوال يقدر ينطقها
class TalkCardScreen extends StatelessWidget {
  final int? cartId;
  const TalkCardScreen({super.key, this.cartId});

  List<String> get phrases => [
        'أنا أصم، تكلّم معي بالكتابة',
        'أنا ما أقدر أتكلم',
        'أحتاج مساعدة',
        if (cartId != null) 'وين العربة رقم $cartId؟',
        'أبي أسلّم العربة هنا',
        'أحتاج أرتاح شوي',
        'وين أقرب دورة مياه؟',
        'وين أقرب نقطة حافلات؟',
        'شكرًا لك، الله يجزاك خير',
      ];

  void _show(BuildContext context, String t) {
    Navigator.push(
      context,
      MaterialPageRoute(
        fullscreenDialog: true,
        builder: (c) => Scaffold(
          backgroundColor: Colors.white,
          body: SafeArea(
            child: InkWell(
              onTap: () => Navigator.pop(c),
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(children: [
                  Align(
                    alignment: AlignmentDirectional.centerEnd,
                    child: IconButton(
                        tooltip: 'إغلاق',
                        icon: const Icon(Icons.close, size: 32),
                        onPressed: () => Navigator.pop(c)),
                  ),
                  Expanded(
                    child: Center(
                      child: Text(t,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                              fontSize: 44,
                              fontWeight: FontWeight.bold,
                              height: 1.4,
                              color: Colors.black)),
                    ),
                  ),
                  FilledButton.icon(
                    style: FilledButton.styleFrom(
                        minimumSize: const Size.fromHeight(56)),
                    onPressed: () => AppA11y.I.speak(t),
                    icon: const Icon(Icons.volume_up),
                    label: const Text('انطقها بصوت'),
                  ),
                ]),
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('بطاقة التواصل')),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        const Text(
            'اضغط الجملة وتطلع كبيرة على الشاشة، ورّها للمتطوع. أو اضغط السماعة والجوال ينطقها عنك.',
            style: TextStyle(color: AppTheme.muted, height: 1.6)),
        const SizedBox(height: 12),
        for (final p in phrases)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Material(
              color: AppTheme.soft,
              borderRadius: BorderRadius.circular(16),
              child: ListTile(
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16)),
                title: Text(p,
                    style: const TextStyle(
                        fontSize: 18, fontWeight: FontWeight.w600)),
                onTap: () => _show(context, p),
                trailing: IconButton(
                    tooltip: 'انطقها بصوت',
                    icon: const Icon(Icons.volume_up_outlined,
                        color: AppTheme.primaryColor),
                    onPressed: () => AppA11y.I.speak(p)),
              ),
            ),
          ),
      ]),
    );
  }
}
