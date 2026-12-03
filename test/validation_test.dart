import 'package:flutter_test/flutter_test.dart';
import 'package:limstore/app/core/utils.dart';

void main() {
  test('validasi email dan kata sandi', () {
    expect(validateEmail(''), isNotNull);
    expect(validateEmail('asal'), isNotNull);
    expect(validateEmail('a@b.co'), isNull);
    expect(validatePassword('123'), isNotNull);
    expect(validatePassword('123456'), isNull);
  });
}
