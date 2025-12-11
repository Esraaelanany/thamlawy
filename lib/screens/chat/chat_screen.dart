import 'package:flutter/material.dart';
import '../../constants.dart';
import '../../size_config.dart';
import '../../component/coustom_bottom_nav_bar.dart';
import '../home/splash/components/enums.dart';

class ChatScreen extends StatefulWidget {
  static String routeName = "/chat";

  @override
  _ChatScreenState createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController _messageController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  List<Map<String, dynamic>> _messages = [];
  bool _isTyping = false;

  @override
  void initState() {
    super.initState();
    _addWelcomeMessage();
  }

  void _addWelcomeMessage() {
    _messages.add({
      'text': 'مرحباً! أنا مساعد ثملاوي العقارية. كيف يمكنني مساعدتك اليوم؟',
      'isBot': true,
      'timestamp': DateTime.now(),
    });
  }

  @override
  void dispose() {
    _messageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _sendMessage() {
    if (_messageController.text.trim().isEmpty) return;

    final userMessage = _messageController.text.trim();
    _messageController.clear();

    // إضافة رسالة المستخدم
    setState(() {
      _messages.add({
        'text': userMessage,
        'isBot': false,
        'timestamp': DateTime.now(),
      });
      _isTyping = true;
    });

    _scrollToBottom();

    // محاكاة استجابة البوت
    Future.delayed(Duration(seconds: 1), () {
      _handleBotResponse(userMessage);
    });
  }

  void _handleBotResponse(String userMessage) {
    String botResponse = '';
    final message = userMessage.toLowerCase();

    if (message.contains('مرحبا') || message.contains('السلام') || message.contains('اهلا')) {
      botResponse = 'أهلاً وسهلاً! أنا هنا لمساعدتك في البحث عن العقارات. هل تبحث عن عقار للبيع أم للإيجار؟';
    } else if (message.contains('بيع') || message.contains('شراء')) {
      botResponse = 'رائع! لدينا مجموعة ممتازة من العقارات للبيع. يمكنك تصفح العقارات المتاحة أو البحث عن عقار معين. هل تريد مساعدة في البحث؟';
    } else if (message.contains('ايجار') || message.contains('استئجار')) {
      botResponse = 'ممتاز! لدينا العديد من العقارات للإيجار. يمكنك تصفح العقارات المتاحة أو البحث حسب الموقع والسعر. كيف يمكنني مساعدتك؟';
    } else if (message.contains('سعر') || message.contains('تكلفة') || message.contains('ثمن')) {
      botResponse = 'أسعار العقارات تختلف حسب الموقع والمساحة والنوع. يمكنك تصفح العقارات المتاحة لرؤية الأسعار. هل تريد البحث عن عقار بحد أقصى معين للسعر؟';
    } else if (message.contains('موقع') || message.contains('مكان') || message.contains('منطقة')) {
      botResponse = 'لدينا عقارات في مناطق مختلفة في دبي مثل: دبي مارينا، داون تاون، جميرا، دبي هيلز، وغيرها. في أي منطقة تفضل البحث؟';
    } else if (message.contains('شكر') || message.contains('مشكور')) {
      botResponse = 'العفو! أنا هنا دائماً لمساعدتك. إذا كان لديك أي استفسار آخر، لا تتردد في السؤال.';
    } else if (message.contains('مساعدة') || message.contains('مساعدة') || message.contains('help')) {
      botResponse = 'يمكنني مساعدتك في:\n• البحث عن عقارات للبيع أو الإيجار\n• معلومات عن الأسعار والمواقع\n• تفاصيل العقارات المتاحة\n• أي استفسار آخر\n\nما الذي تريد معرفته؟';
    } else if (message.contains('اتصال') || message.contains('رقم') || message.contains('هاتف')) {
      botResponse = 'يمكنك التواصل معنا على:\n📞 الهاتف: +971 XX XXX XXXX\n📧 البريد الإلكتروني: info@thamlawey.com\n\nأو يمكنك زيارة مكتبنا في دبي.';
    } else {
      botResponse = 'شكراً لرسالتك! يمكنني مساعدتك في البحث عن العقارات، معلومات عن الأسعار، المواقع، أو أي استفسار آخر. كيف يمكنني مساعدتك؟';
    }

    setState(() {
      _isTyping = false;
      _messages.add({
        'text': botResponse,
        'isBot': true,
        'timestamp': DateTime.now(),
      });
    });

    _scrollToBottom();
  }

  void _scrollToBottom() {
    Future.delayed(Duration(milliseconds: 100), () {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            CircleAvatar(
              radius: 18,
              backgroundColor: Colors.white,
              child: Icon(Icons.smart_toy, color: kPrimaryColor, size: 20),
            ),
            SizedBox(width: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'مساعد ثملاوي',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                Text(
                  'متصل الآن',
                  style: TextStyle(fontSize: 12, color: Colors.green[300]),
                ),
              ],
            ),
          ],
        ),
        backgroundColor: kPrimaryColor,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              controller: _scrollController,
              padding: EdgeInsets.all(getProportionateScreenWidth(16)),
              itemCount: _messages.length + (_isTyping ? 1 : 0),
              itemBuilder: (context, index) {
                if (index == _messages.length && _isTyping) {
                  return _buildTypingIndicator();
                }
                return _buildMessageBubble(_messages[index]);
              },
            ),
          ),
          _buildMessageInput(),
        ],
      ),
      bottomNavigationBar: CustomBottomNavBar(selectedMenu: MenuState.message),
    );
  }

  Widget _buildMessageBubble(Map<String, dynamic> message) {
    final isBot = message['isBot'] as bool;
    return Align(
      alignment: isBot ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: EdgeInsets.only(bottom: getProportionateScreenHeight(10)),
        padding: EdgeInsets.symmetric(
          horizontal: getProportionateScreenWidth(16),
          vertical: getProportionateScreenHeight(12),
        ),
        decoration: BoxDecoration(
          color: isBot ? kPrimaryColor : Colors.grey[200],
          borderRadius: BorderRadius.circular(20),
        ),
        constraints: BoxConstraints(
          maxWidth: MediaQuery.of(context).size.width * 0.75,
        ),
        child: Text(
          message['text'] as String,
          style: TextStyle(
            color: isBot ? Colors.white : Colors.black87,
            fontSize: getProportionateScreenWidth(14),
          ),
        ),
      ),
    );
  }

  Widget _buildTypingIndicator() {
    return Align(
      alignment: Alignment.centerRight,
      child: Container(
        margin: EdgeInsets.only(bottom: getProportionateScreenHeight(10)),
        padding: EdgeInsets.all(getProportionateScreenWidth(16)),
        decoration: BoxDecoration(
          color: kPrimaryColor,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              width: 20,
              height: 20,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
              ),
            ),
            SizedBox(width: 8),
            Text(
              'يكتب...',
              style: TextStyle(
                color: Colors.white,
                fontSize: getProportionateScreenWidth(12),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMessageInput() {
    return Container(
      padding: EdgeInsets.all(getProportionateScreenWidth(10)),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            offset: Offset(0, -2),
            blurRadius: 10,
            color: Colors.black.withOpacity(0.1),
          ),
        ],
      ),
      child: SafeArea(
        child: Row(
          children: [
            Expanded(
              child: TextField(
                controller: _messageController,
                decoration: InputDecoration(
                  hintText: 'اكتب رسالتك...',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(25),
                    borderSide: BorderSide(color: Colors.grey[300]!),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(25),
                    borderSide: BorderSide(color: Colors.grey[300]!),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(25),
                    borderSide: BorderSide(color: kPrimaryColor),
                  ),
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: getProportionateScreenWidth(20),
                    vertical: getProportionateScreenHeight(10),
                  ),
                ),
                maxLines: null,
                textInputAction: TextInputAction.send,
                onSubmitted: (_) => _sendMessage(),
              ),
            ),
            SizedBox(width: getProportionateScreenWidth(10)),
            CircleAvatar(
              backgroundColor: kPrimaryColor,
              child: IconButton(
                icon: Icon(Icons.send, color: Colors.white),
                onPressed: _sendMessage,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

