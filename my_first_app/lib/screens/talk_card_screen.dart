import 'package:flutter/material.dart' hide Text;
import 'package:flutter/services.dart';

import '../a11y.dart';
import '../theme.dart';
import '../i18n.dart';

/// بطاقة التواصل بالصور لذوي الإعاقة السمعية وصعوبة النطق:
/// يضغط الصورة، وتطلع كبيرة على الشاشة مع الجملة واهتزاز، ويورّيها للمتطوع.
/// النطق بصوت اختياري (لمن ما يقدر يتكلم ويبي الجوال يتكلم عنه).
class TalkCardScreen extends StatelessWidget {
  final int? cartId;
  const TalkCardScreen({super.key, this.cartId});

  List<(IconData, String, String, Color)> get cards => [
        (Icons.hearing_disabled, 'ما أسمع', 'ما أسمع، تكلّم معي بالكتابة', const Color(0xFF3F4935)),
        (Icons.front_hand, 'ساعدني', 'أحتاج مساعدة', AppTheme.red),
        (Icons.water_drop, 'ماء', 'أبي ماء لو سمحت', const Color(0xFF3B6E8F)),
        (Icons.wc, 'دورة مياه', 'وين أقرب دورة مياه؟', const Color(0xFF655D54)),
        (Icons.airline_seat_recline_normal, 'تعبت', 'أحتاج أرتاح شوي', const Color(0xFFA8742A)),
        (Icons.medication, 'دواء', 'لازم آخذ دوائي الحين', const Color(0xFF8A4F7D)),
        (Icons.location_off, 'ضعت', 'ضعت، ساعدني أرجع لمكاني', const Color(0xFFB5483D)),
        (Icons.do_not_step, 'وقّف', 'وقّف هنا لو سمحت', const Color(0xFF292A27)),
        if (cartId != null) (Icons.accessible, 'العربة', 'وين العربة رقم $cartId؟', const Color(0xFFA87552)),
        (Icons.assignment_return, 'أسلّم العربة', 'أبي أسلّم العربة هنا', const Color(0xFF4E4740)),
        (Icons.directions_bus, 'الحافلات', 'وين أقرب نقطة حافلات؟', const Color(0xFF3F4935)),
        (Icons.favorite, 'شكرًا', 'شكرًا لك، الله يجزاك خير', const Color(0xFFA87552)),
      ];

  void _show(BuildContext context, (IconData, String, String, Color) c) {
    HapticFeedback.heavyImpact();
    Navigator.push(
      context,
      MaterialPageRoute(
        fullscreenDialog: true,
        builder: (ctx) => Scaffold(
          backgroundColor: Colors.white,
          body: SafeArea(
            child: InkWell(
              onTap: () => Navigator.pop(ctx),
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(children: [
                  Align(
                    alignment: AlignmentDirectional.centerEnd,
                    child: IconButton(tooltip: tr('إغلاق'), icon: const Icon(Icons.close, size: 32), onPressed: () => Navigator.pop(ctx)),
                  ),
                  Expanded(
                    child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                      Container(
                        padding: const EdgeInsets.all(28),
                        decoration: BoxDecoration(color: c.$4, shape: BoxShape.circle),
                        child: Icon(c.$1, size: 120, color: Colors.white, semanticLabel: c.$2),
                      ),
                      const SizedBox(height: 28),
                      Text(c.$3, textAlign: TextAlign.center, style: const TextStyle(fontSize: 40, fontWeight: FontWeight.bold, height: 1.4, color: Colors.black)),
                    ]),
                  ),
                  OutlinedButton.icon(
                    style: OutlinedButton.styleFrom(minimumSize: const Size.fromHeight(52)),
                    onPressed: () => AppA11y.I.speak(c.$3),
                    icon: const Icon(Icons.volume_up_outlined),
                    label: const Text('خلّ الجوال ينطقها (اختياري)'),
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
        const Text('اضغط الصورة وتطلع كبيرة على الشاشة مع الجملة، ورّها للمتطوع.', style: TextStyle(color: AppTheme.muted, height: 1.6)),
        const SizedBox(height: 12),
        GridView.count(
          crossAxisCount: 3,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          mainAxisSpacing: 10,
          crossAxisSpacing: 10,
          childAspectRatio: .9,
          children: [
            for (final c in cards)
              Semantics(
                button: true,
                label: c.$3,
                child: Material(
                  color: c.$4,
                  borderRadius: BorderRadius.circular(18),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(18),
                    onTap: () => _show(context, c),
                    child: Padding(
                      padding: const EdgeInsets.all(8),
                      child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                        Icon(c.$1, size: 44, color: Colors.white),
                        const SizedBox(height: 8),
                        Text(c.$2, textAlign: TextAlign.center, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 15)),
                      ]),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ]),
    );
  }
}
