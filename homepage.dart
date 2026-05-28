import 'package:flutter/material.dart';
import 'doações.dart';
import 'Agendamento.dart';
import 'Hemo.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Doação de Sangue',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
      primaryColor: const Color.fromARGB(255, 233, 30, 30),
    ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String titulo = "Início";
    void alterarPagina(String novoTitulo) {
    setState(() {
      titulo = novoTitulo;
    }
  );
      Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
    backgroundColor: const Color(0xffFCEFF5),
    appBar: AppBar(
    title: Text(titulo),
    backgroundColor: const Color.fromARGB(255, 248, 187, 187),
      ),

      drawer: Drawer(
      child: ListView(
      children: [

      const DrawerHeader(
      decoration: BoxDecoration(
      color: Color.fromARGB(255, 244, 143, 143),
      ),

      child: Text(
      "Banco de Sangue",
      style: TextStyle(
      color: Colors.white,
      fontSize: 20,
      ),
    ),
  ),

      ListTile(
        leading: const Icon(Icons.home),
        title: const Text("Início"),
        onTap: () => alterarPagina("Início"),
      ),

      ListTile(

  leading: const Icon(Icons.favorite),

  title: const Text("Doações"),

  onTap: () {

    Navigator.push(

      context,

      MaterialPageRoute(
        builder: (context) => const TelaDoacoes()
      ),
    );
  },
),
    

      ListTile(

  leading: const Icon(Icons.calendar_today),

  title: const Text("Agendamento"),

  onTap: () {

    Navigator.push(

      context,

      MaterialPageRoute(
        builder: (context) => const TelaAgendamento(),
      ),
    );
  },
),

      ListTile(

        leading: const Icon(Icons.location_on),

        title: const Text("Hemocentros"),

        onTap: () {

          Navigator.push(

            context,

            MaterialPageRoute(
              builder: (context) => const TelaHemo(),
            ),
          );
        },
      ),
    ],
  ),
),

body: const Center(

  child: Text(
    "Doe sangue, salve vidas",

    style: TextStyle(
      fontSize: 22,
      fontWeight: FontWeight.bold,
      color: Color.fromARGB(255, 240, 98, 98),
    ),
  ),
),

bottomNavigationBar: Container(

  height: 50,

  color: const Color.fromARGB(255, 244, 143, 143),

  child: const Center(

    child: Text(
      "2026 Banco de Sangue - Todos os direitos reservados",

      style: TextStyle(
        color: Colors.white,
      ),
    ),
  ),
)
);
}
}