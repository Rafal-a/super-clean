import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:super_clean/carousel_images.dart';
import 'package:super_clean/other_services_card.dart';
import 'package:geocoding/geocoding.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String _locationText = "Locating...";
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _fetchUserLocation();
  }
  Future<void> _fetchUserLocation() async {
    try {
      // 1. Check if GPS is on
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        throw Exception('GPS is disabled. Please turn it on.');
      }

      // 2. Check and request permissions
      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          throw Exception('Location permissions are denied.');
        }
      }
      if (permission == LocationPermission.deniedForever) {
        throw Exception('Location permissions are permanently denied.');
      }

      // 3. Get the raw coordinates
      Position position = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(accuracy: LocationAccuracy.high),
      );

      // 4. TRANSLATE coordinates (FIXED FOR v5.1.0)
      // Create an instance of the Geocoding class
      final Geocoding geocoding = Geocoding();

      // Call the method on that instance
      List<Placemark> placemarks = await geocoding.placemarkFromCoordinates(
        position.latitude,
        position.longitude,
      );

      // 5. Extract the city and country code
      Placemark place = placemarks[0];
      String city = place.locality ?? "Unknown City";
      String countryCode = place.isoCountryCode ?? "IQ";

      // 6. Update the UI with the real, dynamic location!
      setState(() {
        _locationText = "$city, $countryCode"; // This will now show "Baghdad, IQ"
        _isLoading = false;
      });

    } catch (e) {
      debugPrint("Location Error: $e");
      setState(() {
        _locationText = "Baghdad, IQ"; // Smart fallback
        _isLoading = false;
      });
    }
  }

  void _showingLocationPicker(){
    showModalBottomSheet(context: context, shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20))
    ),
    builder: (context){
      return Container(
        padding: const EdgeInsets.all(16),
        child: Column(
       mainAxisSize: MainAxisSize.min,
       crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Center(
              child: Text("Select Location:", style: TextStyle(
                fontSize: 18.0 , fontWeight: FontWeight.bold
              ),),
            ),
            SizedBox(height: 16.0),
            ListTile(
              leading: const Icon(Icons.my_location, color: Color(0xFF0597DC),),
              title: Text("Use current location:"),
              onTap: (){
                Navigator.pop(context);
                setState(()=> _isLoading =true);
                _fetchUserLocation();
              },
            ),
             const Divider(),
          ],
      ),
      );
    }
    );
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF0597DC),
      body: SafeArea(
        bottom: false,
        child: Container(
          color: Colors.white,
          height: double.infinity,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: EdgeInsets.symmetric(vertical: 4.0, horizontal: 8.0),
                  decoration: BoxDecoration(
                    color: Color(0xFF0597DC),
                    borderRadius: BorderRadius.vertical(
                      bottom: Radius.circular(16),
                    ),
                  ),
                  width: double.infinity,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Row(
                        children: [
                          Container(
                            width: 80,
                            height: 80,
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: Colors.white,
                                width: 1.0,
                              ),
                              borderRadius: BorderRadius.circular(8.0),
                              image: DecorationImage(
                                image: AssetImage('images/test_image.png'),
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          SizedBox(width: 12),
                          const Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  " Welcome",
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: Colors.white,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                                SizedBox(height: 2),
                                Text(
                                  " USERNAME",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),

                          Icon(
                            Icons.notifications,
                            color: Colors.white,
                            size: 28,
                          ),
                        ],
                      ),
                      SizedBox(height: 8),
                      Row(
                        children: [
                          Icon(
                            Icons.location_on,
                            color: Colors.white,
                            size: 28,
                          ),
                          SizedBox(width: 4.0),
                           Text(
                            _locationText,
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(width: 4.0),
                          IconButton(
                            icon:const Icon(Icons.keyboard_arrow_down_rounded),
                            color: Colors.white,
                            iconSize: 26,
                            onPressed: (){
                            _showingLocationPicker() ;
                            },
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 8.0),
                CarouselImages(),
                Text(
                  'خدمات اخرى قد تعجبك',
                  textDirection: TextDirection.rtl,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                  textAlign: TextAlign.start,
                ),
                OtherServicesCard(title: " Title 1"),
                OtherServicesCard(title: " Title 2"),
                OtherServicesCard(title: " Title 3"),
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
          BottomNavigationBarItem(
            icon: Icon(Icons.home_rounded),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.credit_card),
            label: "Price Plan",
          ),
          BottomNavigationBarItem(icon: Icon(Icons.history), label: "History"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
    );
  }
}
