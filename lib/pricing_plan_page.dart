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
      body: SingleChildScrollView(
      child: Padding(padding: EdgeInsets.all(8.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          SizedBox(height: 16,),
          PricingPlanCard()
        ],
      ),
      ),
      ),
    );
  }
}
