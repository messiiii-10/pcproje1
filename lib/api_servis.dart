import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiServis {
  // DİKKAT: Buradaki port numarasını (5183 gibi) 
  // backend'i çalıştırdığında terminalde yazan numarayla değiştir!
  final String url = "http://10.0.2.2:5183/api/BilgisayarApi"; 

  Future<void> veriGonder(String isim) async {
    final response = await http.post(
      Uri.parse(url),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({"ad": isim}),
    );

    if (response.statusCode == 200) {
      print("Bağlantı başarılı, veri gitti!");
    } else {
      print("Hata oluştu: ${response.statusCode}");
    }
  }
}