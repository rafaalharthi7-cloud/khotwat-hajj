import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../theme.dart';
import 'login_screen.dart';
import 'home_screen.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({Key? key}) : super(key: key);

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  bool isHajRole = true;
  bool hasDisease = false;
  String gender = 'ذكر';
  String? selectedDiseaseType;
  String? selectedBloodGroup;

  // القيم الافتتاحية للدولة والمفتاح
  String selectedCountry = 'المملكة العربية السعودية 🇸🇦';
  String selectedPhoneCode = '+966';

  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController emergencyPhoneController = TextEditingController();

  final List<String> diseaseTypes = ['سكري', 'ضغط الدم', 'أزمة تنفسية', 'أخرى'];
  final List<String> bloodGroups = ['A+', 'A-', 'B+', 'B-', 'AB+', 'AB-', 'O+', 'O-'];

  // قائمة الدول مع الأعلام ومفتاحات الاتصال
  final List<Map<String, String>> countriesList = [
    {'name': 'المملكة العربية السعودية 🇸🇦', 'code': '+966'},
    {'name': 'مصر 🇪🇬', 'code': '+20'},
    {'name': 'الإمارات العربية المتحدة 🇦🇪', 'code': '+971'},
    {'name': 'الكويت 🇰🇼', 'code': '+965'},
    {'name': 'الأردن 🇯🇴', 'code': '+962'},
    {'name': 'البحرين 🇧🇭', 'code': '+973'},
    {'name': 'قطر 🇶🇦', 'code': '+974'},
    {'name': 'عمان 🇴🇲', 'code': '+968'},
  ];

  Future<void> _saveDataPermanently() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('user_name', nameController.text);
    await prefs.setString('user_email', emailController.text);
    await prefs.setString('user_password', passwordController.text);
    await prefs.setString('user_phone', '$selectedPhoneCode ${phoneController.text}');
    await prefs.setString('user_country', selectedCountry);
    if (isHajRole) {
      await prefs.setString('user_emergency', emergencyPhoneController.text);
    }
    await prefs.setBool('is_logged_in', true);
  }

  void _registerAndSave() async {
    if (nameController.text.isEmpty || emailController.text.isEmpty || passwordController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('الرجاء تعبئة الحقول الإجبارية')),
      );
      return;
    }

    await _saveDataPermanently();

    if (!mounted) return;
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const HomeScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppTheme.primaryColor,
        title: const Text('إنشاء حساب جديد', style: TextStyle(color: Colors.white)),
        actions: [
          // أيقونة اختيار اللغة في أعلى الشاشة
          IconButton(
            icon: const Icon(Icons.language, color: Colors.white),
            tooltip: 'تغيير اللغة',
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('تم النقر على زر تغيير اللغة')),
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'انضم إلى خطوة حاج',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: AppTheme.primaryColor),
            ),
            const SizedBox(height: 16),

            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () => setState(() => isHajRole = true),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: isHajRole ? AppTheme.secondaryColor : Colors.white,
                      foregroundColor: Colors.black,
                    ),
                    child: const Text('حاج / معتمر'),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () => setState(() => isHajRole = false),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: !isHajRole ? AppTheme.secondaryColor : Colors.white,
                      foregroundColor: Colors.black,
                    ),
                    child: const Text('دَفّاع / متطوع'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),

            if (!isHajRole) ...[
              const Center(
                child: Text('الصورة الشخصية *', style: TextStyle(fontWeight: FontWeight.bold)),
              ),
              const SizedBox(height: 10),
              Center(
                child: CircleAvatar(
                  radius: 40,
                  backgroundColor: AppTheme.secondaryColor.withValues(alpha: 0.3),
                  child: const Icon(Icons.person, size: 50, color: AppTheme.primaryColor),
                ),
              ),
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  OutlinedButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.camera_alt),
                    label: const Text('التقاط صورة الآن'),
                  ),
                  const SizedBox(width: 10),
                  OutlinedButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.photo_library),
                    label: const Text('من الألبوم'),
                  ),
                ],
              ),
              const SizedBox(height: 20),
            ],

            TextField(
              controller: nameController,
              decoration: InputDecoration(
                labelText: 'الاسم الكامل *',
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: emailController,
              decoration: InputDecoration(
                labelText: 'البريد الإلكتروني *',
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: passwordController,
              obscureText: true,
              decoration: InputDecoration(
                labelText: 'كلمة المرور *',
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              obscureText: true,
              decoration: InputDecoration(
                labelText: 'تأكيد كلمة المرور *',
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
            const SizedBox(height: 16),

            // قائمة اختيار الدولة ومفتاح الهاتف مع الأعلام
            Row(
              children: [
                Container(
                  width: 130,
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton<String>(
                      value: selectedPhoneCode,
                      isExpanded: true,
                      items: countriesList.map((country) {
                        return DropdownMenuItem<String>(
                          value: country['code'],
                          child: Text('${country['code']} (${country['name'].toString().split(' ').last})', style: const TextStyle(fontSize: 13)),
                        );
                      }).toList(),
                      onChanged: (val) {
                        setState(() {
                          selectedPhoneCode = val!;
                        });
                      },
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: TextField(
                    controller: phoneController,
                    decoration: InputDecoration(
                      labelText: 'رقم الجوال *',
                      hintText: '5xxxxxxxx',
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // قائمة اختيار الجنسية مع الأعلام وأسماء الدول
            DropdownButtonFormField<String>(
              value: selectedCountry,
              decoration: InputDecoration(
                labelText: 'الجنسية *',
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
              items: countriesList.map((country) {
                return DropdownMenuItem<String>(
                  value: country['name'],
                  child: Text(country['name']!),
                );
              }).toList(),
              onChanged: (val) {
                setState(() {
                  selectedCountry = val!;
                });
              },
            ),
            const SizedBox(height: 16),

            const Text('الجنس *', style: TextStyle(fontWeight: FontWeight.bold)),
            Row(
              children: [
                Expanded(
                  child: RadioListTile<String>(
                    title: const Text('ذكر'),
                    value: 'ذكر',
                    groupValue: gender,
                    onChanged: (val) => setState(() => gender = val!),
                  ),
                ),
                Expanded(
                  child: RadioListTile<String>(
                    title: const Text('أنثى'),
                    value: 'أنثى',
                    groupValue: gender,
                    onChanged: (val) => setState(() => gender = val!),
                  ),
                ),
              ],
            ),

            if (isHajRole) ...[
              const SizedBox(height: 10),
              const Text('هل لديك مرض؟ *', style: TextStyle(fontWeight: FontWeight.bold)),
              Row(
                children: [
                  Expanded(
                    child: RadioListTile<bool>(
                      title: const Text('نعم'),
                      value: true,
                      groupValue: hasDisease,
                      onChanged: (val) => setState(() => hasDisease = val!),
                    ),
                  ),
                  Expanded(
                    child: RadioListTile<bool>(
                      title: const Text('لا'),
                      value: false,
                      groupValue: hasDisease,
                      onChanged: (val) => setState(() => hasDisease = val!),
                    ),
                  ),
                ],
              ),

              if (hasDisease) ...[
                const SizedBox(height: 10),
                DropdownButtonFormField<String>(
                  value: selectedDiseaseType,
                  decoration: InputDecoration(
                    labelText: 'نوع المرض *',
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  items: diseaseTypes.map((type) {
                    return DropdownMenuItem(value: type, child: Text(type));
                  }).toList(),
                  onChanged: (val) => setState(() => selectedDiseaseType = val),
                ),
                const SizedBox(height: 16),
                TextField(
                  decoration: InputDecoration(
                    labelText: 'حدّد المرض',
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                ),
              ],
            ],

            const SizedBox(height: 16),

            DropdownButtonFormField<String>(
              value: selectedBloodGroup,
              decoration: InputDecoration(
                labelText: 'فصيلة الدم *',
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
              items: bloodGroups.map((group) {
                return DropdownMenuItem(value: group, child: Text(group));
              }).toList(),
              onChanged: (val) => setState(() => selectedBloodGroup = val),
            ),

            if (isHajRole) ...[
              const SizedBox(height: 16),
              TextField(
                controller: emergencyPhoneController,
                decoration: InputDecoration(
                  labelText: 'رقم شخص للطوارئ *',
                  hintText: '5xxxxxxxx',
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                ),
              ),
            ],

            if (!isHajRole) ...[
              const SizedBox(height: 16),
              TextField(
                decoration: InputDecoration(
                  labelText: 'الجهة الخيرية (اختياري، اتركه فارغاً لو متطوع مستقل)',
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                ),
              ),
            ],

            const SizedBox(height: 24),

            ElevatedButton(
              onPressed: _registerAndSave,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.primaryColor,
                minimumSize: const Size(double.infinity, 50),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              child: const Text('تسجيل ودخول', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
            ),
            const SizedBox(height: 12),

            TextButton(
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => const LoginScreen()),
                );
              },
              child: const Text('لديك حساب بالفعل؟ سجل الدخول', style: TextStyle(color: AppTheme.primaryColor)),
            ),
          ],
        ),
      ),
    );
  }
}