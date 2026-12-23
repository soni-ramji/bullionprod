import 'package:flutter/foundation.dart';

class NetworkActivityTracker {
  static final ValueNotifier<int> activeRequestCount = ValueNotifier<int>(0);

  static Future<T> track<T>(Future<T> Function() request) async {
    activeRequestCount.value++;
    try {
      return await request();
    } finally {
      activeRequestCount.value--;
    }
  }
}
