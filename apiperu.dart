import 'dart:convert';
import 'package:http/http.dart' as http;

void main() async {
  String ruc = "20552103816";
  String dni = "76256699";
  String token ="10ffb5f71ce6d18c01a80d9224b101bd9fdcd45bdf42fbdd359967670612e524";

  try {
    final response = await http.get(
      //       Uri.parse("https://apiperu.dev/api/ruc/$ruc?api_token=$token"),
      Uri.parse("https://apiperu.dev/api/dni/$dni?api_token=$token"),
    );

    if (response.statusCode == 200) {
      final json = jsonDecode(response.body);

//       print(json);

      final data = json['data'];

      //       print("RUC: ${data['ruc']}");
      //       print("Razón Social: ${data['nombre_o_razon_social']}");
      //       print("Estado: ${data['estado']}");
      //       print("Condición: ${data['condicion']}");
      //       print("Dirección: ${data['direccion']}");
      print('DNI: ${data['numero']}');
      print('NOMBRES: ${data['nombre_completo']}');
      print('COD_VERIFICACION: ${data['codigo_verificacion']}');
    } else {
      print("Error HTTP: ${response.statusCode}");
      print(response.body);
    }
  } catch (e) {
    print("Error: $e");
  }
}
