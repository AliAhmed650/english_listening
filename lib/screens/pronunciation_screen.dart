import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import '../data/words_data.dart';
import '../theme/app_theme.dart';

class PronunciationScreen extends StatefulWidget {
  const PronunciationScreen({super.key});

  @override
  State<PronunciationScreen> createState() => _PronunciationScreenState();
}

class _PronunciationScreenState extends State<PronunciationScreen> {
  final FlutterTts _tts = FlutterTts();

  @override
  void initState() {
    super.initState();
    _tts.setLanguage('en-US');
    _tts.setSpeechRate(0.4);
  }

  Future<void> _speak(String text) async {
    await _tts.stop();
    await _tts.speak(text);
  }

  @override
  void dispose() {
    _tts.stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('نطق الكلمات الشائعة')),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: kCommonWords.length,
        separatorBuilder: (_, __) => const SizedBox(height: 10),
        itemBuilder: (context, index) {
          final w = kCommonWords[index];
          return Material(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(14),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          w.word,
                          style: const TextStyle(
                              fontSize: 17, fontWeight: FontWeight.bold),
                          textDirection: TextDirection.ltr,
                        ),
                        const SizedBox(height: 2),
                        Text(w.meaningAr,
                            style: const TextStyle(
                                fontSize: 13, color: AppColors.textSecondary)),
                        const SizedBox(height: 4),
                        Text(
                          w.exampleSentence,
                          style: const TextStyle(
                              fontSize: 12,
                              fontStyle: FontStyle.italic,
                              color: AppColors.textSecondary),
                          textDirection: TextDirection.ltr,
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.volume_up_rounded,
                        color: AppColors.primary),
                    onPressed: () => _speak(w.word),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
