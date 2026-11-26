import 'dart:convert';
import 'dart:async';
import 'dart:io';
import 'package:http/http.dart' as http;
import '../models/usuario.dart';

class ApiService {
  static const String _url = 'https://jsonplaceholder.typicode.com/users';

  Future<List<Usuario>> buscarUsuarios() async {
    try {
      // Faz a requisição GET com um limite de 10 segundos (timeout)
      final response = await http
          .get(Uri.parse(_url))
          .timeout(const Duration(seconds: 10));

      // Verifica se a requisição foi bem-sucedida (Código 200 OK)
      if (response.statusCode == 200) {
        // Decodifica a string JSON em uma lista dinâmica
        final List<dynamic> dadosJson = jsonDecode(response.body);

        // Converte cada item do JSON em um objeto Usuario
        return dadosJson.map((json) => Usuario.fromJson(json)).toList();
      } else {
        throw Exception('Erro no servidor: Código ${response.statusCode}');
      }
    } on SocketException {
      throw Exception('Sem conexão com a internet. Verifique sua rede.');
    } on TimeoutException {
      throw Exception('O servidor demorou muito para responder (Timeout).');
    } catch (e) {
      throw Exception('Erro inesperado ao carregar os dados: $e');
    }
  }
}