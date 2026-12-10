import 'package:flutter/material.dart';

import 'api.dart';
import 'leitura.dart';

class ResultadoScreen extends StatefulWidget {
  final String nomeOperador;

  const ResultadoScreen({super.key, required this.nomeOperador});

  @override
  State<ResultadoScreen> createState() => _ResultadoScreenState();
}

class _ResultadoScreenState extends State<ResultadoScreen> {
  late final Future<List<Leitura>> _futuro;

  @override
  void initState() {
    super.initState();
    _futuro = buscarLeituras();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('São José dos Campos - Vento')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              'Operador: ${widget.nomeOperador}',
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
          Expanded(
            child: FutureBuilder<List<Leitura>>(
              future: _futuro,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (snapshot.hasError) {
                  return Center(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Text(
                        'Erro ao carregar a previsão: ${snapshot.error}',
                        textAlign: TextAlign.center,
                      ),
                    ),
                  );
                }
                final leituras = snapshot.data!;
                return ListView.builder(
                  itemCount: leituras.length,
                  itemBuilder: (context, index) {
                    final leitura = leituras[index];
                    return ListTile(
                      leading: const Icon(Icons.air),
                      title: Text(leitura.hora.substring(11)),
                      trailing: Text('${leitura.valor} ${leitura.unidade}'),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}