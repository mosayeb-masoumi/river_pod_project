
import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final timerProvider = NotifierProvider<TimerNotifier , int>(TimerNotifier.new);

class TimerNotifier extends Notifier<int> {
  Timer? _timer;
  @override
  int build() {

    ref.onDispose((){
      _timer?.cancel();
    });
    return 10;
  }

  void startTimer() {
    // اگر قبلاً تایمر در حال اجراست، اول قبلی را متوقف کن
    _timer?.cancel();
    state = 10;

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (state > 0) {
        state--;
      } else {
        timer.cancel();
      }
    });
  }

  void resetTimer() {
    _timer?.cancel();
    state = 10;
  }

}