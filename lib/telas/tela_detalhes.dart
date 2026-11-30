import 'package:flutter/material.dart';
import '../models/aluno.dart';
import '../models/professor.dart';

class TelaDetalhes extends StatefulWidget {
  final Aluno aluno;
  final List<Professor> professores;

  const TelaDetalhes({
    super.key,
    required this.aluno,
    required this.professores,
  });

  @override
  State<TelaDetalhes> createState() => _TelaDetalhesState();
}

class _TelaDetalhesState extends State<TelaDetalhes> {
  void _alternarProfessor() {
    setState(() {
      final atual = widget.aluno.professor;
      if (atual == null) {
        widget.aluno.alterarProfessor(widget.professores[0]);
      } else if (atual.idProfessor == widget.professores[0].idProfessor &&
          widget.professores.length > 1) {
        widget.aluno.alterarProfessor(widget.professores[1]);
      } else {
        widget.aluno.alterarProfessor(null);
      }
    });
  }

  void _aplicarDescontoIrmao() {
    if (widget.aluno.mensalidades.isEmpty) return;
    setState(() {
      widget.aluno.mensalidades.first.aplicarDescontoIrmao(10.0);
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Desconto de irmão (10%) aplicado!')),
    );
  }

  void _registarPagamento() {
    if (widget.aluno.mensalidades.isEmpty) return;
    setState(() {
      widget.aluno.mensalidades.first.registrarPagamento('30/11/2026');
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Pagamento registrado com sucesso!')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final aluno = widget.aluno;
    final mensalidade =
        aluno.mensalidades.isNotEmpty ? aluno.mensalidades.first : null;
    final valorAtual =
        mensalidade?.valor ?? aluno.plano?.calcularValorFinal() ?? 0.0;

    return Scaffold(
      appBar: AppBar(
        title: Text(aluno.nome),
        backgroundColor: Colors.red,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'ID do Aluno: ${aluno.idAluno}',
              style: const TextStyle(fontSize: 16, color: Colors.white70),
            ),
            const SizedBox(height: 8),
            Text(
              'Data de Nascimento: ${aluno.dataNascimento}',
              style: const TextStyle(fontSize: 18),
            ),
            Text(
              'Telefone: ${aluno.telefone}',
              style: const TextStyle(fontSize: 18),
            ),
            Text(
              'Responsável: ${aluno.responsavel} (CPF: ${aluno.cpfResponsavel})',
              style: const TextStyle(fontSize: 18),
            ),
            const Divider(height: 24),
            Text(
              'Professor: ${aluno.professor?.nome ?? 'Sem Professor'}',
              style: const TextStyle(fontSize: 18),
            ),
            Text(
              'Modalidade: ${aluno.professor?.especialidade ?? 'Geral'}',
              style: const TextStyle(fontSize: 18),
            ),
            Text(
              'Plano: ${aluno.plano?.nome ?? 'Sem Plano'}',
              style: const TextStyle(fontSize: 18),
            ),
            const Divider(height: 24),
            Text(
              'Mensalidade: R\$ ${valorAtual.toStringAsFixed(2)}',
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            Text(
              'Estado: ${mensalidade?.status ?? 'Sem cobrança'}'
              '${mensalidade?.dataPagamento != null ? ' (Pago em ${mensalidade!.dataPagamento})' : ''}',
              style: TextStyle(
                fontSize: 18,
                color: mensalidade?.status == 'Pago'
                    ? Colors.greenAccent
                    : Colors.orangeAccent,
              ),
            ),
            const SizedBox(height: 24),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                ElevatedButton.icon(
                  onPressed: _alternarProfessor,
                  icon: const Icon(Icons.swap_horiz),
                  label: const Text('Alterar Professor'),
                ),
                ElevatedButton.icon(
                  onPressed: _aplicarDescontoIrmao,
                  icon: const Icon(Icons.percent),
                  label: const Text('Desconto Irmão (10%)'),
                ),
                ElevatedButton.icon(
                  onPressed: mensalidade?.status == 'Pago'
                      ? null
                      : _registarPagamento,
                  icon: const Icon(Icons.check_circle),
                  label: const Text('Registrar Pagamento'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}