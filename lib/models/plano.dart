import 'mensalidade.dart';

abstract class Plano {
  final int idPlano;
  String nome;
  double valor;
  int duracaoMeses;
  int diaVencimento;
  String? descricao;
  final List<Mensalidade> _mensalidadesGeradas = [];

  Plano({
    required this.idPlano,
    required this.nome,
    required this.valor,
    required this.duracaoMeses,
    required this.diaVencimento,
    this.descricao,
  });

  List<Mensalidade> get mensalidadesGeradas => _mensalidadesGeradas;

  void adicionarMensalidade(Mensalidade mensalidade) {
    _mensalidadesGeradas.add(mensalidade);
  }

  double calcularValorFinal();

  Map<String, dynamic> toMap();

  factory Plano.fromMap(Map<String, dynamic> mapa) {
    if (mapa['tipo'] == 'Mensal') {
      return Mensal(
        idPlano: mapa['idPlano'],
        nome: mapa['nome'],
        valor: (mapa['valor'] as num).toDouble(),
        duracaoMeses: mapa['duracaoMeses'],
        diaVencimento: mapa['diaVencimento'],
        descricao: mapa['descricao'],
        taxaAdesao: (mapa['taxaAdesao'] as num).toDouble(),
      );
    } else if (mapa['tipo'] == 'Trimestral') {
      return Trimestral(
        idPlano: mapa['idPlano'],
        nome: mapa['nome'],
        valor: (mapa['valor'] as num).toDouble(),
        duracaoMeses: mapa['duracaoMeses'],
        diaVencimento: mapa['diaVencimento'],
        descricao: mapa['descricao'],
        descontoTrimestral: (mapa['descontoTrimestral'] as num).toDouble(),
      );
    } else {
      return Anual(
        idPlano: mapa['idPlano'],
        nome: mapa['nome'],
        valor: (mapa['valor'] as num).toDouble(),
        duracaoMeses: mapa['duracaoMeses'],
        diaVencimento: mapa['diaVencimento'],
        descricao: mapa['descricao'],
        descontoAnual: (mapa['descontoAnual'] as num).toDouble(),
      );
    }
  }

  @override
  String toString() {
    return 'Plano [ID: $idPlano, Nome: $nome, '
        'Valor Base: R\$ ${valor.toStringAsFixed(2)}, '
        'Duração: $duracaoMeses mês(es), '
        'Cobranças Geradas: ${_mensalidadesGeradas.length}]';
  }
}

class Mensal extends Plano {
  double taxaAdesao;

  Mensal({
    required super.idPlano,
    required super.nome,
    required super.valor,
    required super.duracaoMeses,
    required super.diaVencimento,
    super.descricao,
    required this.taxaAdesao,
  });

  @override
  double calcularValorFinal() {
    return valor + taxaAdesao;
  }

  @override
  Map<String, dynamic> toMap() {
    return {
      'tipo': 'Mensal',
      'idPlano': idPlano,
      'nome': nome,
      'valor': valor,
      'duracaoMeses': duracaoMeses,
      'diaVencimento': diaVencimento,
      'descricao': descricao,
      'taxaAdesao': taxaAdesao,
    };
  }
}

class Trimestral extends Plano {
  double descontoTrimestral;

  Trimestral({
    required super.idPlano,
    required super.nome,
    required super.valor,
    required super.duracaoMeses,
    required super.diaVencimento,
    super.descricao,
    required this.descontoTrimestral,
  });

  @override
  double calcularValorFinal() {
    return valor * (1 - (descontoTrimestral / 100.0));
  }

  @override
  Map<String, dynamic> toMap() {
    return {
      'tipo': 'Trimestral',
      'idPlano': idPlano,
      'nome': nome,
      'valor': valor,
      'duracaoMeses': duracaoMeses,
      'diaVencimento': diaVencimento,
      'descricao': descricao,
      'descontoTrimestral': descontoTrimestral,
    };
  }
}

class Anual extends Plano {
  double descontoAnual;

  Anual({
    required super.idPlano,
    required super.nome,
    required super.valor,
    required super.duracaoMeses,
    required super.diaVencimento,
    super.descricao,
    required this.descontoAnual,
  });

  @override
  double calcularValorFinal() {
    return valor * (1 - (descontoAnual / 100.0));
  }

  @override
  Map<String, dynamic> toMap() {
    return {
      'tipo': 'Anual',
      'idPlano': idPlano,
      'nome': nome,
      'valor': valor,
      'duracaoMeses': duracaoMeses,
      'diaVencimento': diaVencimento,
      'descricao': descricao,
      'descontoAnual': descontoAnual,
    };
  }
}