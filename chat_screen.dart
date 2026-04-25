import 'package:flutter/material.dart';
import '../constants.dart';

class ChatScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: Text("المحادثات", style: TextStyle(color: Colors.white)),
          backgroundColor: AppColors.primary,
          bottom: TabBar(
            tabs: [
              Tab(text: "الصيدليات"),
              Tab(text: "المجموعات"),
            ],
            labelColor: Colors.white,
            unselectedLabelColor: Colors.white70,
          ),
        ),
        body: TabBarView(
          children: [
            _buildChatList("صيدلية"),
            _buildChatList("مجموعة"),
          ],
        ),
      ),
    );
  }

  Widget _buildChatList(String type) {
    return ListView.separated(
      itemCount: 10,
      separatorBuilder: (context, index) => Divider(height: 1),
      itemBuilder: (context, index) {
        return ListTile(
          leading: CircleAvatar(
            backgroundColor: AppColors.secondary.withOpacity(0.2),
            child: Icon(type == "صيدلية" ? Icons.local_pharmacy : Icons.group, color: AppColors.secondary),
          ),
          title: Text("$type ${index + 1}"),
          subtitle: Text("آخر رسالة مرسلة هنا..."),
          trailing: Text("12:30 م", style: TextStyle(fontSize: 12, color: Colors.grey)),
          onTap: () {},
        );
      },
    );
  }
}
