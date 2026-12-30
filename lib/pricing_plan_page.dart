import 'package:flutter/material.dart';
import 'package:super_clean/pricing_plan_card.dart';

class PricingPlanPage extends StatefulWidget {
  const PricingPlanPage({super.key});

  @override
  State<PricingPlanPage> createState() => _PricingPlanPageState();
}

class _PricingPlanPageState extends State<PricingPlanPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("باقات التوفير", textAlign: TextAlign.center),
        centerTitle: true,
        leading: Icon(Icons.arrow_back),
      ),
      //backgroundColor: Color(0xFF0597DC),
      body: SafeArea(
        bottom: false,
        child: SingleChildScrollView(
          child: Container(
            color: Colors.white,
            width: double.infinity,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                SizedBox(height: 16),
                PricingPlanCard(
                  title: "باقة توفير صغيرة",
                  carIcon: 'images/small_car_icon.png',
                  headerColor: Color(0xff2A88D4),
                ),
                PricingPlanCard(
                  title: "باقة توفير متوسطة",
                  carIcon: 'images/mid_car_icon.png',
                  headerColor: Color(0xff2575B5),
                ),
                PricingPlanCard(
                  title: "باقة توفير عالية",
                  carIcon: 'images/big_car_icon.png',
                  headerColor: Color(0xff194C75),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
