import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:messageme_app/core/shared/widgets/my_appbar.dart';
import 'package:messageme_app/features/chat/views/chat_screen.dart';
import 'package:messageme_app/features/home/views/welcome_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final MyAppBar _myAppBar = MyAppBar();
  
  // متغير لتخزين نص البحث
  String searchQuery = ""; 

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("Chats", style: TextStyle(color: Colors.black)),
        backgroundColor: Colors.yellow[800],
        centerTitle: true,
        elevation: 0,
        actions: [
          _myAppBar.menuButton(
            textOfButton: "Sign Out",
            targetScreen: const WelcomeScreen(),
            icon: Icons.logout,
          ),
        ],
        // إضافة خانة البحث أسفل الـ AppBar
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(60),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
            child: TextField(
              onChanged: (value) {
                setState(() {
                  searchQuery = value.toLowerCase(); // تحديث البحث لحظياً
                });
              },
              decoration: InputDecoration(
                hintText: "Search for users...",
                prefixIcon: const Icon(Icons.search, color: Colors.orange),
                filled: true,
                fillColor: Colors.white,
                contentPadding: const EdgeInsets.all(0),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(25),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
        ),
      ),
      body: _buildUserList(),
    );
  }

  Widget _buildUserList() {
    return StreamBuilder<QuerySnapshot>(
      stream: _firestore.collection('users').snapshots(),
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return const Center(child: Text("حدث خطأ في جلب البيانات"));
        }
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        // منطق الفلترة: تصفية القائمة بناءً على ما يكتبه المستخدم
        var filteredDocs = snapshot.data!.docs.where((doc) {
          var userName = doc['name'].toString().toLowerCase();
          var userEmail = doc['email'].toString();
          
          // البحث بالاسم واستبعاد حسابي الشخصي من القائمة
          return userName.contains(searchQuery) && userEmail != _auth.currentUser!.email;
        }).toList();

        if (filteredDocs.isEmpty) {
          return const Center(child: Text("No users found"));
        }

        return ListView.separated(
          padding: const EdgeInsets.symmetric(vertical: 10),
          itemCount: filteredDocs.length,
          separatorBuilder: (context, index) => const Divider(indent: 80, height: 1),
          itemBuilder: (context, index) => _buildUserListItem(filteredDocs[index]),
        );
      },
    );
  }

  Widget _buildUserListItem(DocumentSnapshot document) {
    Map<String, dynamic> data = document.data()! as Map<String, dynamic>;
    
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      leading: CircleAvatar(
        radius: 28,
        backgroundColor: Colors.orange[100],
        child: Text(
          data['name'][0].toUpperCase(),
          style: TextStyle(color: Colors.orange[900], fontWeight: FontWeight.bold),
        ),
      ),
      title: Text(
        data['name'] ?? "",
        style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 17),
      ),
      subtitle: Text(
        data['email'] ?? "",
        style: TextStyle(color: Colors.grey[600], fontSize: 13),
      ),
      trailing: const Icon(Icons.arrow_forward_ios, size: 14, color: Colors.grey),
      onTap: () => Get.to(
        () => const ChatScreen(), 
        arguments: {
          'receiverEmail': data['email'],
          'receiverName': data['name'],
          'receiverId': data['uid'],
        }
      ),
    );
  }
}