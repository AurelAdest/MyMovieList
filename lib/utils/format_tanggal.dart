// Helper format tanggal bahasa Indonesia.
String formatTanggal(DateTime tanggal) {
  const namaBulan = [
    'Januari',
    'Februari',
    'Maret',
    'April',
    'Mei',
    'Juni',
    'Juli',
    'Agustus',
    'September',
    'Oktober',
    'November',
    'Desember',
  ];

  return '${tanggal.day} ${namaBulan[tanggal.month - 1]} ${tanggal.year}';
}
