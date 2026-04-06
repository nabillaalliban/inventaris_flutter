import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:inventaris_mobile/app/modules/edit_profile/views/edit_profile_view.dart';

class ProfileView extends StatefulWidget {
  const ProfileView({super.key});

  @override
  State<ProfileView> createState() => _ProfileViewState();
}

class _ProfileViewState extends State<ProfileView> {
  final box = GetStorage();

  static const espresso = Color(0xFF3E2723);
  static const peony = Color(0xFFF4C9D6);
  static const bg = Color(0xFFFDF2F5);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bg,
      body: Column(
        children: [

          // 🔥 HEADER
          Container(
            height: 180,
            width: double.infinity,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [espresso, Color(0xFF5D4037)],
              ),
              borderRadius: BorderRadius.vertical(
                bottom: Radius.circular(40),
              ),
            ),
            child: const Center(
              child: Text(
                "Profile",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),

          // 👤 AVATAR + INFO
          Transform.translate(
            offset: const Offset(0, -50),
            child: Column(
              children: [

                const CircleAvatar(
                  radius: 50,
                  backgroundColor: peony,
                  child: Icon(Icons.person,
                      size: 50, color: espresso),
                ),

                const SizedBox(height: 10),

                // 🔥 NAMA AUTO UPDATE
                Text(
                  box.read('name') ?? "User Piksi",
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: espresso,
                  ),
                ),

                const SizedBox(height: 5),

                const Text(
                  "user@gmail.com",
                  style: TextStyle(color: Colors.black54),
                ),

                const SizedBox(height: 10),

                // 🔥 EDIT PROFILE BUTTON (FIX)
                GestureDetector(
                  onTap: () async {
                    await Get.to(() => const EditProfileView());
                    setState(() {}); // 🔥 penting
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 20, vertical: 8),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: espresso),
                    ),
                    child: const Text(
                      "Edit Profile",
                      style: TextStyle(color: espresso),
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 10),

          // 📋 CONTENT
          Expanded(
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(
                  top: Radius.circular(30),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  const SizedBox(height: 20),

                  const Text(
                    "Content",
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.black54,
                    ),
                  ),

                  const SizedBox(height: 20),

                  _containerMenu(
                    icon: Icons.history,
                    title: "Riwayat Peminjaman",
                    subtitle: "Lihat riwayat peminjaman barang",
                    onTap: () {
                      Get.toNamed('/history');
                    },
                  ),

                  const SizedBox(height: 15),

                  _containerMenu(
                    icon: Icons.logout,
                    title: "Logout",
                    subtitle: "Keluar dari akun",
                    onTap: () {
                      Get.offAllNamed('/auth/login');
                    },
                  ),
                ],
              ),
            ),
          ),

          // 🔻 FOOTER
          Container(
            padding: const EdgeInsets.symmetric(vertical: 12),
            decoration: const BoxDecoration(
              color: espresso,
              borderRadius: BorderRadius.vertical(
                top: Radius.circular(25),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [

                GestureDetector(
                  onTap: () {
                    Get.back();
                  },
                  child: const Icon(Icons.home, color: peony),
                ),

                GestureDetector(
                  onTap: () {
                    Get.toNamed('/history');
                  },
                  child: const Icon(Icons.bar_chart, color: Colors.white54),
                ),

                const Icon(Icons.person, color: Colors.white),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // 🔹 CARD MENU
  Widget _containerMenu({
    required IconData icon,
    required String title,
    required String subtitle,
    VoidCallback? onTap,
  }) {
    return InkWell(
      borderRadius: BorderRadius.circular(20),
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: peony,
              ),
              child: Icon(icon, color: espresso),
            ),
            const SizedBox(width: 15),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title,
                      style: const TextStyle(
                          fontWeight: FontWeight.bold, color: espresso)),
                  const SizedBox(height: 3),
                  Text(subtitle,
                      style: const TextStyle(
                          fontSize: 12, color: Colors.black54)),
                ],
              ),
            ),
            const Icon(Icons.arrow_forward_ios,
                size: 16, color: Colors.black38),
          ],
        ),
      ),
    );
  }
}