import 'dart:developer';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_glass_morphism/flutter_glass_morphism.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:glass_morphism_bottom_nav/get_started.dart';
import 'package:glass_morphism_bottom_nav/home_page_container.dart';
import 'package:glass_morphism_bottom_nav/splash_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await ScreenUtil.ensureScreenSize();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: getDesignSize(context: context),
      ensureScreenSize: true,
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (_, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,

          home: HomePageContainer(),
        );
      },
    );
  }
}

Size getDesignSize({required BuildContext context}) {
  // Get the actual screen size
  final window = View.of(context);
  final size = window.physicalSize / window.devicePixelRatio;
  // Return appropriate design size based on screen width
  if (size.width >= 1200) {
    log('LARGE: ${size.width}');
    return Size(1200, 1600);
    // Large tablets/Desktop
  } else if (size.width >= 800) {
    log('MEDIUM: ${size.width}');
    return Size(768, 1024); // Tablets
  } else if (size.width >= 600) {
    log('SMALL: ${size.width}');
    return Size(600, 900); // Small tablets
  } else {
    log('DEFAULT: ${size.width} ${size.height}');
    return const Size(390, 844);
  }
}

class GlassBottomNavExample extends StatefulWidget {
  const GlassBottomNavExample({Key? key}) : super(key: key);

  @override
  State<GlassBottomNavExample> createState() => _GlassBottomNavExampleState();
}

class _GlassBottomNavExampleState extends State<GlassBottomNavExample> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true, // so the nav bar floats over the background
      body: Container(
        color: Colors.deepPurple,
        child: Center(
          child: Text(
            'Tab $_currentIndex',
            style: const TextStyle(color: Colors.white, fontSize: 26),
          ),
        ),
      ),
      bottomNavigationBar: _buildGlassBottomNavBar(),
    );
  }

  Widget _buildGlassBottomNavBar() {
    return GlassMorphismMaterial(
      blurIntensity: 20.0,
      opacity: 0.18,
      glassThickness: 1.0,

      //tintColor: Colors.white.withOpacity(0.15),
      enableBackgroundDistortion: true,
      enableGlassBorder: true,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(28),
        child: BottomNavigationBar(
          currentIndex: _currentIndex,
          onTap: (index) {
            setState(() {
              _currentIndex = index;
            });
          },
          backgroundColor: Colors.transparent,
          elevation: 0,
          type: BottomNavigationBarType.fixed,
          selectedItemColor: Colors.black,
          unselectedItemColor: Colors.black,

          selectedLabelStyle: const TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.w500,
          ),
          unselectedLabelStyle: const TextStyle(color: Colors.black),
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home_rounded),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.calendar_today_rounded),
              label: 'Visits',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.directions_bike_rounded),
              label: 'Rides',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.chat_bubble_outline_rounded),
              label: 'Chat',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person_rounded),
              label: 'Profile',
            ),
          ],
        ),
      ),
    );
  }
}
