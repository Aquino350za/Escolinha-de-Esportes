import 'aluno.dart';

class Professor {
  final int idProfessor;
  String nome;
  String especialidade;
  String? telefone;
  final List<Aluno> _alunos = [];

  Professor({
    required this.idProfessor,
    required this.nome,
    required this.especialidade,
    this.telefone,
  });

  List<Aluno> get alunos => _alunos;

  void adicionarAluno(Aluno aluno) {
    if (!_alunos.contains(aluno)) {
      _alunos.add(aluno);
    }
  }

  void removerAluno(Aluno aluno) {
    _alunos.remove(aluno);
  }

  Map<String, dynamic> toMap() {
    return {
      'idProfessor': idProfessor,
      'nome': nome,
      'especialidade': especialidade,
      'telefone': telefone,
    };
  }

  factory Professor.fromMap(Map<String, dynamic> mapa) {
    return Professor(
      idProfessor: mapa['idProfessor'],
      nome: mapa['nome'],
      especialidade: mapa['especialidade'],
      telefone: mapa['telefone'],
    );
  }

  @override
  String toString() {
    return 'Professor [ID: $idProfessor, Nome: $nome, '
        'Especialidade: $especialidade, '
        'Telefone: ${telefone ?? "Não informado"}, '
        'Total de Alunos: ${_alunos.length}]';
  }
}