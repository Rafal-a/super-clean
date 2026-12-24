import 'package:flutter/material.dart';

class BookingPage extends StatefulWidget {
  const BookingPage({super.key});

  @override
  State<BookingPage> createState() => _BookingPageState();
}

class _BookingPageState extends State<BookingPage> {
  bool nanoCeramic = false;
  bool noTouch = false;
  TextEditingController _dateController = TextEditingController();
  int amount = 10;
  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: Text("باقات التوفير", textAlign: TextAlign.center),
        centerTitle: true,
        leading: Icon(Icons.arrow_back),
      ),
      body: SafeArea(
        bottom: false,
        child: SingleChildScrollView(
          child: Container(
            color: Colors.white,
            width: double.infinity,
            padding: EdgeInsets.symmetric(vertical: 8.0, horizontal: 12.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Image.asset(
                  'images/small_car_icon.png',
                  width: 90,
                  fit: BoxFit.contain,
                ),
                Text('أربع غسيل سيارات ', textDirection: TextDirection.rtl),
                CheckboxListTile(
                  title: Text('نانو سيراميك', textDirection: TextDirection.rtl),
                  value: nanoCeramic,
                  controlAffinity: ListTileControlAffinity.trailing,
                  secondary: IconButton(
                    onPressed: () => {print("on clicked in icon")},
                    icon: Tooltip(
                      triggerMode: TooltipTriggerMode.tap,
                      message:
                          'هو طبقة حماية ذكية تقلل التصاق الأوساخ، ترفع اللمعان، وتسهل الغسيل',
                      child: Icon(Icons.info),
                    ),
                  ),
                  onChanged: (bool? value) {
                    setState(() => nanoCeramic = value ?? false);
                  },
                ),
                CheckboxListTile(
                  title: Text('بدون لمس', textDirection: TextDirection.rtl),
                  value: noTouch,
                  controlAffinity: ListTileControlAffinity.trailing,
                  secondary: IconButton(
                    onPressed: () => {print("on clicked in icon")},
                    icon: Tooltip(
                      triggerMode: TooltipTriggerMode.tap,
                      message:
                          'رشّ رغوة ومنظفات كيميائية مخصصة   دون استخدام فرش أو إسفنج أو أي احتكاك مباشر بالطلاء',
                      child: Icon(Icons.info),
                    ),
                  ),
                  onChanged: (bool? value) {
                    setState(() => noTouch = value ?? false);
                  },
                ),
                Text('أولوية في الحجز'),
                SizedBox(height: 8.0,),
                Text("علبة عطر هدية + ملمع زجاج"),
                SizedBox(height: 16.0,),
                Directionality(
                  textDirection: TextDirection.rtl,
                  child: TextField(
                    decoration: InputDecoration(border: OutlineInputBorder(borderRadius: BorderRadius.circular(24.0)),
                        label:Text('نوع السيارة', textDirection: TextDirection.rtl,),contentPadding: EdgeInsets.symmetric(horizontal: 8.0),),
                    keyboardType: TextInputType.text,
                  ),
                ),
            SizedBox(height: 16.0,),
            Directionality(
              textDirection: TextDirection.rtl,
              child: TextField(
                decoration: InputDecoration(border: OutlineInputBorder(borderRadius: BorderRadius.circular(24.0)),
                  label:Text('أقرب نقطة دالة', textDirection: TextDirection.rtl,),contentPadding: EdgeInsets.symmetric(horizontal: 8.0),),
                keyboardType: TextInputType.text,
              ),
              ),
                SizedBox(height: 16.0,),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8.0,vertical: 8.0),
                  child: TextField(
                    controller: _dateController,
                    decoration: InputDecoration(
                      filled:true,
                      fillColor: Colors.white,
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide.none
                      ),
                        focusedBorder:OutlineInputBorder(
                            borderSide: BorderSide(color: Colors.blueAccent)
                        ),
                      labelText: "تاريخ الحجز",
                      prefixIcon: Icon(Icons.date_range),
                    ),
                    readOnly: true,
                    onTap: (){
                      _selectDate();
                    },
                  ),
                ),
                SizedBox(height: 20.0,),
                Center(
                  child: Text("السعر النهائي $amount الف دينار",style: TextStyle(
                    fontSize: 24.0,
                    fontWeight: FontWeight.bold
                  ),
                  ),
                ),
                SizedBox(height: 20.0,),
                Center(
                  child: OutlinedButton(onPressed: ()=>{

                  },
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.white,
                      backgroundColor: Colors.blueAccent,
                      side: BorderSide.none,
                      padding: EdgeInsets.symmetric(horizontal: 8.0,),
                      minimumSize: const Size(double.infinity, 48)
                    ),
                  child:
                  Text("أطلب الان",style: TextStyle(
                    fontSize: 16.0,
                    fontWeight: FontWeight.bold
                  ),),),
                )
              ],

            ),
          ),
        ),
      ),
    );
  }

  Future<void> _selectDate() async{
    DateTime? _picked =await showDatePicker(
        context: context,
        initialDate: DateTime.now(),
        firstDate: DateTime(2000),
        lastDate: DateTime(2100)
    );
    if( _picked!= null ){
      setState(() {
        _dateController.text = _picked.toString().split(' ')[0];
      });
    }
  }
}
