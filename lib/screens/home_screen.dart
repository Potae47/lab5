import 'package:flutter/material.dart';
import '../models/user_model.dart';
import 'profile_screen.dart';

class HomeScreen extends StatefulWidget {
  final dynamic user; // รับ User object จากหน้า Login

  const HomeScreen({super.key, this.user});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late User? _user;

  @override
  void initState() {
    super.initState();
    _user = widget.user is User ? widget.user as User : null;
  }

  @override
  Widget build(BuildContext context) {
    final userName = _user?.name ?? 'Guest';
    final userEmail = _user?.email ?? 'No email';
    final userPhone = _user?.phone ?? '';
    final userAddress = _user?.address ?? '';

    return Scaffold(
      appBar: AppBar(
        title: const Text('หน้าหลัก'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        automaticallyImplyLeading: false, // ซ่อนปุ่มย้อนกลับ
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            tooltip: 'แก้ไขโปรไฟล์',
            onPressed: () => _openProfile(context),
          ),
          // ปุ่ม Logout
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => _showLogoutDialog(context),
          ),
        ],
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Avatar
              const CircleAvatar(
                radius: 60,
                backgroundColor: Colors.indigo,
                child: Icon(Icons.person, size: 60, color: Colors.white),
              ),
              const SizedBox(height: 24),

              // แสดงข้อมูล User
              Text(
                'ยินดีต้อนรับ!',
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: 8),

              // Card แสดงข้อมูล
              Card(
                elevation: 4,
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      ListTile(
                        leading: const Icon(Icons.person, color: Colors.indigo),
                        title: const Text('ชื่อ'),
                        subtitle: Text(userName),
                      ),
                      const Divider(),
                      ListTile(
                        leading: const Icon(Icons.email, color: Colors.indigo),
                        title: const Text('อีเมล'),
                        subtitle: Text(userEmail),
                      ),
                      if (userPhone.isNotEmpty) ...[
                        const Divider(),
                        ListTile(
                          leading: const Icon(
                            Icons.phone,
                            color: Colors.indigo,
                          ),
                          title: const Text('เบอร์โทรศัพท์'),
                          subtitle: Text(userPhone),
                        ),
                      ],
                      if (userAddress.isNotEmpty) ...[
                        const Divider(),
                        ListTile(
                          leading: const Icon(Icons.home, color: Colors.indigo),
                          title: const Text('ที่อยู่'),
                          subtitle: Text(userAddress),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 32),

              // ปุ่ม Logout
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: () => _showLogoutDialog(context),
                  icon: const Icon(Icons.logout),
                  label: const Text('ออกจากระบบ'),
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    foregroundColor: Colors.red,
                    side: const BorderSide(color: Colors.red),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _openProfile(BuildContext context) async {
    // เปิดหน้าแก้ไขโปรไฟล์ และรอผลลัพธ์
    final result = await Navigator.push<User?>(
      context,
      MaterialPageRoute(
        builder: (_) => ProfileScreen(
          user: _user ?? User(name: '', email: ''),
        ),
      ),
    );

    if (result != null) {
      setState(() => _user = result);
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('บันทึกข้อมูลเรียบร้อย')));
    }
  }

  // แสดง Dialog ยืนยันการ Logout
  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('ยืนยันการออกจากระบบ'),
        content: const Text('คุณต้องการออกจากระบบใช่หรือไม่?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context), // ปิด Dialog
            child: const Text('ยกเลิก'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context); // ปิด Dialog
              // กลับไปหน้า Login และล้าง stack ทั้งหมด
              Navigator.pushNamedAndRemoveUntil(
                context,
                '/login',
                (route) => false, // ลบทุก route ใน stack
              );
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: const Text('ออกจากระบบ'),
          ),
        ],
      ),
    );
  }
}
