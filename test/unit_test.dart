import 'package:flutter_test/flutter_test.dart';
import 'package:kuis_mola2/helper.dart';

void main() {
  group('formatSalam Unit Test', () {
    test('mengembalikan teks sapaan untuk input nama normal', () {
      final result = formatSalam('M. Sultan Chaniago');
      expect(result, 'Halo, M. Sultan Chaniago');
    });

    test('melempar ArgumentError apabila input nama kosong', () {
      expect(() => formatSalam(''), throwsArgumentError);
    });
  });
}
