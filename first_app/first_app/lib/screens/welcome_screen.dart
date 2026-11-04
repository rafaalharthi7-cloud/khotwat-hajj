import 'package:flutter/material.dart';
import '../theme.dart';
import 'login_screen.dart';
import 'signup_screen.dart';
import 'cart_booking_screen.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({Key? key}) : super(key: key);

  void _showProjectIdeaDialog(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        height: MediaQuery.of(context).size.height * 0.85,
        padding: const EdgeInsets.all(20),
        decoration: const BoxDecoration(
          color: Color(0xFFFBF8EE),
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(25),
            topRight: Radius.circular(25),
          ),
        ),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 50,
                  height: 5,
                  decoration: BoxDecoration(
                    color: Colors.grey[400],
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              const Row(
                children: [
                  Icon(Icons.lightbulb, color: AppTheme.primaryColor, size: 28),
                  SizedBox(width: 10),
                  Text(
                    'فكرة المشروع',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.primaryColor,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 15),
              const Text(
                'وقت موسم الحج والعمرة، كبار السن وذوي الاحتياجات الخاصة يواجهون صعوبة بلقاء عربة نقل قريبة منهم، وينتظرون وقت طويل بدون ما يعرفون وش العربات المتاحة فعلاً. خطوة حاج مشروع تخرج يتيح للحجاج والمعتمرين معرفة العربات المتاحة الآن، وين أقرب نقطة تجميع، وحجز عربة بخطوات بسيطة – مع إمكانية طلب "دَفّاع" يساعدهم لو احتاجوا مساعدة إضافية.',
                style: TextStyle(fontSize: 15, height: 1.6, color: Colors.black87),
              ),
              const SizedBox(height: 20),
              const Text(
                'أهدافنا',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.primaryColor,
                ),
              ),
              const SizedBox(height: 10),
              _buildBulletPoint('نساعد الحجاج والمعتمرين يحصلون على تجربة أفضل وأسهل خلال رحلتهم، بأقل وقت انتظار.'),
              _buildBulletPoint('نسهّل معرفة العربات المتاحة القريبة ونقاط التجميع بنظرة وحدة على الخريطة.'),
              _buildBulletPoint('ندعم كبار السن وذوي الاحتياجات الخاصة بخيار "دَفّاع" اختياري يقدرونه يطلبونه ويتعرفون عليه بالاسم والصورة.'),
              _buildBulletPoint('نسهّل على مالكي العربات والدَّفّاعين إدارة عرباتهم وطلباتهم بمكان وحد بسيط.'),
              _buildBulletPoint('نساهم – حتى كمشروع طلابي – في دعم توجه بلدنا نحو خدمات رقمية أذكى وأسهل وصولاً للحجاج والمعتمرين، بما ينسجم مع أهداف التنمية والتطوير في وطننا.'),
              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBulletPoint(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('• ', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppTheme.primaryColor)),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(fontSize: 14, height: 1.5, color: Colors.black87),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFBF8EE),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.only(top: 50, bottom: 20, left: 16, right: 16),
              color: AppTheme.primaryColor,
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: const Icon(Icons.mosque, color: AppTheme.primaryColor, size: 24),
                          ),
                          const SizedBox(width: 10),
                          const Text(
                            'خطوةُ حاج',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          ElevatedButton.icon(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(builder: (context) => const SignupScreen()),
                              );
                            },
                            icon: const Icon(Icons.person_add, size: 16),
                            label: const Text('تسجيل'),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppTheme.secondaryColor,
                              foregroundColor: Colors.black,
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                            ),
                          ),
                          const SizedBox(width: 6),
                          OutlinedButton.icon(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(builder: (context) => const LoginScreen()),
                              );
                            },
                            icon: const Icon(Icons.login, size: 16, color: Colors.white),
                            label: const Text('دخول', style: TextStyle(color: Colors.white)),
                            style: OutlinedButton.styleFrom(
                              side: const BorderSide(color: Colors.white),
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                            ),
                          ),
                          const SizedBox(width: 6),
                          OutlinedButton(
                            onPressed: () {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(content: Text('تم تفعيل اللغة الإنجليزية')),
                              );
                            },
                            style: OutlinedButton.styleFrom(
                              side: const BorderSide(color: Colors.white),
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                            ),
                            child: const Text('English 🌐', style: TextStyle(color: Colors.white, fontSize: 12)),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Transform.translate(
              offset: const Offset(0, -20),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.05),
                        blurRadius: 10,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  child: const Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          Column(
                            children: [
                              Text('5', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: AppTheme.secondaryColor)),
                              SizedBox(height: 4),
                              Text('عربة متاحة الآن', style: TextStyle(fontSize: 12, color: Colors.grey)),
                            ],
                          ),
                          Column(
                            children: [
                              Text('8', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: AppTheme.secondaryColor)),
                              SizedBox(height: 4),
                              Text('إجمالي العربات المسجلة', style: TextStyle(fontSize: 12, color: Colors.grey)),
                            ],
                          ),
                        ],
                      ),
                      Divider(height: 24),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          Column(
                            children: [
                              Text('2', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: AppTheme.secondaryColor)),
                              SizedBox(height: 4),
                              Text('نقطة تجميع بمكة', style: TextStyle(fontSize: 12, color: Colors.grey)),
                            ],
                          ),
                          Column(
                            children: [
                              Text('0', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: AppTheme.secondaryColor)),
                              SizedBox(height: 4),
                              Text('مستخدم مسجّل', style: TextStyle(fontSize: 12, color: Colors.grey)),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('◆', style: TextStyle(color: AppTheme.secondaryColor, fontSize: 12)),
                  const SizedBox(width: 8),
                  const Text(
                    'رحلتك مع خطوة حاج',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppTheme.primaryColor),
                  ),
                  const SizedBox(width: 8),
                  const Text('◆', style: TextStyle(color: AppTheme.secondaryColor, fontSize: 12)),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Row(
                children: [
                  Expanded(
                    child: _buildStepCard(
                      '١',
                      'اختر عربتك',
                      'تصفّح العربات المتاحة بالقرب منك وشوف حالتها لحظيًا (متاحة / محجوزة).',
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _buildStepCard(
                      '٢',
                      'أضفها واحجز',
                      'ضيف العربة لسلة الحجز وأكّد الحجز بخطوة وحدة بعد تسجيل الدخول.',
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: _buildStepCard(
                '٣',
                'استلمها من نقطة التجميع',
                'وصل لأقرب نقطة تجميع واستلم عربتك، ومع خيار دَفّاع نسهل عليك الرحلة.',
              ),
            ),
            const SizedBox(height: 24),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('◆', style: TextStyle(color: AppTheme.secondaryColor, fontSize: 12)),
                  const SizedBox(width: 8),
                  const Text(
                    'ليش خطوة حاج؟',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppTheme.primaryColor),
                  ),
                  const SizedBox(width: 8),
                  const Text('◆', style: TextStyle(color: AppTheme.secondaryColor, fontSize: 12)),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: _buildFeatureCard(Icons.accessible, 'عربات لذوي الاحتياجات', 'كل العربات ملك خطوة حاج، تفحصها الشركة قبل ما تنزل للاستخدام، وبعضها متبرّع بها من أفراد أو جهات خيرية.'),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _buildFeatureCard(Icons.directions_walk, 'دَفّاع اختياري', 'ممكن تطلب من يدفع لك العربة إذا احتجت مساعدة إضافية.'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: _buildFeatureCard(Icons.card_giftcard, 'تبرّع بعربة', 'تقدر تبرع بعربة تنقل، وخطوة حاج تفحصها وتديرها بدل عنك بالكامل.'),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _buildFeatureCard(Icons.location_on, 'نقاط تجميع منظمة', 'سلّم واستلم العربة من نقاط محددة وقريبة منك.'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            Center(
              child: ElevatedButton.icon(
                onPressed: () => _showProjectIdeaDialog(context),
                icon: const Icon(Icons.info_outline, color: Colors.white),
                label: const Text('فكرة المشروع', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.primaryColor,
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
              ),
            ),
            const SizedBox(height: 40),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24.0),
              color: AppTheme.primaryColor,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: const Icon(Icons.mosque, color: AppTheme.primaryColor, size: 20),
                      ),
                      const SizedBox(width: 8),
                      const Text(
                        'خطوةُ حاج',
                        style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'هدفنا نساعد الحجاج والمعتمرين يحصلون على تجربة أفضل وأسهل خلال رحلتهم، بأقل وقت انتظار وأكثر راحة.',
                    style: TextStyle(color: Colors.white70, fontSize: 13, height: 1.5),
                  ),
                  const SizedBox(height: 24),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('روابط سريعة', style: TextStyle(color: AppTheme.secondaryColor, fontWeight: FontWeight.bold, fontSize: 15)),
                          const SizedBox(height: 10),
                          _footerLink('الرئيسية', () {}),
                          _footerLink('العربات', () {
                            Navigator.push(context, MaterialPageRoute(builder: (context) => const CartBookingScreen()));
                          }),
                          _footerLink('سلة الحجز', () {
                            Navigator.push(context, MaterialPageRoute(builder: (context) => const CartBookingScreen()));
                          }),
                          _footerLink('الخريطة', () {
                            ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('صفحة الخريطة')));
                          }),
                          _footerLink('فكرة المشروع', () => _showProjectIdeaDialog(context)),
                          _footerLink('التقييمات', () {
                            ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('صفحة التقييمات')));
                          }),
                        ],
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('الحساب', style: TextStyle(color: AppTheme.secondaryColor, fontWeight: FontWeight.bold, fontSize: 15)),
                          const SizedBox(height: 10),
                          _footerLink('دخول', () {
                            Navigator.push(context, MaterialPageRoute(builder: (context) => const LoginScreen()));
                          }),
                          _footerLink('تسجيل', () {
                            Navigator.push(context, MaterialPageRoute(builder: (context) => const SignupScreen()));
                          }),
                        ],
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('تواصل معنا', style: TextStyle(color: AppTheme.secondaryColor, fontWeight: FontWeight.bold, fontSize: 15)),
                          const SizedBox(height: 10),
                          _footerLinkWithIcon(Icons.headset_mic, 'الدعم وخدمة العملاء', () {
                            ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('الاتصال بالدعم الفني')));
                          }),
                          _footerLinkWithIcon(Icons.help_outline, 'الأسئلة الشائعة', () {
                            ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('صفحة الأسئلة الشائعة')));
                          }),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 30),
                  const Divider(color: Colors.white24),
                  const SizedBox(height: 10),
                  const Center(
                    child: Text(
                      '© 2026 خطوة حاج – جميع الحقوق محفوظة',
                      style: TextStyle(color: Colors.white60, fontSize: 12),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _footerLink(String title, VoidCallback onTap) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: InkWell(
        onTap: onTap,
        child: Text(
          title,
          style: const TextStyle(color: Colors.white70, fontSize: 13),
        ),
      ),
    );
  }

  Widget _footerLinkWithIcon(IconData icon, String title, VoidCallback onTap) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: InkWell(
        onTap: onTap,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: Colors.white70, size: 14),
            const SizedBox(width: 6),
            Text(
              title,
              style: const TextStyle(color: Colors.white70, fontSize: 13),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStepCard(String number, String title, String description) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppTheme.secondaryColor.withValues(alpha: 0.3),
              shape: BoxShape.circle,
            ),
            child: Text(number, style: const TextStyle(fontWeight: FontWeight.bold, color: AppTheme.primaryColor)),
          ),
          const SizedBox(height: 10),
          Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppTheme.primaryColor)),
          const SizedBox(height: 6),
          Text(description, style: const TextStyle(fontSize: 12, color: Colors.grey, height: 1.4)),
        ],
      ),
    );
  }

  Widget _buildFeatureCard(IconData icon, String title, String description) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.03),
                blurRadius: 6,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(icon, color: AppTheme.secondaryColor, size: 28),
              const SizedBox(height: 10),
              Text(title, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: AppTheme.primaryColor)),
              const SizedBox(height: 6),
              Text(description, style: const TextStyle(fontSize: 11, color: Colors.grey, height: 1.4)),
            ],
          ),
        ),
      ],
    );
  }
}