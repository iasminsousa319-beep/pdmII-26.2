
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/filme.dart';

class ApiService {

  Future<List<Filme>> buscarFilmes() async {

    final url = Uri.parse(
      'https://ghibliapi.vercel.app/films'
    );

    final resposta = await http.get(url).timeout(
      const Duration(seconds: 15),
    );

    if (resposta.statusCode == 200) {

      final List dados = jsonDecode(resposta.body);

      return dados.map((item) {
        return Filme.fromJson(item);
      }).toList();

    } else {
      throw Exception('Erro ao carregar os filmes');
    }
  }
}
