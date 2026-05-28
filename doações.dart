import 'package:flutter/material.dart';

class TelaDoacoes extends StatelessWidget {
  const TelaDoacoes({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: const Color(0xffFCEFF5),
      appBar: AppBar(
      title: const Text("Doações"),
      centerTitle: true,
      backgroundColor: const Color(0xffF8BBD0),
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
                Icons.favorite,
                color: Color.fromARGB(255, 236, 143, 143),
                size: 80,
                ),
              ),

                const SizedBox(height: 20),

                const Center(
                  child: Text(
                  "Doe Sangue",
                  style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: Color.fromARGB(255, 209, 107, 107),
                  ),
                ),
              ),

                const SizedBox(height: 20),

                const Text(
                  "A doação de sangue é um ato de solidariedade que pode salvar muitas vidas. Hospitais e bancos de sangue precisam constantemente de doadores para ajudar pacientes em cirurgias, tratamentos, acidentes e emergências.",
                  style: TextStyle(
                  fontSize: 16,
                  ),
                ),

                const SizedBox(height: 25),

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
                        "Requisitos para Doação",
                        style: TextStyle(     
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Color.fromARGB(255, 194, 24, 24),
                        ),
                      ),

                      SizedBox(height: 15),

                      Text("• Ter no mínimo 16 anos"),
                      SizedBox(height: 5),

                      Text("• Pessoas menores de 18 anos devem possuir autorização"),
                      SizedBox(height: 5),

                      Text("• Estar em boas condições de saúde"),
                      SizedBox(height: 5),

                      Text("• Pesar mais de 50kg"),
                      SizedBox(height: 5),

                      Text("• Estar descansado"),
                      SizedBox(height: 5),

                      Text("• Estar alimentado"),
                      SizedBox(height: 5),

                      Text("• Levar documento oficial com foto"),
                      SizedBox(height: 5),

                      Text("• Não consumir bebida alcoólica antes da doação"),
                    ],
                  ),
                ),

                const SizedBox(height: 25),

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
                  "Importância da Doação",
                  style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Color.fromARGB(255, 194, 24, 24),
                  ),
                ),

                  SizedBox(height: 15),

                  Text(
                  "A doação de sangue ajuda milhares de pessoas diariamente. Uma única bolsa de sangue pode salvar até quatro vidas. A doação é segura, rápida e muito importante para hospitais e centros médicos.",
                  ),

                  SizedBox(height: 10),

                  Text(
                  "Muitas pessoas dependem de transfusões de sangue para tratamentos de doenças, acidentes graves, cirurgias e atendimentos de emergência.",
                  ),
                ],
              ),
            ),

                const SizedBox(height: 25),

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
                  "Cuidados Após a Doação",
                  style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Color.fromARGB(255, 194, 24, 24),
                  ),
                ),

                  SizedBox(height: 15),

                  Text(
                    "• Beber bastante água"),
                  SizedBox(height: 5),

                  Text(
                    "• Evitar esforço físico"),
                  SizedBox(height: 5),

                  Text(
                    "• Não fumar por algumas horas"),
                  SizedBox(height: 5),

                  Text(
                    "• Manter boa alimentação"),
                  SizedBox(height: 5),

                  Text(
                    "• Descansar caso sinta tontura"),
                    ],
                  ),
                ),

                const SizedBox(height: 30),

                const Center(

                  child: Text(
                    "Sua doação pode salvar vidas ",
                    style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color.fromARGB(255, 209, 107, 107),
                  ),
                ),
              )
            ],
          ),
        ),
      ],
    ),
  );
}
}
