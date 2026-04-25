import 'package:flutter/material.dart';
import '../constants.dart';

class ProfileScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("حسابي", style: TextStyle(color: Colors.white)),
        backgroundColor: AppColors.primary,
      ),
      body: Column(
        children: [
          Container(
            padding: EdgeInsets.all(24),
            color: AppColors.primary.withOpacity(0.05),
            child: Row(
              children: [
                Container(
                  padding: EdgeInsets.all(4),
                  decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: AppColors.primary, width: 2)),
                  child: CircleAvatar(radius: 40, backgroundImage: AssetImage('assets/images/logo.png')),
                ),
                SizedBox(width: 20),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("اسم المستخدم", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                    Text("user@example.com", style: TextStyle(color: AppColors.textSecondary)),
                  ],
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView(
              children: [
                _profileItem(Icons.history, "سجل الأدوية القديمة"),
                _profileItem(Icons.description_outlined, "التقارير الطبية"),
                _profileItem(Icons.notifications_active_outlined, "إعدادات التنبيه"),
                _profileItem(Icons.settings_outlined, "الإعدادات العامة"),
                _profileItem(Icons.help_outline, "مركز المساعدة"),
                _profileItem(Icons.logout, "تسجيل الخروج", color: AppColors.error),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _profileItem(IconData icon, String title, {Color? color}) {
    return ListTile(
      leading: Icon(icon, color: color ?? AppColors.textPrimary),
      title: Text(title, style: TextStyle(color: color ?? AppColors.textPrimary)),
      trailing: Icon(Icons.arrow_forward_ios, size: 16),
      onTap: () {},
    );
  }
}
