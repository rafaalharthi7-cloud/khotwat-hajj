import 'package:flutter/material.dart' hide Text;

import '../widgets/common.dart';
import '../i18n.dart';

/// الشروط والأحكام — نفس website/terms.php
class TermsScreen extends StatelessWidget {
  const TermsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Widget section(String title, List<String> items) => AppCard(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(title, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            for (var i = 0; i < items.length; i++) Padding(padding: const EdgeInsets.only(bottom: 6), child: Text('${i + 1}. ${items[i]}', style: const TextStyle(height: 1.7))),
          ]),
        );
    return Scaffold(
      appBar: AppBar(title: const Text('الشروط والأحكام')),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        section('استخدام الخدمة', const [
          'خدمة خطوة حاج مجانية بالكامل للحجاج والمعتمرين، وتشمل العربة والمتطوع الدفّاع.',
          'يحق لكل حاج حجز عربة واحدة في نفس الوقت.',
          'الخدمة داخل الحرم وساحاته والفنادق ومحطات الحافلات المحيطة. تحدد مكانك وقت الحجز، والمتطوع يجيب لك العربة من أقرب نقطة توزيع.',
          'إذا لم يقبل أي متطوع الطلب خلال 15 دقيقة يُلغى تلقائيًا، وتقدر تطلب من جديد.',
          'تأكد استلام العربة بمسح QR الملصق عليها لما يوصل المتطوع، أو يمسح المتطوع رمزك من تذكرتك.',
          'يجب تسليم العربة خلال 4 ساعات من الاستلام: في مكانك بزر «أبي أسلّم العربة هنا»، أو لأي باب حرم بمسح QR المنطقة وتحديد حالة العربة.',
          'إذا لم تُسلَّم العربة في الوقت المحدد، يتواصل فريق خطوة حاج مع المستخدم على الجوال أو البريد الإلكتروني المسجّل، ولا يمكنه الحجز من جديد حتى إرجاعها.',
          'يلتزم المستخدم بالمحافظة على العربة والإبلاغ عن أي عطل عند الإرجاع.',
        ]),
        section('المتطوعون', const [
          'المتطوع الدفّاع معتمد من إدارة خطوة حاج، ويقدّم المساعدة مجانًا.',
          'يحق للحاج تقييم المتطوع بعد انتهاء الرحلة، وتقديم أي ملاحظة عن طريق الدعم.',
        ]),
        section('خصوصية البيانات', const [
          'نستخدم بياناتك (الاسم، الجوال، البريد، والحالة الصحية إن وُجدت) لتقديم الخدمة والتواصل معك فقط.',
          'تظهر بيانات التواصل والحالة الصحية للمتطوع المعيّن لك ولفريق العمليات فقط.',
          'لا نشارك بياناتك مع أي جهة أخرى.',
        ]),
      ]),
    );
  }
}
