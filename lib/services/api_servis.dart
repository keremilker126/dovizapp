import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/doviz_model.dart';

class ApiServis {
  final String url = "https://open.er-api.com/v6/latest/USD"; // Bedava API

  Future<List<Doviz>> dovizleriGetir() async {
    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      Map<String, dynamic> rates = data['rates'];

      // Daha fazla döviz + altın + gümüş
      List<Doviz> liste = [
        Doviz.fromJson("USD", rates["USD"]),
        Doviz.fromJson("EUR", rates["EUR"]),
        Doviz.fromJson("TRY", rates["TRY"]),
        Doviz.fromJson("GBP", rates["GBP"]),
        Doviz.fromJson("JPY", rates["JPY"]),
        Doviz.fromJson("CHF", rates["CHF"]),
        Doviz.fromJson("CAD", rates["CAD"]),
        Doviz.fromJson("AUD", rates["AUD"]),
        Doviz.fromJson("CNY", rates["CNY"]),
        Doviz.fromJson("RUB", rates["RUB"]),
        Doviz.fromJson("INR", rates["INR"]),
        Doviz.fromJson("BRL", rates["BRL"]),
        Doviz.fromJson("MXN", rates["MXN"]),
        Doviz.fromJson("KRW", rates["KRW"]),
        // Altın ve Gümüş için farklı API gerekir (örnek GenelPara)
        // Burada placeholder ekledik
        Doviz(ad: "Altın (XAU)", fiyat: 2500.00),
        Doviz(ad: "Gümüş (XAG)", fiyat: 30.00),
      ];

      return liste;
    } else {
      throw Exception("Veriler alınamadı!");
    }
  }
}
