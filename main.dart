import 'package:flutter/material.dart';

void main() {
  runApp(const SmartHealthApp());
}

class SmartHealthApp extends StatelessWidget {
  const SmartHealthApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SmartHealth',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        useMaterial3: true,
      ),
      home: const SplashScreen(),
    );
  }
}

// SPLASH SCREEN

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _pindahKeBeranda();
  }

  // Menunggu 5 detik lalu pindah ke halaman utama (Beranda)
  Future<void> _pindahKeBeranda() async {
    await Future.delayed(const Duration(seconds: 5));
    if (!mounted) return;
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const MainPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.teal,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: const [
            Icon(Icons.local_hospital, size: 100, color: Colors.white),
            SizedBox(height: 16),
            Text(
              'SmartHealth',
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            SizedBox(height: 8),
            Text(
              'Pelayanan Mudah, Masyarakat Sehat',
              style: TextStyle(fontSize: 16, color: Colors.white70),
            ),
            SizedBox(height: 32),
            CircularProgressIndicator(color: Colors.white),
          ],
        ),
      ),
    );
  }
}

// HALAMAN BERANDA

class BerandaPage extends StatelessWidget {
  const BerandaPage({super.key});

  // Widget Container pelayanan (Row = ikon + info, Column = judul + deskripsi)
  Widget _kartuPelayanan({
    required IconData ikon,
    required String judul,
    required String deskripsi,
    required Color warna,
  }) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: warna,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Icon(ikon, size: 40, color: Colors.teal.shade800),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  judul,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(deskripsi, style: const TextStyle(fontSize: 14)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('SmartHealth'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 24),
            const Icon(Icons.local_hospital, size: 80, color: Colors.teal),
            const SizedBox(height: 8),
            const Text(
              'SmartHealth',
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: Colors.teal,
              ),
            ),
            const SizedBox(height: 8),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 24),
              child: Text(
                'Aplikasi pendaftaran pemeriksaan kesehatan untuk '
                'memudahkan masyarakat mendapatkan pelayanan puskesmas.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 14),
              ),
            ),
            const SizedBox(height: 24),
            _kartuPelayanan(
              ikon: Icons.medical_services,
              judul: 'Pemeriksaan Umum',
              deskripsi: 'Pemeriksaan kondisi kesehatan pasien',
              warna: Colors.teal.shade50,
            ),
            _kartuPelayanan(
              ikon: Icons.health_and_safety,
              judul: 'Pemeriksaan Gigi',
              deskripsi: 'Pemeriksaan kesehatan gigi dan mulut',
              warna: Colors.blue.shade50,
            ),
            _kartuPelayanan(
              ikon: Icons.chat,
              judul: 'Konsultasi Kesehatan',
              deskripsi: 'Konsultasi mengenai keluhan kesehatan',
              warna: Colors.orange.shade50,
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}

// HALAMAN PROFIL

class ProfilPage extends StatelessWidget {
  const ProfilPage({super.key});

  static const String nama = 'Muhammad Raffi Albasyari';
  static const String nim = '707012500128'; // digit terakhir ganjil
  static const String kelas = '49-03';
  static const String prodi = 'Sistem Informasi Kota Cerdas';

  Widget _barisInfo(IconData ikon, String label, String nilai) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 6),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.teal.shade50,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(ikon, color: Colors.teal),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label,
                  style: const TextStyle(fontSize: 12, color: Colors.black54)),
              const SizedBox(height: 2),
              Text(nilai,
                  style: const TextStyle(
                      fontSize: 16, fontWeight: FontWeight.bold)),
            ],
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profil'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            const SizedBox(height: 16),
            const CircleAvatar(
              radius: 55,
              backgroundColor: Colors.teal,
              child: Icon(Icons.person, size: 70, color: Colors.white),
            ),
            const SizedBox(height: 24),
            _barisInfo(Icons.badge, 'Nama Lengkap', nama),
            _barisInfo(Icons.numbers, 'NIM', nim),
            _barisInfo(Icons.class_, 'Kelas', kelas),
            _barisInfo(Icons.school, 'Program Studi', prodi),
          ],
        ),
      ),
    );
  }
}

// SOAL 3 - FORM PENDAFTARAN PASIEN

class PendaftaranPage extends StatelessWidget {
  final TextEditingController namaController;
  final TextEditingController usiaController;
  final TextEditingController teleponController;
  final TextEditingController alamatController;
  final TextEditingController keluhanController;

  const PendaftaranPage({
    super.key,
    required this.namaController,
    required this.usiaController,
    required this.teleponController,
    required this.alamatController,
    required this.keluhanController,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pendaftaran'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Form Pendaftaran Pasien',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            // Nama Pasien dan Usia berdampingan
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  flex: 2,
                  child: TextField(
                    controller: namaController,
                    decoration: const InputDecoration(
                      labelText: 'Nama Pasien',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  flex: 1,
                  child: TextField(
                    controller: usiaController,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: 'Usia',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            TextField(
              controller: teleponController,
              keyboardType: TextInputType.phone,
              decoration: const InputDecoration(
                labelText: 'Nomor Telepon',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: alamatController,
              decoration: const InputDecoration(
                labelText: 'Alamat',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: keluhanController,
              keyboardType: TextInputType.multiline,
              minLines: 3,
              maxLines: 5,
              decoration: const InputDecoration(
                labelText: 'Keluhan Kesehatan',
                alignLabelWithHint: true,
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}

// HALAMAN UTAMA 

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  // Index menu yang sedang aktif (0 = Beranda, 1 = Pendaftaran, 2 = Profil)
  int _currentIndex = 0;

  // Controller disimpan di sini agar isi form tidak hilang saat pindah halaman
  final TextEditingController _namaController = TextEditingController();
  final TextEditingController _usiaController = TextEditingController();
  final TextEditingController _teleponController = TextEditingController();
  final TextEditingController _alamatController = TextEditingController();
  final TextEditingController _keluhanController = TextEditingController();

  @override
  void dispose() {
    _namaController.dispose();
    _usiaController.dispose();
    _teleponController.dispose();
    _alamatController.dispose();
    _keluhanController.dispose();
    super.dispose();
  }

  // SOAL 4 - VALIDASI INPUT DAN SNACKBAR
  
  void _daftar() {
    final semuaTerisi = _namaController.text.trim().isNotEmpty &&
        _usiaController.text.trim().isNotEmpty &&
        _teleponController.text.trim().isNotEmpty &&
        _alamatController.text.trim().isNotEmpty &&
        _keluhanController.text.trim().isNotEmpty;

    ScaffoldMessenger.of(context).hideCurrentSnackBar();

    if (!semuaTerisi) {
      // Kondisi 1: data belum lengkap (isi TextField tidak dihapus)
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Seluruh data pasien wajib diisi'),
          backgroundColor: Colors.red,
          duration: Duration(seconds: 3),
        ),
      );
    } else {
      // Kondisi 2: data lengkap (isi TextField tetap ditampilkan)
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Pendaftaran pasien berhasil'),
          backgroundColor: Colors.green,
          duration: Duration(seconds: 3),
        ),
      );
    }
  }

  // SOAL 5 - ALERTDIALOG DINAMIS
  
  void _batalkan() {
    final namaPasien = _namaController.text.trim();

    final pesan = namaPasien.isEmpty
        ? 'Apakah Anda yakin ingin mengosongkan form pendaftaran?'
        : 'Apakah Anda yakin ingin membatalkan pendaftaran pasien $namaPasien?';

    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Konfirmasi Pembatalan'),
          content: Text(pesan),
          actions: [
            TextButton(
              onPressed: () {
                // KEMBALI: tutup dialog tanpa mengubah isi TextField
                Navigator.pop(dialogContext);
              },
              child: const Text('KEMBALI'),
            ),
            TextButton(
              onPressed: () {
                // YA, BATALKAN: kosongkan kelima TextField lalu tutup dialog
                setState(() {
                  _namaController.clear();
                  _usiaController.clear();
                  _teleponController.clear();
                  _alamatController.clear();
                  _keluhanController.clear();
                });
                Navigator.pop(dialogContext);
              },
              child: const Text('YA, BATALKAN'),
            ),
          ],
        );
      },
    );
  }

  // SOAL 6 - BOTTOMAPPBAR (tombol Daftar dan Batalkan)

  Widget _buildBottomAppBar() {
    return BottomAppBar(
      color: Colors.teal.shade50,
      child: Row(
        children: [
          Expanded(
            child: ElevatedButton.icon(
              onPressed: _daftar,
              icon: const Icon(Icons.check_circle),
              label: const Text('Daftar'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.teal,
                foregroundColor: Colors.white,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: ElevatedButton.icon(
              onPressed: _batalkan,
              icon: const Icon(Icons.close),
              label: const Text('Batalkan'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    // BOTTOMNAVIGATIONBAR
    
    final halaman = <Widget>[
      const BerandaPage(),
      PendaftaranPage(
        namaController: _namaController,
        usiaController: _usiaController,
        teleponController: _teleponController,
        alamatController: _alamatController,
        keluhanController: _keluhanController,
      ),
      const ProfilPage(),
    ];

    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: halaman,
      ),
      // BottomAppBar (hanya di halaman Pendaftaran) dan BottomNavigationBar
      // disusun dalam Column agar tampil bersamaan.
      bottomNavigationBar: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (_currentIndex == 1) _buildBottomAppBar(),
          BottomNavigationBar(
            currentIndex: _currentIndex,
            selectedItemColor: Colors.teal,
            unselectedItemColor: Colors.grey,
            onTap: (index) {
              setState(() {
                _currentIndex = index;
              });
            },
            items: const [
              BottomNavigationBarItem(
                icon: Icon(Icons.home),
                label: 'Beranda',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.assignment),
                label: 'Pendaftaran',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.person),
                label: 'Profil',
              ),
            ],
          ),
        ],
      ),
    );
  }
}
