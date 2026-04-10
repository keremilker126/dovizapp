class Doviz {
  final String ad;
  final double fiyat;

  Doviz({required this.ad, required this.fiyat});

  factory Doviz.fromJson(String ad, dynamic value) {
    return Doviz(
      ad: ad,
      fiyat: double.parse(value.toString()),
    );
  }
}
