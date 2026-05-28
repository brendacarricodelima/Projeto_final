import 'package:flutter/material.dart';

class TelaHemo extends StatelessWidget {
  const TelaHemo({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: const Color(0xffFCEFF5),

      appBar: AppBar(
        title: const Text("Hemocentros"),
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 248, 187, 187),
      ),

      body: ListView(

        padding: const EdgeInsets.all(20),

        children: [

          Container(

            padding: const EdgeInsets.all(20),

            decoration: BoxDecoration(
              color: Colors.white,

              borderRadius: BorderRadius.circular(20),

              boxShadow: const [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 6,
                )
              ],
            ),

            child: Column(

              crossAxisAlignment: CrossAxisAlignment.start,

              children: [

                const Center(
                  child: Icon(
                    Icons.location_on,
                    color: Color.fromARGB(255, 209, 107, 107),
                    size: 80,
                  ),
                ),

                const SizedBox(height: 20),

                const Center(
                  child: Text(
                    "Hemocentros Próximos",

                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Color.fromARGB(255, 194, 24, 24),
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                const Text(
                  "Confira alguns hemocentros disponíveis para realizar sua doação de sangue.",

                  style: TextStyle(
                    fontSize: 16,
                  ),
                ),

                const SizedBox(height: 30),

                Container(

                  padding: const EdgeInsets.all(15),

                  decoration: BoxDecoration(
                    color: const Color(0xffFFF4F8),

                    borderRadius: BorderRadius.circular(15),
                  ),

                  child: const Column(

                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [

                      Text(
                        "Hemocentro Regional de Caxias do Sul (HEMOCS)",

                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Color.fromARGB(255, 194, 24, 24),
                        ),
                      ),

                      SizedBox(height: 10),

                      Text("Rua Ernesto Alves, 2260 - Centro"),
                      SizedBox(height: 5),

                      Text("(54) 3290-4580"),
                      SizedBox(height: 5),

                        Text("Segunda à Sexta: 08h15 às 16h45"),
                        SizedBox(height: 5),
                        Text("Sábado: 08h às 12h"),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                Container(

                  padding: const EdgeInsets.all(15),

                  decoration: BoxDecoration(
                    color: const Color(0xffFFF4F8),

                    borderRadius: BorderRadius.circular(15),
                  ),

                  child: const Column(

                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [

                      Text(
                        "Hemovita Banco de Sangue",

                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Color.fromARGB(255, 194, 24, 24),
                        ),
                      ),

                      SizedBox(height: 10),

                      Text("Rua Bento Gonçalves, 2449"),
                      SizedBox(height: 5),

                      Text("(54) 3028-8010"),
                      SizedBox(height: 5),

                      Text("Segunda à Sabado: 08h15 às 17h"),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                Container(

                  padding: const EdgeInsets.all(15),

                  decoration: BoxDecoration(
                    color: const Color(0xffFFF4F8),

                    borderRadius: BorderRadius.circular(15),
                  ),

                  child: const Column(

                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [

                      Text(
                        "Hospital Geral",

                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Color.fromARGB(255, 194, 24, 24),
                        ),
                      ),

                      SizedBox(height: 10),

                      Text("Rua Professor Antônio Vignoli, 255"),
                      SizedBox(height: 5),

                      Text("(54) 3218-7200"),
                      SizedBox(height: 5),

                      Text("Atendimento hospitalar"),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}