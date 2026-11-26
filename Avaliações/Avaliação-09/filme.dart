
class Filme {
  final String id;
  final String titulo;
  final String descricao;
  final String diretor;
  final String produtor;
  final String ano;
  final String duracao;
  final String nota;
  final String imagem;

  Filme({
    required this.id,
    required this.titulo,
    required this.descricao,
    required this.diretor,
    required this.produtor,
    required this.ano,
    required this.duracao,
    required this.nota,
    required this.imagem,
  });

  factory Filme.fromJson(Map<String, dynamic> json) {
    return Filme(
      id: json['id']?.toString() ?? '',
      titulo: json['title']?.toString() ?? '',
      descricao: json['description']?.toString() ?? '',
      diretor: json['director']?.toString() ?? '',
      produtor: json['producer']?.toString() ?? '',
      ano: json['release_date']?.toString() ?? '',
      duracao: json['running_time']?.toString() ?? '',
      nota: json['rt_score']?.toString() ?? '',
      imagem: json['image']?.toString() ?? '',
    );
  }
}
