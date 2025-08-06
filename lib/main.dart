import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    http.get(Uri.https("api.restful-api.dev","/objects"),).then((value) => print(value.body));
    return const MaterialApp(
      home: Scaffold(body: Center(child: Text("Rodando"))),
    );
  }
}
