import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {

  Future<List<dynamic>> getStudents() async {

    final response = await http.get(
     Uri.parse("http://192.168.0.115:3000/students"),
        // Uri.parse("http://localhost:3000/students")
    );

    print(response.body); // debug

    return jsonDecode(response.body);
  }
}