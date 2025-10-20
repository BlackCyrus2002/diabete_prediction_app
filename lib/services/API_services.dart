import 'package:http/http.dart' as http;
import 'dart:convert';

class ApiServices {
  String baseUrl =
      "https://diabetepredictionapi-production.up.railway.app/predict";

  Future<Map<String, dynamic>> callAPI(
    pregnancies,
    glucose,
    blood_pressure,
    skin_thickness,
    insulin,
    BMI,
    diabetes_pedigree_function,
    age,
  ) async {
    final uri = Uri.parse(baseUrl);

    final response = await http.post(
      uri,
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "pregnancies": pregnancies,
        "glucose": glucose,
        "blood_pressure": blood_pressure,
        "skin_thickness": skin_thickness,
        "insulin": insulin,
        "BMI": BMI,
        "diabetes_pedigree_function": diabetes_pedigree_function,
        "age": age,
      }),
    );
    if (response.statusCode == 200) {
      final result = jsonDecode(response.body);
      return result;
    } else {
      throw Exception("Erreur de connexion : ${response.statusCode}");
    }
  }
}
