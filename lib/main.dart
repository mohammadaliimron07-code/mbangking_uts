import 'package:flutter/material.dart';

void main() {
  runApp(const MobileBanking());
}

class MobileBanking extends StatelessWidget {
  const MobileBanking({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Mobile Banking',
      home: const BerandaBRI(),
    );
  }
}

class BerandaBRI extends StatelessWidget {
  const BerandaBRI({super.key});

  @override
  Widget build(BuildContext context) {
    // --- LOGIKA WAKTU OTOMATIS (Simpel & Mudah Dipahami) ---
    final int jam = DateTime.now().hour;
    String sapaan;

    if (jam >= 5 && jam < 11) {
      sapaan = "Selamat Pagi,";
    } else if (jam >= 11 && jam < 15) {
      sapaan = "Selamat Siang,";
    } else if (jam >= 15 && jam < 18) {
      sapaan = "Selamat Sore,";
    } else {
      sapaan = "Selamat Malam,";
    }

    // --- WARNA KHAS BRI ---
    const Color biruBRI = Color(0xFF014A94);
    const Color biruMuda = Color(0xFF00AEEF);

    return Scaffold(
      backgroundColor: const Color(0xFFF4F7F9),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1. BAGIAN ATAS (SAPAAN & NAMA)
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(sapaan, style: const TextStyle(color: Colors.grey, fontSize: 14)),
                      const Text(
                        "MOHAMMAD ALI IMRON",
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: biruBRI),
                      ),
                    ],
                  ),
                  const CircleAvatar(
                    backgroundColor: biruBRI,
                    child: Icon(Icons.person, color: Colors.white),
                  ),
                ],
              ),
              const SizedBox(height: 25),

              // 2. KARTU SALDO BIRU (Gaya BRImo)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: biruBRI,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: const [
                        Text("Saldo Rekening Utama", style: TextStyle(color: Colors.white70, fontSize: 12)),
                        Icon(Icons.visibility_off, color: Colors.white70, size: 20),
                      ],
                    ),
                    const SizedBox(height: 10),
                    const Align(
                      alignment: Alignment.centerLeft,
                      child: Text("Rp 3.500.000", 
                          style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
                    ),
                    const Divider(color: Colors.white24, height: 30),
                    
                    // Baris Menu Cepat di dalam Kartu
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _buildMenuPutih(Icons.swap_horiz, "Transfer"),
                        _buildMenuPutih(Icons.receipt_long, "BRIVA"),
                        _buildMenuPutih(Icons.account_balance_wallet, "E-Wallet"),
                        _buildMenuPutih(Icons.phone_android, "Pulsa"),
                      ],
                    )
                  ],
                ),
              ),
              const SizedBox(height: 30),

              // 3. FITUR CARI (SEARCH BAR)
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                height: 50,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(30),
                  border: Border.all(color: Colors.grey.shade200),
                ),
                child: Row(
                  children: const [
                    Icon(Icons.search, color: biruBRI),
                    SizedBox(width: 10),
                    Text("Cari Fitur", style: TextStyle(color: Colors.grey)),
                  ],
                ),
              ),
              const SizedBox(height: 30),

              // 4. GRID MENU (TOP UP, TAGIHAN, DLL)
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildIconMenu(Icons.add_to_photos, "Top Up", Colors.green),
                  _buildIconMenu(Icons.description, "Tagihan", Colors.teal),
                  _buildIconMenu(Icons.atm, "Tarik Tunai", Colors.blue),
                  _buildIconMenu(Icons.grid_view, "Lainnya", Colors.orange),
                ],
              ),
              const SizedBox(height: 30),

              // 5. CATATAN KEUANGAN
              const Text("Catatan Keuangan", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              const SizedBox(height: 15),
              Container(
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _buildArusKas("Pemasukan", "Rp 586.000", Colors.green),
                    _buildArusKas("Pengeluaran", "-Rp 200.000.601", Colors.red),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  // --- WIDGET PENUNJANG (Supaya gampang kamu jelaskan ke dosen) ---

  Widget _buildMenuPutih(IconData ikon, String label) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.1),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(ikon, color: Colors.white),
        ),
        const SizedBox(height: 5),
        Text(label, style: const TextStyle(color: Colors.white, fontSize: 11)),
      ],
    );
  }

  Widget _buildIconMenu(IconData ikon, String label, Color warna) {
    return Column(
      children: [
        CircleAvatar(
          radius: 25,
          backgroundColor: warna.withOpacity(0.1),
          child: Icon(ikon, color: warna),
        ),
        const SizedBox(height: 8),
        Text(label, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500)),
      ],
    );
  }

  Widget _buildArusKas(String label, String nominal, Color warna) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(color: Colors.grey, fontSize: 12)),
        Text(nominal, style: TextStyle(color: warna, fontWeight: FontWeight.bold)),
      ],
    );
  }
}