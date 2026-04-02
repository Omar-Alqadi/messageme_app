import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:messageme_app/features/chat/controllers/chat_controller.dart';
// تأكد من استيراد ملف الـ MessageBubble الصحيح من مشروعك
import 'package:messageme_app/core/shared/widgets/message_bubble.dart'; 

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  // final MyAppBar _myAppBar = MyAppBar();
  // نستخدم Get.find لأننا قمنا بعمل Get.put في الصفحة السابقة أو في الـ الـ Binding
  final ChatController _controller = Get.put(ChatController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.yellow[800],
        // عرض اسم الشخص الذي تراسله في الأعلى
        title: Text(_controller.receiverName.isEmpty ? "محادثة" : _controller.receiverName),
        centerTitle: true,
      ),
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // 1. عرض الرسائل باستخدام StreamBuilder
            Expanded(
              child: StreamBuilder<QuerySnapshot>(
                stream: _controller.getChatStream(),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  
                  if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                    return const Center(child: Text("لا توجد رسائل بعد.. ابدأ المحادثة!"));
                  }

                  final messages = snapshot.data!.docs.reversed; // عكس القائمة لتظهر أحدث رسالة بالأسفل
                  List<MessageBubble> messageWidgets = [];
                  
                  for (var message in messages) {
                    final messageText = message['text'];
                    final messageSender = message['sender'];
                    // تحديد هل الرسالة لي أم للطرف الآخر
                    final bool isMe = messageSender == _controller.userEmail; 

                    messageWidgets.add(
                      MessageBubble(
                        sender: messageSender,
                        text: messageText,
                        isMe: isMe,
                      ),
                    );
                  }

                  return ListView(
                    reverse: true, // مهم جداً لجعل الـ Scroll يبدأ من الأسفل
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 20),
                    children: messageWidgets,
                  );
                },
              ),
            ),

            // 2. حقل إدخال الرسالة
            Container(
              decoration: const BoxDecoration(
                border: Border(
                  top: BorderSide(color: Colors.orange, width: 2),
                ),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                    child: TextField(
                      controller: _controller.msgController,
                      decoration: const InputDecoration(
                        contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                        hintText: "مراسلة",
                        border: InputBorder.none,
                      ),
                    ),
                  ),
                  TextButton(
                    onPressed: () {
                      _controller.sendMessage();
                    },
                    child: Text(
                      "إرسال",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.blue[800],
                        fontSize: 18,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}