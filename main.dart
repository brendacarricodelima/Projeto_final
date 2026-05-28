import 'package:flutter/material.dart';
import 'homepage.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      themeMode: ThemeMode.system,
      theme: ThemeData(
      brightness: Brightness.light,
      primarySwatch: Colors.red,
      ),

      darkTheme: ThemeData(
      brightness: Brightness.dark,
      primarySwatch: Colors.red,
      scaffoldBackgroundColor: const Color(0xff121212),
      ),

      home: const TelaLogin(),
    );
  }
}

class TelaLogin extends StatefulWidget {
  const TelaLogin({super.key});

  @override
  State<TelaLogin> createState() => _TelaLoginState();
}

class _TelaLoginState extends State<TelaLogin> {

  TextEditingController emailController = TextEditingController();
  TextEditingController senhaController = TextEditingController();
  TextEditingController idadeController = TextEditingController();
  TextEditingController tipoController = TextEditingController();
  TextEditingController localizacaoController = TextEditingController();

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: const Color.fromARGB(255, 255, 255, 255),
      appBar: AppBar(
      title: const Text("Login"),
      centerTitle: true,
      backgroundColor: const Color.fromARGB(255, 248, 187, 187),
      ),

      body: Center(
      child: SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(20),
      boxShadow: const [
        BoxShadow(
        color: Colors.black12,
        blurRadius: 8,
        )
      ],
    ),

            child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [

            const Icon(
              Icons.person,
              color: Color.fromARGB(255, 236, 143, 143),
              size: 70,
              ),

            const SizedBox(height: 15),

                const Text(
                "Bem-vindo",
                style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Color.fromARGB(255, 209, 107, 107),
                ),
              ),

                const SizedBox(height: 25),

                TextField(
                  controller: emailController,
                  decoration: InputDecoration(
                  labelText: "Email",
                  filled: true,
                  fillColor: const Color(0xffFFF4F8),
                  prefixIcon: const Icon(
                    Icons.email,
                    color: Color.fromARGB(255, 209, 107, 107),
                    ),

                    border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                TextField(
                  controller: senhaController,
                  obscureText: true,
                  decoration: InputDecoration(
                  labelText: "Senha",
                  filled: true,
                  fillColor: const Color(0xffFFF4F8),
                  prefixIcon: const Icon(
                      Icons.lock,
                      color: Color.fromARGB(255, 209, 107, 107),
                      ),

                    border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                TextField(
                  controller: idadeController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                  labelText: "Idade",
                  filled: true,
                  fillColor: const Color(0xffFFF4F8),
                  prefixIcon: const Icon(
                      Icons.badge,
                      color: Color.fromARGB(255, 209, 107, 107),
                      ),

                    border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                TextField(
                  controller: tipoController,
                  decoration: InputDecoration(
                  labelText: "Tipo Sanguíneo",
                  filled: true,
                  fillColor: const Color(0xffFFF4F8),
                  prefixIcon: const Icon(
                      Icons.favorite,
                      color: Color.fromARGB(255, 209, 107, 107),
                      ),

                    border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                TextField(
                  controller: localizacaoController,
                  decoration: InputDecoration(
                  labelText: "Localização",
                  filled: true,
                  fillColor: const Color(0xffFFF4F8),
                  prefixIcon: const Icon(
                      Icons.location_on,
                      color: Color.fromARGB(255, 209, 107, 107),
                    ),

                    border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),

                const SizedBox(height: 25),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 244, 143, 143),
                  padding: const EdgeInsets.all(15),
                  ),

                    onPressed: () {

                      int idade =
                          int.tryParse(idadeController.text) ?? 0;

                      if(
                        emailController.text.isNotEmpty &&
                        senhaController.text.isNotEmpty &&
                        idade >= 16
                      ){

                        Navigator.push(

                          context,

                          MaterialPageRoute(
                            builder: (context) => const HomePage(),
                          ),
                        );
                      }
                    },

                    child: const Text(
                      "Entrar",

                      style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

