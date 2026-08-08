import 'package:flutter_riverpod/flutter_riverpod.dart';

class HomeCounter extends Notifier<int> {
  @override
  int build() {
    return 0;
  }

  void increment() {
    state++;
  }

  void decrement() {
    state--;
  }
}

final homeCounterProvider =
    NotifierProvider<HomeCounter, int>(HomeCounter.new);