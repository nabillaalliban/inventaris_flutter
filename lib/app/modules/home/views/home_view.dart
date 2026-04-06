import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:inventaris_mobile/app/modules/profile/views/profile_view.dart';
import 'package:inventaris_mobile/app/modules/history/views/history_view.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  static const espresso = Color(0xFF3E2723);
  static const peony = Color(0xFFF4C9D6);
  static const bg = Color(0xFFFDF2F5);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bg,
      body: SafeArea(
        child: Column(
          children: [

            // 🔥 HEADER
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Color(0xFF3E2723),
                    Color(0xFF5D4037),
                  ],
                ),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(40),
                  bottomRight: Radius.circular(40),
                ),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 10),
                  Text(
                    "Dashboard Inventaris",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(height: 5),
                  Text(
                    "Kelola data inventaris dengan mudah",
                    style: TextStyle(color: Colors.white70),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // 📦 CONTENT + SCROLL
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  children: [

                    // 🧩 MENU
                    Row(
                      children: [
                        Expanded(
                          child: _menuCard(
                            icon: Icons.inventory,
                            title: "Barang",
                            onTap: () {
                              Get.snackbar("Menu", "Barang diklik");
                            },
                          ),
                        ),
                        const SizedBox(width: 15),
                        Expanded(
                          child: _menuCard(
                            icon: Icons.qr_code_scanner,
                            title: "Peminjaman",
                            onTap: () {
                              Get.snackbar("Menu", "Peminjaman diklik");
                            },
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 15),

                    _menuCardWide(
                      icon: Icons.history,
                      title: "Riwayat",
                      onTap: () {
                        Get.to(() => const HistoryView());
                      },
                    ),

                    const SizedBox(height: 20),

                    // 📊 STATISTIK card
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  Expanded(child: _statCard("Total", "120")),
                  const SizedBox(width: 10),
                  Expanded(child: _statCard("Dipinjam", "15")),
                  const SizedBox(width: 10),
                  Expanded(child: _statCard("Kembali", "105")),
                ],
              ),
            ),

            const SizedBox(height: 20),

                    const SizedBox(height: 25),

                    // 📈 GRAFIK
                    Container(
                      height: 250,
                      padding: const EdgeInsets.all(15),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: LineChart(_chartData()),
                    ),

                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),

            // 🔻 BOTTOM NAV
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

                  const Icon(Icons.home, color: peony),

                  GestureDetector(
                    onTap: () {
                      Get.to(() => const HistoryView());
                    },
                    child: const Icon(Icons.bar_chart, color: Colors.white54),
                  ),

                  GestureDetector(
                    onTap: () {
                      Get.to(() => const ProfileView());
                    },
                    child: const Icon(Icons.person, color: Colors.white),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // 🔹 STAT CARD
  Widget _statCard(String title, String value) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: peony,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        children: [
          Text(
            value,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 18,
              color: espresso,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 12,
              color: espresso,
            ),
          ),
        ],
      ),
    );
  }

  // 🔹 MENU CARD
  Widget _menuCard({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return InkWell(
      borderRadius: BorderRadius.circular(25),
      onTap: onTap,
      child: Container(
        height: 140,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(25),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
            )
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            Container(
              padding: const EdgeInsets.all(18),
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: peony,
              ),
              child: const Icon(Icons.circle, color: Colors.transparent),
            ),

            Transform.translate(
              offset: const Offset(0, -40),
              child: Icon(icon, color: espresso, size: 30),
            ),

            const SizedBox(height: 5),

            Text(
              title,
              style: const TextStyle(
                color: espresso,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // 🔹 CARD PANJANG
  Widget _menuCardWide({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return InkWell(
      borderRadius: BorderRadius.circular(25),
      onTap: onTap,
      child: Container(
        height: 100,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(25),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
            )
          ],
        ),
        child: Row(
          children: [

            Container(
              padding: const EdgeInsets.all(14),
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: peony,
              ),
              child: Icon(icon, color: espresso),
            ),

            const SizedBox(width: 20),

            Text(
              title,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: espresso,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // 🔹 CHART DATA
  LineChartData _chartData() {
    return LineChartData(
      gridData: FlGridData(show: true),
      titlesData: FlTitlesData(show: true),
      borderData: FlBorderData(show: false),
      lineBarsData: [
        LineChartBarData(
          spots: [
            FlSpot(0, 5),
            FlSpot(1, 6),
            FlSpot(2, 7),
            FlSpot(3, 10),
            FlSpot(4, 8),
            FlSpot(5, 12),
            FlSpot(6, 9),
          ],
          isCurved: true,
          color: espresso,
          barWidth: 3,
          dotData: FlDotData(show: true),
        ),
      ],
    );
  }
}