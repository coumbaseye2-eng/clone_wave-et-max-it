import 'package:flutter/material.dart';

class MaxItHomePage extends StatelessWidget {
  const MaxItHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Column(
                      children: [
                        Container(
                          height: 48,
                          width: 48,
                          decoration: BoxDecoration(
                            color: Colors.orange.shade800,
                            borderRadius: BorderRadius.circular(24),
                          ),
                          child: Icon(Icons.menu, color: Colors.white, size: 32),
                        ),
                        const SizedBox(height: 8),
                        Text("MENU", style: TextStyle(color: Colors.white, fontSize: 12),
                        ),
                      ],
                    ),
                    Column(
                      children: [
                        const Text("COUMBA", style: TextStyle(
                            color: Colors.white, fontWeight: FontWeight.bold,
                            fontSize: 18),
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            Text("77 906 40 67", style: TextStyle(
                                color: Colors.orange, fontWeight: FontWeight.bold, fontSize: 16,
                              ),
                            ),
                            SizedBox(width: 8),
                            Icon(Icons.keyboard_arrow_down, color: Colors.white),
                          ],
                        ),
                      ],
                    ),
                    Icon(Icons.search, color: Colors.white,size: 28),
                  ],
                ),
                const SizedBox(height: 24),
                Stack(
                  children: [
                    Align(
                      alignment: Alignment.topRight,
                      child: Container(
                        width: 340,
                        height: 140,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(50),
                            bottomLeft: Radius.circular(50),
                          ),
                          gradient: LinearGradient(
                            colors: [
                              Colors.orange.shade900,
                              Colors.orange.shade600,
                              Colors.green.shade600,
                              Colors.blue.shade600,
                            ],
                          ),
                        ),
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.all(16),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Icon(Icons.remove_red_eye_outlined, color: Colors.white),
                                    SizedBox(width: 8),
                                    Text("---", style: TextStyle(fontSize: 30,
                                        fontWeight: FontWeight.bold,color: Colors.white),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 40),
                                Row(
                                  children: [
                                    Text("Voir l'historique", style: TextStyle(
                                        color: Colors.white, fontSize: 16),),
                                    const SizedBox(width: 8),
                                    Icon(Icons.arrow_forward, color: Colors.white,size: 16),
                                  ],
                                ),
                                const SizedBox(height: 40),
                                Row(
                                  children: [
                                    Icon(Icons.phone_callback_outlined, color: Colors.white,size: 32),
                                    const SizedBox(width: 8),
                                    Text("Crédit", style: TextStyle(color: Colors.white, fontSize: 24),),
                                    const SizedBox(width: 162),
                                    Icon(Icons.arrow_forward,size: 32,color: Colors.white,),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          Column(
                            children: [
                              Container(
                                width: 60,
                                height: 60,
                                decoration: BoxDecoration(color: Colors.orange,
                                  borderRadius: BorderRadius.circular(10),
                                  border: Border.all(color: Colors.white, width: 4
                                  ),
                                ),
                                child: Icon(Icons.qr_code_scanner,
                                  color: Colors.white, size: 40),
                              ),
                              const SizedBox(height: 8),
                              Text("scanner", style: TextStyle(fontSize: 10),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 44),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children:  [
                    actionItem(
                      icon: Icons.attach_money,
                      label: "Transfert",
                      color: Colors.orange,
                    ),
                    const SizedBox(width: 8),
                    actionItem(
                      icon: Icons.receipt_long,
                      label: "Paiement",
                      color: Colors.orange,
                    ),
                    const SizedBox(width: 8),
                    actionItem(
                      icon: Icons.phone_iphone_outlined,
                      label: "Internet",
                      color: Colors.purple,
                    ),
                    const SizedBox(width: 8),
                    actionItem(icon: Icons.apps_rounded,
                      label: "Plus",
                      color: Colors.orange,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: Container(
        height: 70,
        decoration: BoxDecoration(
          color: Colors.grey.shade900,
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: const [
            Icon(Icons.home,size:40, color: Colors.orange),
            Icon(Icons.swap_horiz,size:40, color: Colors.white),
            Icon(Icons.sd_card,size:40, color: Colors.white),
            Icon(Icons.shopping_cart,size:40, color: Colors.white),
            Icon(Icons.credit_card_outlined,size:40, color: Colors.white),
          ],
        ),
      ),
    );
  }
}
Widget actionItem({
  required IconData icon,
  required String label,
  required Color color,
}) {
  return Container(
    width: 90,
    height: 136,
    decoration: BoxDecoration(color: Colors.grey.shade900,
      borderRadius: BorderRadius.circular(12),
    ),
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(icon, color: color, size: 56),
        const SizedBox(height: 24),
        Text(label, style: TextStyle(color: Colors.white,fontSize: 16),
        ),
      ],
    ),
  );
}

