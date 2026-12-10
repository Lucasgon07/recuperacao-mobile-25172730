# Monitor da Unidade - Previsão de Vento

App web mobile feito em Flutter que consulta a previsão de vento hora a hora
(`wind_speed_10m`) de São José dos Campos (latitude -23.18, longitude -45.88)
usando a API Open-Meteo. O operador informa o nome e consulta as 24 horas do dia,
para planejar atividades externas como içamento de carga e trabalho em altura.

Autor: Lucas Azeredo Gonçalves - RA 25172730

## Como executar

```bash
flutter pub get
flutter run -d chrome
```

## Link publicado

https://recuperacao-mobile-25172730.vercel.app/

## Testes

| # | Teste | Resultado esperado | Resultado obtido |
|---|-------|--------------------|------------------|
| 1 | Nome vazio e toque em "Consultar previsão" | Mensagem "Informe o nome do operador" e a tela não muda | Apareceu a mensagem "Informe o nome do operador" e a tela não mudou |
| 2 | Nome válido (ex.: "Lucas") | Abre a tela de resultado com "Operador: Lucas" e a lista das 24 horas com valor e unidade | Abriu a tela com "Operador: Lucas" e a lista das 24 horas em km/h |
| 3 | Sem internet (DevTools > Network > Offline) | Mensagem de erro na tela, sem travar | Apareceu a mensagem "Erro ao carregar a previsão..." e o app não travou |