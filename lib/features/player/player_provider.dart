import 'dart:async';
import 'package:audioplayers/audioplayers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/models/ambience.dart';

class SessionState {
  final Ambience? ambience;
  final bool isPlaying;
  final Duration elapsed;
  final Duration total;

  SessionState({
    this.ambience,
    this.isPlaying = false,
    this.elapsed = Duration.zero,
    required this.total,
  });

  SessionState copyWith({
    Ambience? ambience,
    bool? isPlaying,
    Duration? elapsed,
    Duration? total,
  }) {
    return SessionState(
      ambience: ambience ?? this.ambience,
      isPlaying: isPlaying ?? this.isPlaying,
      elapsed: elapsed ?? this.elapsed,
      total: total ?? this.total,
    );
  }
}

class SessionController extends StateNotifier<SessionState> {
  final AudioPlayer _audioPlayer = AudioPlayer();
  Timer? _timer;

  SessionController() : super(SessionState(total: Duration.zero)) {
    _audioPlayer.setReleaseMode(ReleaseMode.loop);
  }

  Future<void> startSession(Ambience ambience) async {
    state = SessionState(
      ambience: ambience,
      isPlaying: true,
      elapsed: Duration.zero,
      total: Duration(seconds: ambience.duration),
    );

    await _audioPlayer.play(AssetSource('audio/${ambience.audioFile}'));
    _startTimer();
  }

  void _startTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (state.elapsed >= state.total) {
        endSession();
        return;
      }
      state = state.copyWith(elapsed: state.elapsed + const Duration(seconds: 1));
    });
  }

  Future<void> togglePlayPause() async {
    if (state.isPlaying) {
      await _audioPlayer.pause();
      _timer?.cancel();
    } else {
      await _audioPlayer.resume();
      _startTimer();
    }
    state = state.copyWith(isPlaying: !state.isPlaying);
  }

  Future<void> seek(Duration position) async {
    state = state.copyWith(elapsed: position);
  }

  Future<void> endSession() async {
    _timer?.cancel();
    await _audioPlayer.stop();
    state = SessionState(total: Duration.zero);
  }

  @override
  void dispose() {
    _timer?.cancel();
    _audioPlayer.dispose();
    super.dispose();
  }
}

final sessionControllerProvider = StateNotifierProvider<SessionController, SessionState>((ref) {
  return SessionController();
});

final activeSessionProvider = Provider<Ambience?>((ref) {
  return ref.watch(sessionControllerProvider).ambience;
});
