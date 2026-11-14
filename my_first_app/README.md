# خطوة حاج — التطبيق (my_first_app)

تطبيق فلاتر مربوط بنفس قاعدة بيانات الموقع عن طريق `https://khotwat-haj.site.je/api/`.

## التشغيل
```
flutter pub get
flutter run
```
ملف التثبيت: `flutter build apk` ← `build\app\outputs\flutter-apk\app-release.apk`

لتغيير رابط الموقع وقت البناء:
```
flutter run --dart-define=KH_API=https://your-domain/api/
```
