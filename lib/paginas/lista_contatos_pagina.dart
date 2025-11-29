import 'package:flutter/material.dart';
import '../modelos/contato.dart';
import '../servicos/contato_servico.dart';

class ListaContatosPagina extends StatefulWidget {
  const ListaContatosPagina({super.key});

  @override
  State<ListaContatosPagina> createState() => _ListaContatosPaginaState();
}

class _ListaContatosPaginaState extends State<ListaContatosPagina> {
  final ContatoServico _servico = ContatoServico();
  late Future<List<Contato>> _futureContatos;

  @override
  void initState() {
    super.initState();
    _carregarContatos();
  }

  void _carregarContatos() {
    _futureContatos = _servico.buscarContatos();
  }

  void _recarregar() {
    setState(() {
      _carregarContatos();
    });
  }

  Future<void> _abrirNovoContato() async {
    final resultado = await Navigator.pushNamed(context, '/novo-contato');
    if (resultado == true) {
      _recarregar();
    }
  }

  Future<void> _abrirEditarContato(Contato contato) async {
    final resultado = await Navigator.pushNamed(
      context,
      '/editar-contato',
      arguments: contato,
    );
    if (resultado == true) {
      _recarregar();
    }
  }

  Future<void> _deletarContato(Contato contato) async {
    final confirmar = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Excluir contato'),
        content: Text('Deseja excluir ${contato.nome}?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancelar'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Excluir'),
          ),
        ],
      ),
    );

    if (confirmar != true) return;

    try {
      await _servico.deletarContato(contato.id);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Contato excluído com sucesso.')),
      );
      _recarregar();
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Erro ao excluir: $e')),
      );
    }
  }

  Widget _buildItem(Contato contato) {
    return ListTile(
      leading: const Icon(Icons.person),
      title: Text(contato.nome),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(contato.telefone),
          if (contato.email.isNotEmpty) Text(contato.email),
        ],
      ),
      isThreeLine: true,
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: () => _abrirEditarContato(contato),
          ),
          IconButton(
            icon: const Icon(Icons.delete),
            onPressed: () => _deletarContato(contato),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Contatos (Xano)'),
      ),
      body: FutureBuilder<List<Contato>>(
        future: _futureContatos,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(
              child: Text('Erro: ${snapshot.error}'),
            );
          }

          final contatos = snapshot.data ?? [];

          if (contatos.isEmpty) {
            return const Center(
              child: Text('Nenhum contato cadastrado.'),
            );
          }

          return ListView.builder(
            itemCount: contatos.length,
            itemBuilder: (_, index) {
              final contato = contatos[index];
              return _buildItem(contato);
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _abrirNovoContato,
        child: const Icon(Icons.add),
      ),
    );
  }
}
