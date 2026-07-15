import 'package:flutter/material.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {

_recuperarCep(){
http.Response.respose;

  String url = "https://viacep.com.br/ws/01001000/json/";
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
            ElevatedButton(
              onPressed: () {
                print("Botão clicado!");
              },
              child: const Text("Clique aqui"),
            ),
          ],
        ),
      ),
    );
  }
}