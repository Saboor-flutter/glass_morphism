import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:glass_morphism_bottom_nav/utils/assets.dart';

class HomePageContainer extends StatelessWidget {
  const HomePageContainer({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 125.h,
      width: 150.w, // stays fixed, no expansion
      padding: EdgeInsets.all(10.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10.r),
      ),
      child: Row(
        children: [
          Expanded(
            // <-- FIX 1
            child: Container(
              color: Colors.red,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("sdsf", style: TextStyle(fontSize: 20.sp)),
                  Text("SFasd", style: TextStyle(fontSize: 16.sp)),
                  Container(
                    width: 75.w,
                    color: Colors.amber,
                    padding: EdgeInsets.only(
                      top: 10.h,
                      bottom: 10.h,
                      right: 10.w,
                    ),
                    child: Text(
                      "sfdsgsd",
                      textAlign: TextAlign.right,
                      style: TextStyle(fontSize: 12.sp),
                    ),
                  ),
                  Text("asfdgdgs", style: TextStyle(fontSize: 14.sp)),
                ],
              ),
            ),
          ),
          SizedBox(width: 8.w), // small gap (optional)
          Expanded(
            // <-- FIX 2
            child: Container(
              color: Colors.green,
              child: Stack(
                children: [
                  Image.asset(
                    PngAssets.car,
                    height: 200.h,
                    width: 200.w,
                    fit: BoxFit.cover,
                  ),
                  Positioned(
                    right: 10,
                    child: Icon(Icons.star, color: Colors.yellow, size: 24.sp),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
