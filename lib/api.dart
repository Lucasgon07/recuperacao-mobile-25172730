import 'dart:convert';

import 'package:http/http.dart' as http;

import 'leitura.dart';

const String cidade = 'São José dos Campos';
const double latitude = -23.18;
const double longitude = -45.88;
const String variavel = 'wind_speed_10m';

Future<List<Leitura>> buscarLeituras() async {
  final url = Uri.parse(
    'https://api.open-meteo.com/v1/forecast'
    '?latitude=$latitude'
    '&longitude=$longitude'
    '&hourly=$variavel'
    '&forecast_days=1'
    '&timezone=America/Sao_Paulo',
  );

  final resposta = await http.get(url);

  if (resposta.statusCode != 200) {
    throw Exception('Falha na API. Status code: ${resposta.statusCode}');
  }

  final dados = jsonDecode(resposta.body);
  final horas = dados['hourly']['time'] as List;
  final valores = dados['hourly'][variavel] as List;
  final unidade = dados['hourly_units'][variavel] as String;

  final leituras = <Leitura>[];
  for (var i = 0; i < horas.length; i++) {
    leituras.add(
      Leitura(
        hora: horas[i] as String,
        valor: (valores[i] as num).toDouble(),
        unidade: unidade,
      ),
    );
  }
  return leituras;
}