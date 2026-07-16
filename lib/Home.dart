import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final TextEditingController _controlerCep = TextEditingController();

  String _resultado = "Resultado";

  void _recuperarCep() async {
    String cepDigitado = _controlerCep.text;
    String url = "https://viacep.com.br/ws/$cepDigitado/json/";

    http.Response response = await http.get(Uri.parse(url));

    Map<String, dynamic> retorno = jsonDecode(response.body);

    String logradouro = retorno["logradouro"];
    String complemento = retorno["complemento"];
    String bairro = retorno["bairro"];
    String localidade = retorno["localidade"];

    setState(() {
      _resultado = "$logradouro\n$complemento\n$bairro\n$localidade";
    });
  }

  @override
  void dispose() {
    _controlerCep.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Consumo de serviço web"),
      ),
      body: Container(
        padding: const EdgeInsets.all(40),
        child: Column(
          children: [
            TextField(
              controller: _controlerCep,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Digite o CEP (Ex: 01001000)",
              ),
              style: const TextStyle(
                fontSize: 20,
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _recuperarCep,
              child: const Text("Clique aqui"),
            ),
            const SizedBox(height: 20),
            Text(_resultado),
          ],
        ),
      ),
    );
  }
}