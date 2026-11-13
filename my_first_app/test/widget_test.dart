import 'package:my_first_app/screens/login_screen.dart';
import 'package:my_first_app/screens/scan_screen.dart';
import 'package:my_first_app/models.dart';
import 'package:my_first_app/theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

Widget wrap(Widget w) => MaterialApp(theme: AppTheme.lightTheme, home: Directionality(textDirection: TextDirection.rtl, child: w));

void main() {
  testWidgets('شاشة الدخول تعرض أنواع الحسابات الثلاثة', (tester) async {
    await tester.pumpWidget(wrap(const LoginScreen()));
    expect(find.text('حاج / معتمر'), findsOneWidget);
    expect(find.text('متطوع دفّاع'), findsOneWidget);
    expect(find.text('فريق خطوة حاج'), findsOneWidget);
    await tester.tap(find.text('فريق خطوة حاج'));
    await tester.pumpAndSettle();
    expect(find.text('البريد الوظيفي'), findsOneWidget);
    expect(find.text('نسيت كلمة المرور؟'), findsOneWidget);
  });

  test('استخراج كود المنطقة من QR', () {
    expect(ScanScreenCode.extract('https://site.sa/website/scan.php?code=KZ5D3A646'), 'KZ5D3A646');
    expect(ScanScreenCode.extract('kz1f7a9e2'), 'KZ1F7A9E2');
    expect(ScanScreenCode.extract('hello'), isNull);
  });

  test('قراءة الحجز من رد السيرفر', () {
    final b = Booking.fromJson({
      'booking_id': 7, 'cart_id': 3, 'zone_id': 1, 'zone_name': 'باب الفتح', 'status': 'overdue', 'status_label': 'لم تُسلَّم',
      'driver_status': 'not_requested', 'driver_status_label': 'بدون دفّاع', 'renter_name': 'أحمد', 'overdue_minutes': 15,
      'renter': {'user_id': 2, 'full_name': 'أحمد', 'email': 'a@b.sa', 'phone': '+966 5', 'has_condition': true},
    });
    expect(b.isOpen, isTrue);
    expect(b.renter!.email, 'a@b.sa');
    expect(b.renter!.hasCondition, isTrue);
  });
}
