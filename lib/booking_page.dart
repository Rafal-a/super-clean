import 'package:flutter/material.dart';

class BookingPage extends StatefulWidget {
  const BookingPage({super.key});

  @override
  State<BookingPage> createState() => _BookingPageState();
}

class _BookingPageState extends State<BookingPage> {
  bool nanoCeramic = false;
  bool noTouch = false;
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
            padding: EdgeInsets.symmetric(vertical: 8.0, horizontal: 8.0),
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
              ],
            ),
          ),
        ),
      ),
    );
  }
}
