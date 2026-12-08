import 'package:flutter_test/flutter_test.dart';
import 'package:turkishforarabic/core/verbs.dart';

Verb v(String inf) => verbs.firstWhere((x) => x.inf == inf);

void main() {
  test('present continuous', () {
    expect(present(v('gelmek')), [
      'geliyorum',
      'geliyorsun',
      'geliyor',
      'geliyoruz',
      'geliyorsunuz',
      'geliyorlar',
    ]);
    expect(present(v('okumak'))[0], 'okuyorum');
    expect(present(v('başlamak'))[0], 'başlıyorum');
    expect(present(v('istemek'))[0], 'istiyorum');
    expect(present(v('beklemek'))[2], 'bekliyor');
    expect(present(v('yemek'))[0], 'yiyorum');
    expect(present(v('gitmek'))[0], 'gidiyorum');
    expect(present(v('görmek'))[0], 'görüyorum');
    expect(present(v('yapmak'))[3], 'yapıyoruz');
  });
  test('past', () {
    expect(past(v('gelmek')), [
      'geldim',
      'geldin',
      'geldi',
      'geldik',
      'geldiniz',
      'geldiler',
    ]);
    expect(past(v('gitmek'))[0], 'gittim');
    expect(past(v('yapmak'))[4], 'yaptınız');
    expect(past(v('görmek'))[0], 'gördüm');
    expect(past(v('okumak'))[5], 'okudular');
    expect(past(v('yemek'))[0], 'yedim');
    expect(past(v('çalışmak'))[0], 'çalıştım');
  });
  test('future', () {
    expect(future(v('gelmek')), [
      'geleceğim',
      'geleceksin',
      'gelecek',
      'geleceğiz',
      'geleceksiniz',
      'gelecekler',
    ]);
    expect(future(v('yapmak'))[0], 'yapacağım');
    expect(future(v('gitmek'))[0], 'gideceğim');
    expect(future(v('okumak'))[0], 'okuyacağım');
    expect(future(v('yemek'))[0], 'yiyeceğim');
    expect(future(v('başlamak'))[2], 'başlayacak');
    expect(future(v('istemek'))[3], 'isteyeceğiz');
  });
  test('aorist', () {
    expect(aorist(v('gelmek')), [
      'gelirim',
      'gelirsin',
      'gelir',
      'geliriz',
      'gelirsiniz',
      'gelirler',
    ]);
    expect(aorist(v('yapmak'))[0], 'yaparım');
    expect(aorist(v('okumak'))[0], 'okurum');
    expect(aorist(v('gitmek'))[2], 'gider');
    expect(aorist(v('yemek'))[0], 'yerim');
    expect(aorist(v('görmek'))[0], 'görürüm');
    expect(aorist(v('almak'))[0], 'alırım');
    expect(aorist(v('içmek'))[0], 'içerim');
    expect(aorist(v('başlamak'))[1], 'başlarsın');
    expect(aorist(v('konuşmak'))[0], 'konuşurum');
  });
}
