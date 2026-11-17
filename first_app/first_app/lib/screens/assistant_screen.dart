import 'package:flutter/material.dart' hide Text;
import 'package:geolocator/geolocator.dart';
import 'package:speech_to_text/speech_to_text.dart';

import '../a11y.dart';
import '../api.dart';
import '../theme.dart';
import '../widgets/common.dart';
import 'ticket_screen.dart';
import 'verify_screen.dart';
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
  Position? pos;

  static final _yes = RegExp(r'^(نعم|ايوه|إيوه|ايه|إيه|اي|أكد|اكد|تمام|موافق|yes|yeah|ok|okay|confirm|sure)', caseSensitive: false);
  static final _no = RegExp(r'^(لا|لأ|الغ|ألغ|كنسل|no|cancel)', caseSensitive: false);

  @override
  void initState() {
    super.initState();
    _initStt();
    _locate();
    msgs.add(_Msg(tr('أهلًا بك. قل مثلًا: «احجز عربة من باب الملك فهد مع متطوع»، أو «فندقي في العزيزية، وين أنزل من الباص؟».'), false));
    msgs.add(_Msg(tr('المساعد تجريبي وقد يخطئ في الفهم، فراجع الطلب قبل التأكيد.'), false));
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
      setState(() => pending = null);
      _reply(tr('تمام، ما سويت شي.'));
      return;
    }
    await _send(text: text);
  }

  Future<void> _confirm() async {
    final a = pending;
    setState(() => pending = null);
    if (a != null) await _send(confirm: a);
  }

  void _reply(String t) {
    _add(t, false);
    AppA11y.I.speak(t);
  }

  Future<void> _send({String? text, Map<String, dynamic>? confirm}) async {
    setState(() => busy = true);
    try {
      final r = await Api.I.assistant(text: text, confirm: confirm, lat: pos?.latitude, lng: pos?.longitude);
      if (!mounted) return;
      setState(() => pending = r['action'] is Map ? Map<String, dynamic>.from(r['action']) : null);
      _reply((r['reply'] ?? '').toString());
      final open = r['open'];
      if (open == 'ticket' && r['done'] == true) {
        await Future.delayed(const Duration(seconds: 2));
        if (mounted) Navigator.push(context, MaterialPageRoute(builder: (_) => const TicketScreen()));
      } else if (open == 'verify') {
        await Future.delayed(const Duration(seconds: 3));
        if (mounted) Navigator.push(context, MaterialPageRoute(builder: (_) => const VerifyScreen()));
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
    const examples = ['احجز عربة من أقرب باب مع متطوع', 'فندقي في العزيزية، وين أنزل من الباص؟', 'وين حجزي؟', 'أبي أسلّم العربة'];
    return Scaffold(
      appBar: AppBar(
        title: Row(mainAxisSize: MainAxisSize.min, children: [
          const Text('المساعد الصوتي'),
          const SizedBox(width: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
            decoration: BoxDecoration(color: AppTheme.secondaryColor, borderRadius: BorderRadius.circular(20)),
            child: const Text('تجريبي', style: TextStyle(fontSize: 11, color: Colors.white)),
          ),
        ]),
      ),
      body: Column(children: [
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
            child: Row(children: [
              Expanded(child: CustomButton(text: 'تأكيد', icon: Icons.check, onPressed: _confirm)),
              const SizedBox(width: 10),
              Expanded(child: CustomButton(text: 'إلغاء', outlined: true, onPressed: () => setState(() => pending = null))),
            ]),
          ),
        SizedBox(
          height: 46,
          child: ListView(scrollDirection: Axis.horizontal, padding: const EdgeInsetsDirectional.only(start: 64, end: 12), children: [
            for (final e in examples)
              Padding(padding: const EdgeInsets.symmetric(horizontal: 4), child: ActionChip(label: Text(e), onPressed: busy ? null : () => _handle(tr(e)))),
          ]),
        ),
        SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(12, 8, 12, 12),
            child: Row(children: [
              Expanded(
                child: TextField(
                  controller: _input,
                  textInputAction: TextInputAction.send,
                  decoration: InputDecoration(hintText: tr('اكتب طلبك…'), isDense: true),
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
                      boxShadow: [BoxShadow(color: (listening ? AppTheme.red : AppTheme.primaryColor).withValues(alpha: 0.35), blurRadius: listening ? 18 : 8)],
                    ),
                    child: busy
                        ? const Padding(padding: EdgeInsets.all(18), child: CircularProgressIndicator(strokeWidth: 2.5, color: Colors.white))
                        : Icon(listening ? Icons.stop : Icons.mic, color: Colors.white, size: 30),
                  ),
                ),
              ),
            ]),
          ),
        ),
      ]),
    );
  }
}
