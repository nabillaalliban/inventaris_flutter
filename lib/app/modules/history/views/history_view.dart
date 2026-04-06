import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:inventaris_mobile/app/modules/home/views/home_view.dart';
import 'package:inventaris_mobile/app/modules/profile/views/profile_view.dart';

class HistoryView extends StatelessWidget {
  const HistoryView({super.key});

  static const espresso = Color(0xFF3E2723);
  static const peony = Color(0xFFF4C9D6);
  static const bg = Color(0xFFFDF2F5);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bg,

      appBar: AppBar(
        title: const Text("Riwayat Aktivitas"),
        backgroundColor: const Color.fromARGB(255, 255, 255, 255),
      ),

      body: Column(
        children: [

          // 🔥 HEADER INFO
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            color: peony.withOpacity(0.4),
            child: const Text(
              "Daftar aktivitas peminjaman & barang",
              style: TextStyle(color: espresso),
            ),
          ),

          // 📋 LIST HISTORY
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: const [

                HistoryCard(
                  icon: Icons.arrow_upward,
                  color: Colors.green,
                  title: "Laptop dipinjam",
                  date: "10 Feb 2026",
                ),

                HistoryCard(
                  icon: Icons.arrow_downward,
                  color: Colors.red,
                  title: "Mouse dikembalikan",
                  date: "09 Feb 2026",
                ),

                HistoryCard(
                  icon: Icons.inventory,
                  color: Colors.blue,
                  title: "Barang baru masuk",
                  date: "08 Feb 2026",
                ),

                HistoryCard(
                  icon: Icons.qr_code_scanner,
                  color: Colors.orange,
                  title: "Scan QR berhasil",
                  date: "07 Feb 2026",
                ),
              ],
            ),
          ),
        ],
      ),

      // 🔻 FOOTER NAVIGATION
      bottomNavigationBar: Container(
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

            // 🏠 DASHBOARD
            GestureDetector(
              onTap: () {
                Get.offAll(() => const HomeView());
              },
              child: const Icon(Icons.home, color: peony),
            ),

            // 📊 HISTORY (ACTIVE)
            const Icon(Icons.bar_chart, color: Colors.white),

            // 👤 PROFILE
            GestureDetector(
              onTap: () {
                Get.to(() => const ProfileView());
              },
              child: const Icon(Icons.person, color: Colors.white54),
            ),
          ],
        ),
      ),
    );
  }
}

// 🔥 CARD CUSTOM
class HistoryCard extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String title;
  final String date;

  const HistoryCard({
    super.key,
    required this.icon,
    required this.color,
    required this.title,
    required this.date,
  });

  static const espresso = Color(0xFF3E2723);
  static const peony = Color(0xFFF4C9D6);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
          )
        ],
      ),
      child: Row(
        children: [

          // 🔵 ICON BULAT
          Container(
            padding: const EdgeInsets.all(12),
            decoration: const BoxDecoration(
              color: peony,
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: espresso),
          ),

          const SizedBox(width: 15),

          // 📝 TEXT
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    color: espresso,
                  ),
                ),

                const SizedBox(height: 5),

                Text(
                  date,
                  style: const TextStyle(
                    color: Colors.black54,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),

          const Icon(
            Icons.arrow_forward_ios,
            size: 14,
            color: Colors.black38,
          ),
        ],
      ),
    );
  }
}