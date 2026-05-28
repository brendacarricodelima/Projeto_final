import 'package:flutter/material.dart';

class TelaAgendamento extends StatefulWidget {
  const TelaAgendamento({super.key});

  @override
  State<TelaAgendamento> createState() => _TelaAgendamentoState();
}

class _TelaAgendamentoState extends State<TelaAgendamento> {

  DateTime? dataSelecionada;
  Future<void> selecionarData() async {

    DateTime? novaData = await showDatePicker(
    context: context,
    initialDate: DateTime.now(),
    firstDate: DateTime(2025),
    lastDate: DateTime(2030),
    );

    if(novaData != null){
        setState(() {
        dataSelecionada = novaData;
      }
    );
  }
}

  @override
  Widget build(BuildContext context) {

    return Scaffold(
    backgroundColor: const Color(0xffFCEFF5),
    appBar: AppBar(
    title: const Text("Agendamento"),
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
            children: [

                const Icon(
                  Icons.calendar_month,
                  color: Color.fromARGB(255, 236, 143, 143),
                  size: 80,
                  ),

                const SizedBox(height: 20),

                const Text(
                  "Agende sua Doação",
                  style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Color.fromARGB(255, 209, 107, 107),
                ),
              ),

                const SizedBox(height: 20),

                const Text(
                  "Escolha uma data disponível para realizar sua doação de sangue.",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                  fontSize: 16,
                  ),
                ),

                const SizedBox(height: 30),

                Text(
                dataSelecionada == null
                ? "Nenhuma data selecionada"
                : "Data: ${dataSelecionada!.day}/${dataSelecionada!.month}/${dataSelecionada!.year}",
                style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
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

                    onPressed: selecionarData,
                    child: const Text(
                      "Selecionar Data",
                        style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        ),
                      ),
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
                        "Informações Importantes",
                        style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        ),
                      ),

                    SizedBox(height: 15),
                      Text(
                        "• Compareça no horário agendado"),
                      SizedBox(height: 5),

                      Text(
                        "• Leve documento com foto"),
                      SizedBox(height: 5),

                      Text(
                        "• Esteja bem alimentado"),
                      SizedBox(height: 5),

                      Text(
                        "• Durma bem antes da doação"),
                      SizedBox(height: 5),

                      Text(
                        "• Evite bebidas alcoólicas"),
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