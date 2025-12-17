import 'package:flutter/material.dart';

class WaveHomePage extends StatelessWidget {
  const WaveHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          children: [
            Stack(
              children: [
                Container(
                  height: 360,
                  color: Colors.blueAccent.shade400,
                ),
                SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                    child: Row(
                      children: const [
                        Icon(Icons.settings, color: Colors.white, size: 32),
                      ],
                    ),
                  ),
                ),
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: 0,
                  child: Container(
                    height: 80,
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(40),
                        topRight: Radius.circular(40),
                      ),
                    ),
                  ),
                ),
                Positioned(
                  top: 105,
                  left: 0,
                  right: 0,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: const [
                      Text("25.000",
                          style: TextStyle(
                              fontSize: 40,
                              fontWeight: FontWeight.bold,
                              color: Colors.white)),
                      Text("F", style: TextStyle(color: Colors.white, fontSize: 26)),
                      SizedBox(width: 8),
                      Icon(Icons.remove_red_eye_rounded, size: 32, color: Colors.white),
                    ],
                  ),
                ),
                Positioned(
                  left: 0,
                right: 0,
                child: Column(
                  children: [
                    const SizedBox(height: 160),
                    Image.asset(
                      "assets/images/carte wave.png",
                      width: 350,
                      height: 200,fit:BoxFit.contain,
                    )
                  ],
                ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: GridView.count(
                shrinkWrap: true,// permet de ramener les icones à la ligne suivante
                crossAxisCount: 4,
                physics: const NeverScrollableScrollPhysics(),
                children: [
                  Column(
                    children: [
                      Container(
                        height: 66,
                        width: 80,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,color: Colors.blue.shade50),
                        child: const Icon(Icons.person,size: 48,color: Colors.indigo),
                      ),
                      SizedBox(height: 4),
                      const Text("Transfert"),
                    ],
                  ),
                  Column(
                    children: [
                      Container(
                        height: 66,
                        width: 80,
                        decoration: BoxDecoration(
                            shape: BoxShape.circle,color: Colors.yellow.shade100),
                        child:Center(
                        child: Image.asset("assets/icones/panier.png",width: 48,height: 48),
                      ),
                      ),
                      SizedBox(height: 4),
                      const Text("Paiements"),
                    ],
                  ),
                  Column(
                    children: [
                      Container(
                        height: 66,
                        width: 80,
                        decoration: BoxDecoration(
                            shape: BoxShape.circle,color: Colors.blue.shade50),
                        child: const Icon(Icons.phone_android_sharp,size: 48,
                            color: Colors.lightBlue),
                      ),
                      SizedBox(height: 4),
                      const Text("Crédit"),
                    ],
                  ),
                  Column(
                    children: [
                      Container(
                        height: 66,
                        width: 80,
                        decoration: BoxDecoration(
                            shape: BoxShape.circle,color: Colors.red.shade100),
                        child:Center(
                        child: Image.asset("assets/icones/banq_wave.png",width: 48,height: 48,),
                      ),
                      ),
                      SizedBox(height: 4),
                      const Text("Banque"),
                    ],
                  ),
                  Column(
                    children: [
                      Container(
                        height: 72,
                        width: 80,
                        decoration: BoxDecoration(
                            shape: BoxShape.circle,color: Colors.purple.shade50),
                        child: const Icon(Icons.credit_card,size: 48,color: Colors.purple),
                      ),
                      SizedBox(height: 4),
                      const Text("Carte"),
                    ],
                  ),
                  Column(
                    children: [
                      Container(
                        height: 72,
                        width: 80,
                        decoration: BoxDecoration(
                            shape: BoxShape.circle,color: Colors.greenAccent.shade100),
                        child: Center(
                          child: Image.asset("assets/icones/cadeaux_wave.png",width: 48,height: 48),
                        ),
                      ),
                      SizedBox(height: 4),
                      const Text("Cadeaux"),
                    ],
                  ),
                  Column(
                    children: [
                      Container(
                        height: 72,
                        width: 80,
                        decoration: BoxDecoration(
                            shape: BoxShape.circle,color: Colors.pink.shade50),
                        child:Center(
                          child: Image.asset("assets/icones/coffre_wave.png",width: 48,height: 48),
                        ),
                      ),
                      SizedBox(height: 4),
                      const Text("Coffre"),
                    ],
                  ),
                  Column(
                    children: [
                      Container(
                        height: 72,
                        width: 80,
                        decoration: BoxDecoration(
                            shape: BoxShape.circle,color: Colors.orange.shade100),
                        child: const Icon(Icons.directions_bus,size: 48,color: Colors.orange),
                      ),
                      SizedBox(height: 4),
                      const Text("Transport"),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(height: 8),
            Center(
              child: Container(
                height: 10,
                width: 460,
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(50),
                ),
              ),
            ),
            transactionItem(
              title: "A X 77 777 77 77",
              date: "29/nov ,14:32",
              amount: "-5 000 F",
            ),
            transactionItem(
              title: "De mmmm 76 776 76 76",
              date: "12/jun , 19:10",
              amount: "+10 000 F",
            ),
            transactionItem(
              title: "Retrait",
              date: "22/avr ,12:45",
              amount: "-2 500 F",
            ),
            transactionItem(
              title: "Transfert depuis coffre - imprévus",
              date: "02/avr ,21:23",
              amount: "10 000 F",
            ),
            transactionItem(
              title: "Paiement shop",
              date: "04/mar ,11:45",
              amount: "3 260 F",
            ),
          ],
        ),
      ),
    );
  }
}
Widget transactionItem({
  required String title,
  required String date,
  required String amount,
}) {
  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
    child: Container(
      padding: const EdgeInsets.all(12),
      child: Row(
        children: [
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,color: Colors.indigoAccent,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  date,
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey.shade600,
                  ),
                ),
              ],
            ),
          ),
          Text(
            amount,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 14,
            ),
          ),
        ],
      ),
    ),
  );
}


