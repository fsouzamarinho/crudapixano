import 'dart:convert';
import 'package:http/http.dart' as http;
import '../modelos/contato.dart';

class ContatoServico {
  static const String baseUrl = 'https://x8ki-letl-twmt.n7.xano.io/api:2IV_pZQE/contato';

  Future<List<Contato>> buscarContatos() async {
    final resposta = await http.get(Uri.parse(baseUrl));

    if (resposta.statusCode == 200) {
      final List lista = jsonDecode(resposta.body);
      return lista.map((e) => Contato.fromJson(e)).toList();
    } else {
      throw Exception('Erro ao carregar contatos: ${resposta.statusCode}');
    }
  }

  Future<Contato> criarContato(Contato contato) async {
    final resposta = await http.post(
      Uri.parse(baseUrl),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(contato.toJson()),
    );

    if (resposta.statusCode == 200 || resposta.statusCode == 201) {
      return Contato.fromJson(jsonDecode(resposta.body));
    } else {
      throw Exception('Erro ao criar contato: ${resposta.statusCode}');
    }
  }

  Future<Contato> atualizarContato(Contato contato) async {
    final url = '$baseUrl/${contato.id}';

    final resposta = await http.patch(
      Uri.parse(url),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(contato.toJson()),
    );

    if (resposta.statusCode == 200) {
      return Contato.fromJson(jsonDecode(resposta.body));
    } else {
      throw Exception('Erro ao atualizar contato: ${resposta.statusCode}');
    }
  }

  Future<void> deletarContato(int id) async {
    final url = '$baseUrl/$id';

    final resposta = await http.delete(Uri.parse(url));

    if (resposta.statusCode != 200 && resposta.statusCode != 204) {
      throw Exception('Erro ao deletar contato: ${resposta.statusCode}');
    }
  }
}
