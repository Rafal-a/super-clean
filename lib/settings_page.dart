import 'package:flutter/material.dart';
class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool isSwitched = false;
  bool isDarkMode = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("الاعدادات", textAlign: TextAlign.center),
        centerTitle: true,
      ),
      //backgroundColor: Color(0xFF0597DC),
      body: SafeArea(
        bottom: false,
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 8.0),
          child: Container(
            color: Colors.white,
            width: double.infinity,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 8.0),
                Container(
                  width: double.infinity,
                  child: Row(
                    children: [
                      Container(
                        width: 100,
                        height: 100,
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.white, width: 1.0),
                          borderRadius: BorderRadius.circular(8.0),
                          image: DecorationImage(
                            image: AssetImage('images/test_image.png'),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      SizedBox(width: 12),
                      const Expanded(
                        child: Text(
                          " USERNAME",
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.black,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 12.0),
                Divider(),
                Text(
                  "Account Settings",
                  textAlign: TextAlign.end,
                  style: TextStyle(color: Colors.grey),
                ),
                Row(
                  children: [
                    Expanded(
                      flex: 1,
                      child: Text(
                        "Edit Profile",
                        textAlign: TextAlign.start,
                        style: TextStyle(fontSize: 16),
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.all(8),
                      child: IconButton(
                        onPressed: () => {},
                        icon: Icon(Icons.arrow_forward_ios_rounded),
                        iconSize: 20,
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    Expanded(
                      flex: 1,
                      child: Text(
                        "Change Password",
                        textAlign: TextAlign.start,
                        style: TextStyle(fontSize: 16),
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.all(8),
                      child: IconButton(
                        onPressed: () => {},
                        icon: Icon(Icons.arrow_forward_ios_rounded),
                        iconSize: 20,
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    Expanded(
                      flex: 1,
                      child: Text(
                        "Language",
                        textAlign: TextAlign.start,
                        style: TextStyle(fontSize: 16),
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.all(8),
                      child: IconButton(
                        onPressed: () => {},
                        icon: Icon(Icons.arrow_forward_ios_rounded),
                        iconSize: 20,
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    Expanded(
                      flex: 1,
                      child: Text(
                        "Push Notifications",
                        textAlign: TextAlign.start,
                        style: TextStyle(fontSize: 16),
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.all(8),
                      child: Switch(
                        value: isSwitched,
                        onChanged: (value) => {
                          setState(() {
                            isSwitched = !isSwitched;
                            print('value changed');
                          }),
                        },
                        activeThumbColor: Colors.green,
                        trackOutlineColor: WidgetStatePropertyAll(
                          Colors.transparent,
                        ),
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    Expanded(
                      flex: 1,
                      child: Text(
                        "Dark Mode",
                        textAlign: TextAlign.start,
                        style: TextStyle(fontSize: 16),
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.all(8),
                      child: Switch(
                        value: isDarkMode,
                        onChanged: (value) => {
                          setState(() {
                            isDarkMode = !isDarkMode;
                            print('value changed');
                          }),
                        },
                        activeThumbColor: Colors.green,
                        trackOutlineColor: WidgetStatePropertyAll(
                          Colors.transparent,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 12.0),
                Divider(),
                Text(
                  'More',
                  textAlign: TextAlign.end,
                  style: TextStyle(color: Colors.grey),
                ),
                Row(
                  children: [
                    Expanded(
                      flex: 1,
                      child: Text(
                        "About us",
                        textAlign: TextAlign.start,
                        style: TextStyle(fontSize: 16),
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.all(8),
                      child: IconButton(
                        onPressed: () => {},
                        icon: Icon(Icons.arrow_forward_ios_rounded),
                        iconSize: 20,
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    Expanded(
                      flex: 1,
                      child: Text(
                        "Privacy Policy",
                        textAlign: TextAlign.start,
                        style: TextStyle(fontSize: 16),
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.all(8),
                      child: IconButton(
                        onPressed: () => {},
                        icon: Icon(Icons.arrow_forward_ios_rounded),
                        iconSize: 20,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 8.0),
                Center(
                  child: OutlinedButton(
                    onPressed: () => {},
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.red,
                      backgroundColor: Colors.white,
                      side: BorderSide.none,
                      padding: EdgeInsets.symmetric(horizontal: 8.0),
                      minimumSize: const Size(double.infinity, 48),
                    ),
                    child: Text(
                      "تسجيل الخروج",
                      style: TextStyle(
                        fontSize: 16.0,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        elevation: 5,
        selectedItemColor: Color.fromRGBO(31, 170, 205, 1.0),
        iconSize: 28,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_rounded),label: "Home",),
          BottomNavigationBarItem(icon: Icon(Icons.credit_card), label: "Price Plan",),
          BottomNavigationBarItem(icon: Icon(Icons.history), label: "History"),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: "Settings"),
        ],
      ),
    );
  }
}
