import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import '../models/story.dart';
import '../theme/app_theme.dart';

class StoryPlayerScreen extends StatefulWidget {
  final Story story;
  const StoryPlayerScreen({super.key, required this.story});

  @override
  State<StoryPlayerScreen> createState() => _StoryPlayerScreenState();
}

class _StoryPlayerScreenState extends State<StoryPlayerScreen> {
  final FlutterTts _tts = FlutterTts();
  bool _isPlaying = false;
  double _speechRate = 0.45; // سرعة مناسبة للمتعلمين

  @override
  void initState() {
    super.initState();
    _setup();
  }

  Future<void> _setup() async {
    await _tts.setLanguage('en-US');
    await _tts.setSpeechRate(_speechRate);
    await _tts.setPitch(1.0);
    _tts.setCompletionHandler(() {
      if (mounted) setState(() => _isPlaying = false);
    });
  }

  Future<void> _togglePlay() async {
    if (_isPlaying) {
      await _tts.stop();
      setState(() => _isPlaying = false);
    } else {
      setState(() => _isPlaying = true);
      await _tts.speak(widget.story.text);
    }
  }

  Future<void> _updateRate(double value) async {
    setState(() => _speechRate = value);
    await _tts.setSpeechRate(value);
  }

  @override
  void dispose() {
    _tts.stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.story.title)),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Chip(
                    label: Text(widget.story.level.labelAr),
                    backgroundColor: AppColors.card,
                  ),
                  const SizedBox(width: 8),
                  Chip(
                    label: Text('${widget.story.wordCount} كلمة'),
                    backgroundColor: AppColors.card,
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Expanded(
                child: SingleChildScrollView(
                  child: Text(
                    widget.story.text,
                    style: const TextStyle(fontSize: 17, height: 1.7),
                    textDirection: TextDirection.ltr,
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  const Icon(Icons.speed_rounded,
                      color: AppColors.textSecondary, size: 20),
                  Expanded(
                    child: Slider(
                      value: _speechRate,
                      min: 0.25,
                      max: 0.8,
                      activeColor: AppColors.primary,
                      onChanged: _updateRate,
                    ),
                  ),
                ],
              ),
              Center(
                child: Container(
                  width: 72,
                  height: 72,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.primary,
                  ),
                  child: IconButton(
                    icon: Icon(
                      _isPlaying
                          ? Icons.stop_rounded
                          : Icons.play_arrow_rounded,
                      color: Colors.white,
                      size: 36,
                    ),
                    onPressed: _togglePlay,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
