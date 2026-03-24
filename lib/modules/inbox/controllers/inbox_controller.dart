import 'package:get/get.dart';

class InboxController extends GetxController {
  final messages = <Map<String, dynamic>>[].obs;
  final isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    _loadMessages();
  }

  void _loadMessages() {
    messages.value = [
      {
        'id': '1',
        'brandName': 'Circul.Vibe',
        'lastMessage': 'Welcome to Circul.Vibe! Start exploring premium brands.',
        'time': '2m ago',
        'unread': true,
        'avatar': 'CV',
      },
      {
        'id': '2',
        'brandName': 'Khaadi',
        'lastMessage': 'Your enquiry has been noted. We\'ll get back to you shortly.',
        'time': '1h ago',
        'unread': false,
        'avatar': 'K',
      },
      {
        'id': '3',
        'brandName': 'Sapphire',
        'lastMessage': 'New collection is now live! Check it out.',
        'time': '3h ago',
        'unread': true,
        'avatar': 'S',
      },
    ];
  }
}
