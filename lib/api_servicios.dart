import 'package:http/http.dart' as http;
import 'dart:convert';

class ApiServicios {

  final String baseUrl;
  ApiServicios(this.baseUrl);

  Future<Map<String, dynamic>> fetchData() async {
    final response = await http.get(Uri.parse('$baseUrl/posts/1'));

    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else {
      throw Exception("Klk mio, no encontramo");
    }
  }
}