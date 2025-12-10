import 'package:flutter/material.dart';
import 'package:glass_morphism_bottom_nav/cancel_booking.dart';
import 'package:glass_morphism_bottom_nav/signup_onboarding.dart';

class GetStarted extends StatelessWidget {
  const GetStarted({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Container(
          child: ElevatedButton(
            onPressed: () {
              //  showCancelBookingSheet(context);
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => SignupOnboarding()),
              );
            },
            child: Text("Get Started"),
          ),
        ),
      ),
    );
  }
}
