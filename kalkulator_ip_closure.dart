// Tugas Rutin 3: Kalkulator IP (versi 3: closure, higher-order, extension)
// Nama: ................  NIM: ................
import 'dart:io';

typedef MataKuliah = ({String nama, int sks, String nilai});
typedef Pembanding = int Function(MataKuliah, MataKuliah);

const bobotNilai = <String, double>{'A': 4.0, 'B': 3.0, 'C': 2.0, 'D': 1.0, 'E': 0.0};

extension Kapital on String {
  String get kapital =>
      isEmpty ? this : '${this[0].toUpperCase()}${substring(1)}';
}

double bobot(String nilai) => bobotNilai[nilai] ?? 0.0;

/// Closure: setiap pemanggilan buatNomor() punya hitungan sendiri.
int Function() buatNomor() {
  var n = 0;
  return () => ++n;
}

String baca(String label) {
  stdout.write('${label.padRight(8)}: ');
  return (stdin.readLineSync() ?? '').trim();
}

int validasiSks(String teks) {
  final sks = int.tryParse(teks);
  if (sks == null || sks < 1 || sks > 6) throw FormatException('SKS harus 1-6');
  return sks;
}

String validasiNilai(String teks) {
  final nilai = teks.toUpperCase();
  if (!bobotNilai.containsKey(nilai)) throw FormatException('Nilai harus A-E');
  return nilai;
}

int urutNama(MataKuliah a, MataKuliah b) =>
    a.nama.toLowerCase().compareTo(b.nama.toLowerCase());
int urutSks(MataKuliah a, MataKuliah b) => b.sks.compareTo(a.sks);
int urutNilai(MataKuliah a, MataKuliah b) =>
    bobot(b.nilai).compareTo(bobot(a.nilai));

Pembanding pilihPembanding(String pilihan) => switch (pilihan) {
      '2' => urutSks,
      '3' => urutNilai,
      _ => urutNama,
    };

/// Higher-order function: menerima fungsi pembanding sebagai argumen.
List<MataKuliah> urutkan(List<MataKuliah> daftar, Pembanding pembanding) =>
    [...daftar]..sort(pembanding);

void tampilkan(List<MataKuliah> daftar, {required String judul}) {
  print('\n--- $judul ---');
  final nomor = buatNomor();
  for (final m in daftar) {
    print('${nomor().toString().padLeft(2)}. ${m.nama.padRight(22)} '
        '${m.sks} SKS  ${m.nilai}');
  }
}

String predikat(double ip) {
  if (ip >= 3.5) return 'Sangat Memuaskan';
  if (ip >= 3.0) return 'Memuaskan';
  if (ip >= 2.0) return 'Cukup';
  return 'Kurang';
}

void main() {
  final daftar = <MataKuliah>[];
  print('=== KALKULATOR IP (kosongkan Nama MK untuk selesai) ===');

  while (true) {
    final nama = baca('Nama MK');
    if (nama.isEmpty) break;
    try {
      final sks = validasiSks(baca('SKS'));
      final nilai = validasiNilai(baca('Nilai'));
      daftar.add((nama: nama.kapital, sks: sks, nilai: nilai));
    } on FormatException catch (e) {
      print('Data diabaikan: ${e.message}');
    }
  }

  if (daftar.isEmpty) {
    print('Belum ada data yang valid.');
    return;
  }

  final pilihan = baca('Urut: 1) Nama  2) SKS  3) Nilai');
  final terurut = urutkan(daftar, pilihPembanding(pilihan));
  tampilkan(terurut, judul: 'DAFTAR NILAI');

  final totalSks = daftar.fold<int>(0, (s, m) => s + m.sks);
  final poin = daftar.fold<double>(0.0, (s, m) => s + bobot(m.nilai) * m.sks);
  final ip = poin / totalSks;
  print('\nTotal SKS : $totalSks');
  print('IP        : ${ip.toStringAsFixed(2)} (${predikat(ip)})');

  final perbaikan =
      daftar.where((m) => bobot(m.nilai) < 2.0).map((m) => m.nama).toList();
  print(perbaikan.isEmpty
      ? 'Semua mata kuliah sudah lulus.'
      : 'Perlu diperbaiki: ${perbaikan.join(', ')}');
}
