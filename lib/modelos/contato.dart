class Contato {
  final int id;
  final String nome;
  final String telefone;
  final String email;

  Contato({
    required this.id,
    required this.nome,
    required this.telefone,
    required this.email,
  });

  factory Contato.fromJson(Map<String, dynamic> json) {
    return Contato(
      id: json['id'] as int,
      nome: (json['nome'] ?? '') as String,
      telefone: (json['telefone'] ?? '') as String,
      email: (json['email'] ?? '') as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'nome': nome,
      'telefone': telefone,
      'email': email,
    };
  }
}
