import 'mensalidade.dart';
import 'plano.dart';
import 'professor.dart';

class Aluno {
  final int idAluno;
  String nome;
  String dataNascimento;
  String telefone;
  String responsavel;
  String cpfResponsavel;
  Professor? professor;
  Plano? plano;
  final List<Mensalidade> _mensalidades = [];

  Aluno({
    required this.idAluno,
    required this.nome,
    required this.dataNascimento,
    required this.telefone,
    required this.responsavel,
    required this.cpfResponsavel,
    this.professor,
    this.plano,
  }) {
    professor?.adicionarAluno(this);
  }

  List<Mensalidade> get mensalidades => _mensalidades;

  void adicionarMensalidade(Mensalidade mensalidade) {
    _mensalidades.add(mensalidade);
  }

  void alterarProfessor(Professor? novoProfessor) {
    professor?.removerAluno(this);
    professor = novoProfessor;
    novoProfessor?.adicionarAluno(this);
  }

  Map<String, dynamic> toMap() {
    final List listaMensalidades = [];
    for (final m in _mensalidades) {
      listaMensalidades.add(m.toMap());
    }

    return {
      'idAluno': idAluno,
      'nome': nome,
      'dataNascimento': dataNascimento,
      'telefone': telefone,
      'responsavel': responsavel,
      'cpfResponsavel': cpfResponsavel,
      'professor': professor?.toMap(),
      'plano': plano?.toMap(),
      'mensalidades': listaMensalidades,
    };
  }

  factory Aluno.fromMap(Map<String, dynamic> mapa) {
    final aluno = Aluno(
      idAluno: mapa['idAluno'],
      nome: mapa['nome'],
      dataNascimento: mapa['dataNascimento'],
      telefone: mapa['telefone'],
      responsavel: mapa['responsavel'],
      cpfResponsavel: mapa['cpfResponsavel'],
      professor: mapa['professor'] != null
          ? Professor.fromMap(mapa['professor'])
          : null,
      plano: mapa['plano'] != null ? Plano.fromMap(mapa['plano']) : null,
    );

    if (mapa['mensalidades'] != null) {
      for (final item in mapa['mensalidades']) {
        final m = Mensalidade.fromMap(item);
        m.aluno = aluno;
        aluno.adicionarMensalidade(m);
      }
    }

    return aluno;
  }

  @override
  String toString() {
    final nomeProf = professor?.nome ?? 'Sem Professor';
    final nomePlano = plano?.nome ?? 'Sem Plano';

    return 'Aluno [ID: $idAluno'
        ' | Nome: $nome'
        ' | Data Nasc: $dataNascimento'
        ' | Tel: $telefone'
        ' | Responsável: $responsavel'
        ' | CPF Resp: $cpfResponsavel'
        ' | Professor: $nomeProf'
        ' | Plano: $nomePlano'
        ' | Mensalidades Registradas: ${_mensalidades.length}]';
  }
}