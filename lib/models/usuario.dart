class Usuario {
  final int id;
  final String nome;
  final String email;
  final String empresa;

  Usuario({
    required this.id,
    required this.nome,
    required this.email,
    required this.empresa,
  });

  // Fábrica que converte o Map (JSON decodificado) em um objeto Usuario
  factory Usuario.fromJson(Map<String, dynamic> json) {
    return Usuario(
      id: json['id'],
      nome: json['name'],
      email: json['email'],
      // Acessando um dado aninhado no JSON da API
      empresa: json['company']['name'],
    );
  }
}