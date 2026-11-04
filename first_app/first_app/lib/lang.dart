import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart' as m;

class Lang extends ChangeNotifier {
  static final Lang I = Lang._();
  Lang._();
  bool en = false;
  void toggle() {
    en = !en;
    notifyListeners();
  }

  m.Locale get locale => en ? const m.Locale('en') : const m.Locale('ar');
}

String tr(String s) {
  if (!Lang.I.en) return s;
  final d = _en[s];
  if (d != null) return d;
  if (s.startsWith('تمت إضافة عربة #') && s.endsWith(' للسلة')) {
    final n = s.replaceFirst('تمت إضافة عربة #', '').replaceFirst(' للسلة', '');
    return 'Cart #$n added to basket';
  }
  return s.replaceFirst('عربة #', 'Cart #');
}

/// بديل Text يترجم تلقائيًا
class Text extends m.StatelessWidget {
  final String data;
  final m.TextStyle? style;
  final m.TextAlign? textAlign;
  final int? maxLines;
  final m.TextOverflow? overflow;
  final m.TextDirection? textDirection;
  const Text(this.data,
      {super.key, this.style, this.textAlign, this.maxLines, this.overflow, this.textDirection});

  @override
  m.Widget build(m.BuildContext context) => m.ListenableBuilder(
    listenable: Lang.I,
    builder: (_, __) => m.Text(tr(data),
        style: style,
        textAlign: textAlign,
        maxLines: maxLines,
        overflow: overflow,
        textDirection: textDirection),
  );
}

const _en = {
  'خطوة حاج': 'Khotwat Haj',
  'دخول': 'Log in',
  'تسجيل': 'Sign up',
  'خروج': 'Log out',
  'ملك خطوة حاج': 'Owned by Khotwat Haj',
  'متاحة': 'Available',
  'محجوزة': 'Booked',
  'في السلة': 'In basket',
  'أضف للحجز': 'Add to booking',
  'مشروع تخرج': 'Graduation project',
  'خطوة حاج – احجز أقرب عربة نقل متاحة في مكة': 'Khotwat Haj – Book the nearest available transport cart in Makkah',
  'تطبيق ذكي يساعد الحجاج والمعتمرين على حجز أقرب عربة متاحة لهم، ويقلل وقت الانتظار خاصة لكبار السن وذوي الاحتياجات الخاصة.':
  'A smart app that helps pilgrims book the nearest available cart and reduces waiting time, especially for the elderly and people with special needs.',
  'تصفّح العربات المتاحة': 'Browse available carts',
  'عربة متاحة الآن': 'Carts available now',
  'إجمالي العربات المسجلة': 'Total registered carts',
  'نقطة تجميع بمكة': 'Pickup points in Makkah',
  'مستخدم مسجّل': 'Registered users',
  'رحلتك مع خطوة حاج': 'Your journey with Khotwat Haj',
  '١': '1',
  '٢': '2',
  '٣': '3',
  'اختر عربتك': 'Choose your cart',
  'تصفّح العربات المتاحة بالقرب منك وشوف حالتها لحظيًا.': 'Browse carts near you and see their status live.',
  'أضفها واحجز': 'Add it and book',
  'ضيف العربة لسلة الحجز وأكّد الحجز بخطوة وحدة بعد تسجيل الدخول.': 'Add the cart to your basket and confirm in one step after logging in.',
  'استلمها من نقطة التجميع': 'Pick it up at the pickup point',
  'وصل لأقرب نقطة تجميع واستلم عربتك.': 'Go to the nearest pickup point and get your cart.',
  'ليش خطوة حاج؟': 'Why Khotwat Haj?',
  'عربات لذوي الاحتياجات': 'Carts for people with special needs',
  'كل العربات ملك خطوة حاج، تفحصها الشركة قبل ما تنزل للاستخدام.': 'All carts are owned by Khotwat Haj and inspected before use.',
  'نقاط تجميع منظمة': 'Organized pickup points',
  'سلّم واستلم العربة من نقاط محددة وقريبة منك.': 'Drop off and pick up carts at set points near you.',
  'دفّاع اختياري': 'Optional pusher',
  'ممكن تطلب من يدفع لك العربة إذا احتجت مساعدة إضافية.': 'You can request someone to push the cart if you need extra help.',
  'تبرّع بعربة': 'Donate a cart',
  'تقدر تتبرع بعربة تنقل، وخطوة حاج تفحصها وتديرها بدلًا عنك.': 'Donate a cart and Khotwat Haj will inspect and manage it for you.',
  'عربات متاحة الآن': 'Available carts now',
  'سلة الحجز': 'Booking basket',
  'السلة فاضية': 'The basket is empty',
  'رقم العربة': 'Cart no.',
  'الحالة': 'Status',
  'إجراء': 'Action',
  'حذف': 'Delete',
  'تأكيد الحجز': 'Confirm booking',
  'سجّل الدخول لإتمام الحجز': 'Log in to complete booking',
  'تفريغ السلة': 'Clear basket',
  'تم تأكيد الحجز ✅': 'Booking confirmed ✅',
  'تسجيل الدخول': 'Log in',
  'حاج / معتمر': 'Pilgrim / Umrah performer',
  'دفّاع / متطوع': 'Pusher / Volunteer',
  'البريد الإلكتروني': 'Email',
  'كلمة المرور': 'Password',
  'نسيت كلمة المرور؟': 'Forgot password?',
  'ليس لديك حساب؟': "Don't have an account?",
  'سجّل هنا': 'Sign up here',
  'إنشاء حساب جديد': 'Create new account',
  'انضم إلى خطوة حاج الآن': 'Join Khotwat Haj now',
  'اختر نوع حسابك للمتابعة': 'Choose your account type',
  'بدون صورة شخصية': 'No profile photo',
  'مع صورة شخصية للتعريف': 'With a profile photo for identification',
  'لديك حساب بالفعل؟': 'Already have an account?',
  'سجّل الدخول': 'Log in',
  'تغيير نوع الحساب': 'Change account type',
  'الصورة الشخصية *': 'Profile photo *',
  'من الألبوم': 'From gallery',
  'التقاط صورة الآن': 'Take a photo now',
  'الاسم الكامل *': 'Full name *',
  'البريد الإلكتروني *': 'Email *',
  'كلمة المرور *': 'Password *',
  'تأكيد كلمة المرور *': 'Confirm password *',
  'رقم الجوال *': 'Mobile number *',
  'الجنسية *': 'Nationality *',
  'اختر': 'Select',
  'سعودي': 'Saudi',
  'مصري': 'Egyptian',
  'باكستاني': 'Pakistani',
  'هندي': 'Indian',
  'إندونيسي': 'Indonesian',
  'تركي': 'Turkish',
  'أخرى': 'Other',
  'الجنس *': 'Gender *',
  'ذكر': 'Male',
  'أنثى': 'Female',
  'هل لديك مرض؟': 'Do you have an illness?',
  'لا': 'No',
  'نعم': 'Yes',
  'الجهة الخيرية (اختياري، اتركه فارغًا لو متطوع مستقل)': 'Charity (optional, leave empty if independent)',
  'اختر الجنس': 'Select gender',
  'اكتب بريدك الإلكتروني وبنرسل لك رابط إعادة التعيين.': "Enter your email and we'll send a reset link.",
  'إرسال الرابط': 'Send link',
  'تم إرسال الرابط (تجريبي)': 'Link sent (demo)',
  'نقاط التجميع': 'Pickup points',
  'الإشعارات': 'Notifications',
  'التقارير': 'Reports',
  'الإعدادات': 'Settings',
  'جهات الطوارئ': 'Emergency contacts',
  'افتح في الخرائط': 'Open in Maps',
  'نقطة التجميع 1': 'Pickup point 1',
  'نقطة التجميع 2': 'Pickup point 2',
  'قرب الحرم المكي (مثال – غيّر الإحداثيات)': 'Near the Grand Mosque (sample – change coordinates)',
  'منطقة أجياد (مثال – غيّر الإحداثيات)': 'Ajyad area (sample – change coordinates)',
};