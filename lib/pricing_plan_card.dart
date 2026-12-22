import 'package:flutter/material.dart';

class PricingPlanCard extends StatefulWidget {
  final String title;
  final String carIcon;
  final Color headerColor;
  const PricingPlanCard({super.key,
  required this.title,
  required this.carIcon,
  required this.headerColor});

  @override
  State<PricingPlanCard> createState() => _PricingPlanCardState();
}

class _PricingPlanCardState extends State<PricingPlanCard> {
  @override
  Widget build(BuildContext context) {
   const  String smallPay = '''  أربع غسيل سيارات شهري 
نانو سيراميك (اختياري)
بدون لمس(اختياري)
اولوية في الحجز
 علبة عطر هدية + ملمع زجاج
''';

    return Card(
      color: Colors.white,
      elevation:
          2,
      clipBehavior:
          Clip.hardEdge,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14.0),
        side: BorderSide(color:widget.headerColor , width: 2.0),
      ),
      child: InkWell(
        onTap: ()=>{
          
        },
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(
                horizontal: 12.0,
                vertical: 4.0,
              ),
              color: widget.headerColor,
              alignment: Alignment.centerRight,
              child: Text(
                widget.title,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
        
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12.0,vertical: 2.0),
              child: Row(
                children: [
                  Image.asset(
                    widget.carIcon,
                    width: 90,
                    fit: BoxFit.contain,
                  ),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: const Text(
                      smallPay,
                      textAlign: TextAlign.right,
                      style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
