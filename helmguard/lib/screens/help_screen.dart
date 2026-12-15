import 'package:flutter/material.dart' hide Text;
import 'package:flutter/services.dart';

import '../l10n.dart';
import '../theme.dart';

/// GANTI dengan alamat email tim/pengembang HelmGuard yang sebenarnya.
const _supportEmail = 'support@helmguard.app';

/// Pusat bantuan: panduan cepat, pertanyaan umum, dan kontak.
class HelpScreen extends StatelessWidget {
  const HelpScreen({super.key});

  static const _steps = [
    (
      Icons.add_circle_outline,
      'Hubungkan perangkat',
      'Buka tab Perangkat, tekan Tambah, lalu masukkan ID hardware dan kode klaim dari stiker di perangkat.',
    ),
    (
      Icons.radar,
      'Atur radius aman',
      'Geser radius sesuai kebutuhan. Titik pusatnya adalah lokasi helm saat mulai dipantau.',
    ),
    (
      Icons.notifications_active_outlined,
      'Aktifkan alarm',
      'Nyalakan Alarm Radius (Mode Aman). Jika helm keluar dari radius, HP kamu berbunyi dan menampilkan notifikasi.',
    ),
  ];

  static const _faqs = [
    (
      'Bagaimana cara menghubungkan helm?',
      'Buka tab Perangkat lalu tekan Tambah. Masukkan ID hardware dan kode klaim 8 karakter dari stiker perangkat, beri nama dan kategori, lalu tekan Cari Perangkat. Setelah GPS terdeteksi, tentukan radius aman dan tekan Mulai Pantau.',
    ),
    (
      'Apa itu radius aman?',
      'Jarak maksimal helm dari titik pusat pemantauan. Selama helm masih di dalam radius, statusnya Aman. Begitu keluar, alarm dan notifikasi aktif.',
    ),
    (
      'Kenapa alarm tidak berbunyi?',
      'Pastikan Peringatan perangkat dan Sirine alarm aktif di Pengaturan, Alarm Radius (Mode Aman) menyala untuk perangkat itu, izin notifikasi sudah diberikan, dan volume HP tidak dimatikan.',
    ),
    (
      'GPS tidak terdeteksi, apa yang harus dilakukan?',
      'Pastikan perangkat menyala dan berada di tempat terbuka, bukan di dalam ruangan. Periksa lagi ID hardware dan kode klaim yang dimasukkan, lalu coba cari ulang.',
    ),
    (
      'Bagaimana memakai kunci biometrik?',
      'Nyalakan Kunci biometrik di Pengaturan dan verifikasi dengan sidik jari. Setelah itu setiap aplikasi dibuka, HelmGuard meminta sidik jari. Fitur ini hanya ada di aplikasi HP yang punya sidik jari atau kunci layar.',
    ),
    (
      'Seberapa sering riwayat dicatat?',
      'Posisi helm dicatat setiap 30 menit. Kamu bisa melihatnya di tab Riwayat, dan memfilter berdasarkan perangkat atau periode.',
    ),
    (
      'Bagaimana menghapus perangkat?',
      'Buka tab Perangkat, pilih perangkat yang ingin dihapus, lalu tekan Hapus dan konfirmasi.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pusat bantuan')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 4, 20, 32),
        children: [
          const _Header('PANDUAN CEPAT'),
          Container(
            decoration: _cardDecoration(),
            child: Column(
              children: [
                for (var i = 0; i < _steps.length; i++) ...[
                  if (i > 0) Divider(height: 1, indent: 72, color: C.cardBorder),
                  _StepRow(number: i + 1, icon: _steps[i].$1, title: _steps[i].$2, body: _steps[i].$3),
                ],
              ],
            ),
          ),
          const _Header('PERTANYAAN UMUM'),
          Container(
            decoration: _cardDecoration(),
            clipBehavior: Clip.antiAlias,
            child: Theme(
              data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
              child: Column(
                children: [
                  for (var i = 0; i < _faqs.length; i++) ...[
                    if (i > 0) Divider(height: 1, color: C.cardBorder),
                    ExpansionTile(
                      iconColor: C.blueSoft,
                      collapsedIconColor: C.textDim,
                      tilePadding: const EdgeInsets.symmetric(horizontal: 16),
                      childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                      expandedAlignment: Alignment.centerLeft,
                      title: Text(_faqs[i].$1, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                      children: [
                        Text(_faqs[i].$2, style: TextStyle(color: C.textDim, fontSize: 15, height: 1.45)),
                      ],
                    ),
                  ],
                ],
              ),
            ),
          ),
          const _Header('HUBUNGI KAMI'),
          Container(
            decoration: _cardDecoration(),
            child: InkWell(
              borderRadius: BorderRadius.circular(22),
              onTap: () async {
                await Clipboard.setData(const ClipboardData(text: _supportEmail));
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Email disalin')));
                }
              },
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                child: Row(
                  children: [
                    Icon(Icons.mail_outline, color: C.blueSoft, size: 28),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('Kirim email', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500)),
                          const SizedBox(height: 2),
                          Text(_supportEmail, style: TextStyle(color: C.textDim, fontSize: 15)),
                        ],
                      ),
                    ),
                    Icon(Icons.copy_rounded, color: C.textDim, size: 20),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 8),
          Padding(
            padding: const EdgeInsets.fromLTRB(4, 8, 4, 0),
            child: Text('Ketuk untuk menyalin alamat email. Sertakan ID hardware perangkat saat melapor masalah.',
                style: TextStyle(color: C.textDim, fontSize: 13, height: 1.4)),
          ),
        ],
      ),
    );
  }

  static BoxDecoration _cardDecoration() => BoxDecoration(
        color: C.card,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: C.cardBorder),
      );
}

class _Header extends StatelessWidget {
  const _Header(this.title);
  final String title;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.fromLTRB(4, 22, 0, 10),
        child: Text(title,
            style: TextStyle(color: C.textDim, fontSize: 14, fontWeight: FontWeight.w600, letterSpacing: 0.5)),
      );
}

class _StepRow extends StatelessWidget {
  const _StepRow({required this.number, required this.icon, required this.title, required this.body});
  final int number;
  final IconData icon;
  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(color: C.navyChip, shape: BoxShape.circle),
            child: Icon(icon, color: C.blueSoft, size: 22),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('$number. ${tr(title)}', style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w600)),
                const SizedBox(height: 4),
                Text(body, style: TextStyle(color: C.textDim, fontSize: 15, height: 1.4)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
