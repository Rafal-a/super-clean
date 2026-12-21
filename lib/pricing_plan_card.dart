import 'package:flutter/material.dart';

class PricingPlanCard extends StatefulWidget {
  const PricingPlanCard({super.key});

  @override
  State<PricingPlanCard> createState() => _PricingPlanCardState();
}

class _PricingPlanCardState extends State<PricingPlanCard> {
  @override
  Widget build(BuildContext context) {
    return Card(
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.all(12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          color: Colors.white,
        ),
        child: Stack(
          children:[
          Container(
            decoration: BoxDecoration(
              color: Colors.green,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(12),
                topRight: Radius.circular(12),
              ),
            ),width: double.infinity,
            alignment: Alignment.centerRight,
            child:Text(
              'الباقة الاساسية - سيارة صغير',
              style: TextStyle(color: Colors.white, height: 2,fontSize: 18,fontWeight: FontWeight.bold),
              textAlign: TextAlign.end,
            )
          ),
              Padding(padding: EdgeInsets.all(8),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  SizedBox(height: 8,),
                  Image.asset('images/sedan.ico', width: 90,),
                  Stack(alignment: Alignment.topRight,
                    children: [
                      Text('data')
                    ],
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

/*
Container(
      height: 140,
      margin: EdgeInsets.all(8.0),
      decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8.0),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withAlpha(50),
              blurRadius: 6,
              offset: const Offset(0, 3),
            )
          ]
      ),
      child: ClipRRect(
        borderRadius: BorderRadiusGeometry.circular(12.0),
        child: Row(
          children: [
            Expanded(flex: 1,
              child: Image.asset('images/test_image.png',
                fit: BoxFit.cover,
                height: double.infinity,
              ),
            ),
            Expanded(
                flex: 1,
                child: Padding(padding: EdgeInsets.all(8),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    //crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('باقة اساسية - صغير',textAlign: TextAlign.end,),
                      Text('4 غسيل سيارات متنقل كامل',textAlign: TextAlign.end,),
                      Text('بدون لمس (اختياري)',textAlign: TextAlign.end,),
                      Text('نانو سيراميك(اختياري',textAlign: TextAlign.end,),
                      Text('اولوية في الحجز',textAlign: TextAlign.end,),
                    ],
                  ),)
            )
          ],
        ),
      ),
    );
* */
