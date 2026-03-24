import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ChatController extends GetxController {
  final messageController = TextEditingController();
  final messages = <Map<String, dynamic>>[].obs;

  @override
  void onInit() {
    super.onInit();
    final args = Get.arguments as Map<String, dynamic>?;
    if (args?['productName'] != null) {
      messages.add({
        'text': 'Hi, I\'m interested in "${args!['productName']}". Is it available?',
        'isMe': true,
        'time': DateTime.now().toIso8601String(),
      });
    }
  }

  void sendMessage() {
    final text = messageController.text.trim();
    if (text.isEmpty) return;

    messages.add({
      'text': text,
      'isMe': true,
      'time': DateTime.now().toIso8601String(),
    });

    messageController.clear();

    // Simulate auto-reply
    Future.delayed(const Duration(seconds: 1), () {
      messages.add({
        'text':
            'Thank you for reaching out! Our team will respond shortly. ✨',
        'isMe': false,
        'time': DateTime.now().toIso8601String(),
      });
    });
  }

  @override
  void onClose() {
    messageController.dispose();
    super.onClose();
  }
}
