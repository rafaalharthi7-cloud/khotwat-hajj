import 'package:flutter/material.dart' hide Text;
import 'package:geolocator/geolocator.dart';
import 'package:speech_to_text/speech_to_text.dart';

import '../a11y.dart';
import '../api.dart';
import '../theme.dart';
import '../widgets/common.dart';
import 'ticket_screen.dart';
import '../i18n.dart';

/// المساعد الصوتي (ذكاء اصطناعي) — نفس assistant.php في الموقع
/// الكلام يتحوّل لنص في الجوال (speech_to_text)، والسيرفر يفهم الطلب (api/assistant.php)، والرد ينقرأ بصوت.
class AssistantScreen extends StatefulWidget {
  const AssistantScreen({super.key});
  @override
  State<AssistantScreen> createState() => _AssistantScreenState();
}

class _Msg {
  final String text;
  final bool me;
  _Msg(this.text, this.me);
}

class _AssistantScreenState extends State<AssistantScreen> {
  final _stt = SpeechToText();
  final _input = TextEditingController();
  final _scroll = ScrollController();
  final List<_Msg> msgs = [];
  bool sttReady = false, listening = false, busy = false;
  Map<String, dynamic>? pending; // إجراء ينتظر التأكيد (حجز / إلغاء / تسليم)
  // الحجز خطوة بخطوة: مع دفّاع أو بدون ← موقعي أو أقرب باب ← تأكيد
  List<Map<String, dynamic>> choices = [];
  String step = '';
  Map<String, dynamic> ctx = {};
  Position? pos;

  static final _yes = RegExp(r'^(نعم|ايوه|إيوه|ايه|إيه|اي|أكد|اكد|تمام|موافق|yes|yeah|ok|okay|confirm|sure)', caseSensitive: false);
  static final _no = RegExp(r'^(لا|لأ|الغ|ألغ|كنسل|no|cancel)', caseSensitive: false);

  @override
  void initState() {
    super.initState();
    _initStt();
    _locate();
    msgs.add(_Msg(tr('أهلًا بك، كيف أقدر أساعدك؟'), false));
  }

  Future<void> _initStt() async {
    try {
      final ok = await _stt.initialize(
        onStatus: (s) {
          if (mounted && (s == 'done' || s == 'notListening')) setState(() => listening = false);
        },
        onError: (_) {
          if (mounted) setState(() => listening = false);
        },
      );
      if (mounted) setState(() => sttReady = ok);
    } catch (_) {}
  }

  Future<void> _locate() async {
    try {
      var p = await Geolocator.checkPermission();
      if (p == LocationPermission.denied) p = await Geolocator.requestPermission();
      if (p == LocationPermission.denied || p == LocationPermission.deniedForever) return;
      pos = await Geolocator.getCurrentPosition(locationSettings: const LocationSettings(timeLimit: Duration(seconds: 10)));
    } catch (_) {}
  }

  Future<void> _listen() async {
    if (!sttReady) {
      showMsg(context, 'التحدث غير متاح في هذا الجوال، اكتب طلبك.', error: true);
      return;
    }
    if (listening) {
      await _stt.stop();
      return;
    }
    await AppA11y.I.stop();
    setState(() => listening = true);
    await _stt.listen(
      listenOptions: SpeechListenOptions(localeId: L.I.en ? 'en_US' : 'ar_SA', listenFor: const Duration(seconds: 12), pauseFor: const Duration(seconds: 3)),
      onResult: (r) {
        if (r.finalResult) {
          setState(() => listening = false);
          _handle(r.recognizedWords);
        }
      },
    );
  }

  void _add(String t, bool me) {
    setState(() => msgs.add(_Msg(t, me)));
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scroll.hasClients) _scroll.animateTo(_scroll.position.maxScrollExtent, duration: const Duration(milliseconds: 250), curve: Curves.easeOut);
    });
  }

  Future<void> _handle(String text) async {
    text = text.trim();
    if (text.isEmpty) return;
    _add(text, true);
    if (pending != null && _yes.hasMatch(text)) return _confirm();
    if (pending != null && _no.hasMatch(text)) {
      setState(() {
        pending = null;
        choices = [];
        step = '';
      });
      _reply(tr('تمام، ما سويت شي.'));
      return;
    }
    final gps = RegExp(r'(موقعي|مكاني|اقرب|أقرب|here|nearest|my location)', caseSensitive: false).hasMatch(text);
    setState(() => choices = []);
    await _send(text: text, needLoc: gps);
  }

  Future<void> _pick(Map<String, dynamic> c) async {
    if (busy) return;
    _add((c['label'] ?? '').toString(), true);
    setState(() => choices = []);
    final a = c['action'] is Map ? Map<String, dynamic>.from(c['action']) : <String, dynamic>{};
    await _send(confirm: a, needLoc: c['gps'] == true || a['use_gps'] == true);
  }

  Future<void> _confirm() async {
    final a = pending;
    setState(() => pending = null);
    if (a != null) await _send(confirm: a, needLoc: a['use_gps'] == true);
  }

  void _reply(String t) {
    _add(t, false);
    AppA11y.I.speak(t);
  }

  Future<void> _send({String? text, Map<String, dynamic>? confirm, bool needLoc = false}) async {
    setState(() => busy = true);
    try {
      if (needLoc) await _locate();
      final r = await Api.I.assistant(
        text: text,
        confirm: confirm,
        lat: pos?.latitude,
        lng: pos?.longitude,
        step: text != null && step.isNotEmpty ? step : null,
        ctx: text != null && step.isNotEmpty ? ctx : null,
      );
      if (!mounted) return;
      setState(() {
        pending = r['action'] is Map ? Map<String, dynamic>.from(r['action']) : null;
        step = (r['step'] ?? '').toString();
        ctx = r['ctx'] is Map ? Map<String, dynamic>.from(r['ctx']) : {};
        choices = pending == null && r['choices'] is List
            ? [
                for (final c in r['choices'])
                  if (c is Map) Map<String, dynamic>.from(c),
              ]
            : [];
      });
      _reply((r['reply'] ?? '').toString());
      final open = r['open'];
      if (open == 'ticket' && r['done'] == true) {
        await Future.delayed(const Duration(seconds: 2));
        if (mounted) Navigator.push(context, MaterialPageRoute(builder: (_) => const TicketScreen()));
      }
    } on ApiException catch (e) {
      if (mounted) _reply(e.message);
    } finally {
      if (mounted) setState(() => busy = false);
    }
  }

  @override
  void dispose() {
    _stt.cancel();
    AppA11y.I.stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('المساعد الصوتي'),
            const SizedBox(width: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
              decoration: BoxDecoration(color: AppTheme.secondaryColor, borderRadius: BorderRadius.circular(20)),
              child: const Text('تجريبي', style: TextStyle(fontSize: 11, color: Colors.white)),
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              controller: _scroll,
              padding: const EdgeInsets.all(16),
              itemCount: msgs.length,
              itemBuilder: (c, i) {
                final m = msgs[i];
                return Align(
                  alignment: m.me ? AlignmentDirectional.centerEnd : AlignmentDirectional.centerStart,
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 8),
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                    constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width * 0.8),
                    decoration: BoxDecoration(color: m.me ? AppTheme.soft : AppTheme.primaryColor, borderRadius: BorderRadius.circular(16)),
                    child: Text(m.text, style: TextStyle(color: m.me ? AppTheme.text : Colors.white, height: 1.5)),
                  ),
                );
              },
            ),
          ),
          if (pending != null)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  Expanded(
                    child: CustomButton(text: 'تأكيد', icon: Icons.check, onPressed: _confirm),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: CustomButton(text: 'لا', outlined: true, onPressed: () => setState(() => pending = null)),
                  ),
                ],
              ),
            ),
          if (pending == null && choices.isNotEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final c in choices)
                    SizedBox(
                      width: c['gps'] == true ? double.infinity : (MediaQuery.of(context).size.width - 40) / 2,
                      child: c['gps'] == true
                          ? CustomButton(text: (c['label'] ?? '').toString(), icon: Icons.my_location, onPressed: busy ? null : () => _pick(c))
                          : CustomButton(text: (c['label'] ?? '').toString(), outlined: true, onPressed: busy ? null : () => _pick(c)),
                    ),
                ],
              ),
            ),
          Padding(
            padding: const EdgeInsets.only(top: 6),
            child: const Text('تجريبي وقد يخطئ، راجع الطلب قبل التأكيد', style: TextStyle(fontSize: 12, color: AppTheme.muted)),
          ),
          SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(12, 8, 12, 12),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _input,
                      textInputAction: TextInputAction.send,
                      decoration: InputDecoration(hintText: tr('اكتب هنا… مثل: احجز عربة'), isDense: true),
                      onSubmitted: (v) {
                        _input.clear();
                        _handle(v);
                      },
                    ),
                  ),
                  const SizedBox(width: 10),
                  Semantics(
                    button: true,
                    label: tr(listening ? 'إيقاف الاستماع' : 'تحدث'),
                    child: GestureDetector(
                      onTap: busy ? null : _listen,
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        width: 62,
                        height: 62,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: listening ? AppTheme.red : AppTheme.primaryColor,
                          boxShadow: [
                            BoxShadow(color: (listening ? AppTheme.red : AppTheme.primaryColor).withValues(alpha: 0.35), blurRadius: listening ? 18 : 8),
                          ],
                        ),
                        child: busy
                            ? const Padding(
                                padding: EdgeInsets.all(18),
                                child: CircularProgressIndicator(strokeWidth: 2.5, color: Colors.white),
                              )
                            : Icon(listening ? Icons.stop : Icons.mic, color: Colors.white, size: 30),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
