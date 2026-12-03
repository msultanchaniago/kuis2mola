/// Mengembalikan teks sapaan untuk [nama] dan melempar [ArgumentError] jika kosong.
String formatSalam(String nama) {
  if (nama.isEmpty) {
    throw ArgumentError('Nama tidak boleh kosong');
  }
  return 'Halo, $nama';
}
