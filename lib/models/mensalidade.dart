import 'aluno.dart';
import 'plano.dart';

class Mensalidade {
  final int idMensalidade;
  double valor;
  String dataVencimento;
  String? dataPagamento;
  double desconto;
  Aluno? aluno;
  Plano? plano;
  String _status = 'Pendente';

  Mensalidade({
    required this.idMensalidade,
    required this.valor,
    required this.dataVencimento,
    this.dataPagamento,
    this.desconto = 0.0,
    this.aluno,
    this.plano,
    String status = 'Pendente',
  }) {
    _status = status;
  }

  String get status => _status;

  void aplicarDescontoIrmao(double percentual) {
    desconto += percentual;
    valor = valor * (1 - (percentual / 100.0));
  }

  bool estaEmAtraso() {
    return _status.toLowerCase() == 'pendente';
  }

  void registrarPagamento(String data) {
    dataPagamento = data;
    _status = 'Pago';
  }

  Map<String, dynamic> toMap() {
    return {
      'idMensalidade': idMensalidade,
      'valor': valor,
      'dataVencimento': dataVencimento,
      'dataPagamento': dataPagamento,
      'desconto': desconto,
      'status': _status,
      'plano': plano?.toMap(),
    };
  }

  factory Mensalidade.fromMap(Map<String, dynamic> mapa) {
    return Mensalidade(
      idMensalidade: mapa['idMensalidade'],
      valor: (mapa['valor'] as num).toDouble(),
      dataVencimento: mapa['dataVencimento'],
      dataPagamento: mapa['dataPagamento'],
      desconto: (mapa['desconto'] as num).toDouble(),
      status: mapa['status'] ?? 'Pendente',
      plano: mapa['plano'] != null ? Plano.fromMap(mapa['plano']) : null,
    );
  }

  @override
  String toString() {
    final nomeAluno = aluno?.nome ?? 'Sem Aluno';
    final nomePlano = plano?.nome ?? 'Sem Plano';

    return 'Mensalidade [ID: $idMensalidade'
        ' | Aluno: $nomeAluno'
        ' | Plano: $nomePlano'
        ' | Valor: R\$ ${valor.toStringAsFixed(2)}'
        ' | Vencimento: $dataVencimento'
        ' | Status: $_status]';
  }
}