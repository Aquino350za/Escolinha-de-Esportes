import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'models/aluno.dart';
import 'models/mensalidade.dart';
import 'models/plano.dart';
import 'models/professor.dart';
import 'telas/tela_detalhes.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: Colors.black,
        colorScheme: const ColorScheme.dark(
          primary: Colors.red,
          secondary: Colors.redAccent,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.red,
          foregroundColor: Colors.white,
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.red,
            foregroundColor: Colors.white,
          ),
        ),
        textTheme: ThemeData.dark().textTheme.apply(
              bodyColor: Colors.white,
              displayColor: Colors.white,
            ),
      ),
      home: const TelaAlunos(),
    );
  }
}

class TelaAlunos extends StatefulWidget {
  const TelaAlunos({super.key});

  @override
  State<TelaAlunos> createState() => _TelaAlunosState();
}

class _TelaAlunosState extends State<TelaAlunos> {
  final List<Professor> professores = [
    Professor(
      idProfessor: 1,
      nome: 'Prof. Ricardo',
      especialidade: 'Futebol',
      telefone: '22988883333',
    ),
    Professor(
      idProfessor: 2,
      nome: 'Profa. Fernanda',
      especialidade: 'Natação',
      telefone: '22988884444',
    ),
  ];

  final List<Plano> planos = [
    Mensal(
      idPlano: 1,
      nome: 'Plano Básico Mensal',
      valor: 150.0,
      duracaoMeses: 1,
      diaVencimento: 10,
      taxaAdesao: 20.0,
    ),
    Trimestral(
      idPlano: 2,
      nome: 'Plano Trimestral',
      valor: 140.0,
      duracaoMeses: 3,
      diaVencimento: 10,
      descontoTrimestral: 10.0,
    ),
    Anual(
      idPlano: 3,
      nome: 'Plano Anual',
      valor: 130.0,
      duracaoMeses: 12,
      diaVencimento: 10,
      descontoAnual: 20.0,
    ),
  ];

  final List<Aluno> alunos = [];
  int proximoIdAluno = 6;
  int proximoIdMensalidade = 6;

  final nomeController = TextEditingController();
  final responsavelController = TextEditingController();
  final cpfController = TextEditingController();
  final telefoneController = TextEditingController();

  Professor? professorSelecionado;
  late Plano planoSelecionado;

  @override
  void initState() {
    super.initState();
    professorSelecionado = professores[0];
    planoSelecionado = planos[0];
    _inicializarDadosPadrao();
    carregar();
  }

  void _inicializarDadosPadrao() {
    final iniciais = [
      Aluno(
        idAluno: 1,
        nome: 'Gabriel Silva',
        dataNascimento: '10/05/2010',
        telefone: '22999991111',
        responsavel: 'Carlos Silva',
        cpfResponsavel: '12345678900',
        professor: professores[0],
        plano: planos[0],
      ),
      Aluno(
        idAluno: 2,
        nome: 'Emanuel Monteiro',
        dataNascimento: '15/08/2011',
        telefone: '22999992222',
        responsavel: 'Ana Monteiro',
        cpfResponsavel: '98765432100',
        professor: professores[0],
        plano: planos[1],
      ),
      Aluno(
        idAluno: 3,
        nome: 'Mariana Costa',
        dataNascimento: '22/03/2012',
        telefone: '22999993333',
        responsavel: 'Paulo Costa',
        cpfResponsavel: '11122233344',
        professor: professores[1],
        plano: planos[2],
      ),
      Aluno(
        idAluno: 4,
        nome: 'Lucas Oliveira',
        dataNascimento: '04/11/2009',
        telefone: '22999994444',
        responsavel: 'Juliana Oliveira',
        cpfResponsavel: '55566677788',
        professor: professores[1],
        plano: planos[0],
      ),
      Aluno(
        idAluno: 5,
        nome: 'Sofia Almeida',
        dataNascimento: '19/07/2013',
        telefone: '22999995555',
        responsavel: 'Marcos Almeida',
        cpfResponsavel: '99988877766',
        professor: null,
        plano: planos[1],
      ),
    ];

    for (int i = 0; i < iniciais.length; i++) {
      final aluno = iniciais[i];
      final plano = aluno.plano!;
      aluno.adicionarMensalidade(
        Mensalidade(
          idMensalidade: i + 1,
          valor: plano.calcularValorFinal(),
          dataVencimento: '10/12/2026',
          aluno: aluno,
          plano: plano,
        ),
      );
      alunos.add(aluno);
    }
  }

  Future<void> salvar() async {
    final prefs = await SharedPreferences.getInstance();
    final List mapas = [];
    for (final aluno in alunos) {
      mapas.add(aluno.toMap());
    }
    await prefs.setString('alunos_escolinha', jsonEncode(mapas));
    await prefs.setInt('proximoIdAluno', proximoIdAluno);
    await prefs.setInt('proximoIdMensalidade', proximoIdMensalidade);
  }

  Future<void> carregar() async {
    final prefs = await SharedPreferences.getInstance();
    final texto = prefs.getString('alunos_escolinha');
    if (texto == null) {
      return;
    }
    final List lista = jsonDecode(texto);
    setState(() {
      alunos.clear();
      for (final mapa in lista) {
        alunos.add(Aluno.fromMap(mapa));
      }
      proximoIdAluno = prefs.getInt('proximoIdAluno') ?? proximoIdAluno;
      proximoIdMensalidade =
          prefs.getInt('proximoIdMensalidade') ?? proximoIdMensalidade;
    });
  }

  void adicionar() {
    final nome = nomeController.text.trim();
    final responsavel = responsavelController.text.trim();
    final cpf = cpfController.text.trim();
    final telefone = telefoneController.text.trim();

    if (nome.isEmpty || responsavel.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Preencha o nome do aluno e do responsável.'),
        ),
      );
      return;
    }

    if (cpf.length < 11) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('CPF inválido: deve conter pelo menos 11 dígitos.'),
        ),
      );
      return;
    }

    final novoAluno = Aluno(
      idAluno: proximoIdAluno,
      nome: nome,
      dataNascimento: '01/01/2012',
      telefone: telefone.isEmpty ? 'Sem telefone' : telefone,
      responsavel: responsavel,
      cpfResponsavel: cpf,
      professor: professorSelecionado,
      plano: planoSelecionado,
    );

    novoAluno.adicionarMensalidade(
      Mensalidade(
        idMensalidade: proximoIdMensalidade,
        valor: planoSelecionado.calcularValorFinal(),
        dataVencimento: '10/12/2026',
        aluno: novoAluno,
        plano: planoSelecionado,
      ),
    );

    setState(() {
      alunos.add(novoAluno);
      proximoIdAluno++;
      proximoIdMensalidade++;
    });

    salvar();
    nomeController.clear();
    responsavelController.clear();
    cpfController.clear();
    telefoneController.clear();
  }

  IconData _iconePorModalidade(String? especialidade) {
    if (especialidade == 'Futebol') return Icons.sports_soccer;
    if (especialidade == 'Natação') return Icons.pool;
    return Icons.sports;
  }

  double _valorAluno(Aluno aluno) {
    if (aluno.mensalidades.isNotEmpty) {
      return aluno.mensalidades.first.valor;
    }
    return aluno.plano?.calcularValorFinal() ?? 0.0;
  }

  double get _somaMensalidades {
    double total = 0.0;
    for (final aluno in alunos) {
      total += _valorAluno(aluno);
    }
    return total;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Escolinha de Esportes'),
        backgroundColor: Colors.red,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            color: Colors.grey.shade900,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Total de Alunos: ${alunos.length}',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                Text(
                  'Receita Mensal: R\$ ${_somaMensalidades.toStringAsFixed(2)}',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Color.fromARGB(255, 175, 236, 76),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: nomeController,
                        style: const TextStyle(color: Colors.white),
                        decoration: const InputDecoration(
                          labelText: 'Nome do Aluno',
                          labelStyle: TextStyle(color: Colors.white70),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: TextField(
                        controller: telefoneController,
                        keyboardType: TextInputType.phone,
                        style: const TextStyle(color: Colors.white),
                        decoration: const InputDecoration(
                          labelText: 'Telefone',
                          labelStyle: TextStyle(color: Colors.white70),
                        ),
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: responsavelController,
                        style: const TextStyle(color: Colors.white),
                        decoration: const InputDecoration(
                          labelText: 'Responsável',
                          labelStyle: TextStyle(color: Colors.white70),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: TextField(
                        controller: cpfController,
                        keyboardType: TextInputType.number,
                        style: const TextStyle(color: Colors.white),
                        decoration: const InputDecoration(
                          labelText: 'CPF do Responsável',
                          labelStyle: TextStyle(color: Colors.white70),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(
                      child: DropdownButton<Professor?>(
                        isExpanded: true,
                        dropdownColor: Colors.grey.shade900,
                        style: const TextStyle(color: Colors.white),
                        value: professorSelecionado,
                        items: [
                          ...professores.map(
                            (p) => DropdownMenuItem<Professor?>(
                              value: p,
                              child: Text('${p.nome} (${p.especialidade})'),
                            ),
                          ),
                          const DropdownMenuItem<Professor?>(
                            value: null,
                            child: Text('Sem Professor'),
                          ),
                        ],
                        onChanged: (valor) {
                          setState(() {
                            professorSelecionado = valor;
                          });
                        },
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: DropdownButton<Plano>(
                        isExpanded: true,
                        dropdownColor: Colors.grey.shade900,
                        style: const TextStyle(color: Colors.white),
                        value: planoSelecionado,
                        items: planos
                            .map(
                              (pl) => DropdownMenuItem<Plano>(
                                value: pl,
                                child: Text(pl.nome),
                              ),
                            )
                            .toList(),
                        onChanged: (valor) {
                          if (valor != null) {
                            setState(() {
                              planoSelecionado = valor;
                            });
                          }
                        },
                      ),
                    ),
                    const SizedBox(width: 12),
                    ElevatedButton(
                      onPressed: adicionar,
                      child: const Text('Adicionar'),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: alunos.length,
              itemBuilder: (context, index) {
                final aluno = alunos[index];
                final nomeProf = aluno.professor?.nome ?? 'Sem Professor';
                final modalidade = aluno.professor?.especialidade ?? 'Geral';
                final nomePlano = aluno.plano?.nome ?? 'Sem Plano';
                final valorFinal = _valorAluno(aluno);
                final status = aluno.mensalidades.isNotEmpty
                    ? aluno.mensalidades.first.status
                    : 'Pendente';

                return Card(
                  color: Colors.grey.shade900,
                  child: ListTile(
                    leading: Icon(
                      _iconePorModalidade(aluno.professor?.especialidade),
                      color: Colors.redAccent,
                    ),
                    title: Text(
                      aluno.nome,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    subtitle: Text(
                      '$modalidade ($nomeProf) · $nomePlano · $status',
                      style: const TextStyle(color: Colors.white70),
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          'R\$ ${valorFinal.toStringAsFixed(2)}',
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete, color: Colors.white70),
                          onPressed: () async {
                            final confirmou = await showDialog<bool>(
                              context: context,
                              builder: (context) => AlertDialog(
                                title: const Text('Excluir aluno?'),
                                content: Text(
                                  '${aluno.nome} será removido da escolinha.',
                                ),
                                actions: [
                                  TextButton(
                                    onPressed: () =>
                                        Navigator.pop(context, false),
                                    child: const Text('Cancelar'),
                                  ),
                                  TextButton(
                                    onPressed: () =>
                                        Navigator.pop(context, true),
                                    child: const Text('Excluir'),
                                  ),
                                ],
                              ),
                            );
                            if (confirmou == true) {
                              setState(() {
                                alunos.removeAt(index);
                              });
                              salvar();
                            }
                          },
                        ),
                      ],
                    ),
                    onTap: () async {
                      await Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => TelaDetalhes(
                            aluno: aluno,
                            professores: professores,
                          ),
                        ),
                      );
                      setState(() {});
                      salvar();
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}