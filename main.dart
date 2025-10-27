import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Profil Mahasiswa',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const Scaffold(
        backgroundColor: Color(0xFFF5F7FA),
        body: SafeArea(
          child: Center(
            child: StudentProfileCard(),
          ),
        ),
      ),
    );
  }
}

class StudentProfileCard extends StatelessWidget {
  const StudentProfileCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 6,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      margin: const EdgeInsets.all(16),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        // Utama: Column (kartu menumpuk vertikal)
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Baris atas: Avatar + Informasi (Row)
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Avatar / Image
                const CircleAvatar(
                  radius: 40,
                  backgroundImage: NetworkImage(
                    'https://i.pravatar.cc/150?img=3', // ganti dengan AssetImage jika perlu
                  ),
                ),
                const SizedBox(width: 16),
                // Nama + NIM + Icon kecil (Column)
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Nama dan badge status (Row)
                      Row(
                        children: const [
                          Expanded(
                            child: Text(
                              'Ade cahyono',
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          // Icon status kecil
                          Icon(Icons.school, size: 20),
                        ],
                      ),
                      const SizedBox(height: 6),
                      const Text(
                        'NIM: 221080200102',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.black54,
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'Program Studi: Teknik Informatika\nAngkatan: 2022',
                        style: TextStyle(fontSize: 13, color: Colors.black45),
                      ),
                    ],
                  ),
                ),
                // Tombol edit (IconButton)
                IconButton(
                  onPressed: () {
                    // contoh aksi: tunjukkan snackbar
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Edit profile tapped')),
                    );
                  },
                  icon: const Icon(Icons.edit),
                  tooltip: 'Edit Profil',
                ),
              ],
            ),

            const SizedBox(height: 16),

            // Baris tengah: kumpulan gambar mini (Row)
            SizedBox(
              height: 72,
              child: Row(
                children: [
                  // image kecil 1
                  Expanded(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.network(
                        'https://picsum.photos/200/150?random=1',
                        fit: BoxFit.cover,
                        height: double.infinity,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.network(
                        'https://picsum.photos/200/150?random=2',
                        fit: BoxFit.cover,
                        height: double.infinity,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.network(
                        'https://picsum.photos/200/150?random=3',
                        fit: BoxFit.cover,
                        height: double.infinity,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // Baris bawah: deskripsi singkat + tombol aksi (Row)
            Row(
              children: [
                // Deskripsi singkat (Expanded agar tombol tetap di kanan)
                const Expanded(
                  child: Text(
                    'Aktif di organisasi kampus, minat di mobile & XR development. '
                    'Tersedia untuk project dan kolaborasi.',
                    style: TextStyle(fontSize: 13),
                  ),
                ),

                const SizedBox(width: 12),

                // Tombol utama (Button)
                ElevatedButton.icon(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Kirim pesan ke Ade')),
                    );
                  },
                  icon: const Icon(Icons.message),
                  label: const Text('Message'),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 12,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
