import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ChatController extends GetxController {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final TextEditingController msgController = TextEditingController();

  String chatRoomId = "";
  String receiverEmail = "";
  String receiverName = "";

  @override
  void onInit() {
    super.onInit();
    var data = Get.arguments;
    if (data != null) {
      // تعديل المسميات لتطابق ما يتم إرساله من الـ HomeScreen
      receiverEmail = data['receiverEmail'] ?? ""; 
      receiverName = data['receiverName'] ?? "";

      String? myEmail = _auth.currentUser?.email;
      if (myEmail != null && receiverEmail.isNotEmpty) {
        List<String> emails = [myEmail, receiverEmail];
        emails.sort();
        chatRoomId = emails.join("_"); // يفضل استخدام _ بدلاً من " And " لتجنب مشاكل المسارات
      }
    }
  }

  String? get userEmail => _auth.currentUser?.email;

  void sendMessage() async {
    if (msgController.text.trim().isNotEmpty && chatRoomId.isNotEmpty) {
      String text = msgController.text;
      msgController.clear();
      
      // تأكد أن اسم المجموعة هنا 'chats' (صغير) ليطابق دالة الـ Stream
      await _firestore
          .collection('chats') 
          .doc(chatRoomId)
          .collection('messages')
          .add({
            'text': text,
            'sender': userEmail,
            'receiver': receiverEmail,
            'type': 'text',
            'time': FieldValue.serverTimestamp(),
          });
    }
  }

  Stream<QuerySnapshot> getChatStream() {
    return _firestore
        .collection('chats')
        .doc(chatRoomId)
        .collection('messages')
        .orderBy('time', descending: false)
        .snapshots();
  }
}