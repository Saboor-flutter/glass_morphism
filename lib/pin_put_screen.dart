import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pinput/pinput.dart';

class PinPutScreen extends StatelessWidget {
  const PinPutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10.r),
              border: Border.all(color: Colors.grey.shade200),
            ),
            padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 20.h),
            child: Expanded(
              child: Pinput(
               
                mainAxisAlignment: MainAxisAlignment.center,
                separatorBuilder: (index) => SizedBox(width: 4.w),
                length: 6,
                defaultPinTheme: PinTheme(
                
                  width: 40.5.w,
                  height: 48.h,
                  decoration: BoxDecoration(
                    border: Border(
                      bottom: BorderSide(color: Colors.grey.shade200),
                    ),
                    // borderRadius: BorderRadius.circular(50.r),
                  ),
                  textStyle: TextStyle(fontSize: 16.sp),
                ),
                focusedPinTheme: PinTheme(
                  width: 40.5.w,
                  height: 48.h,
                  decoration: BoxDecoration(
                    border: Border(
                      bottom: BorderSide(color: Colors.grey.shade200),
                    ),
                    // borderRadius: BorderRadius.circular(50.r),
                  ),
                  textStyle: TextStyle(fontSize: 16.sp),
                ),
                submittedPinTheme: PinTheme(
                  width: 40.5.w,
                  height: 48.h,
                  decoration: BoxDecoration(
                    border: Border(bottom: BorderSide(color: Colors.grey)),
                    //  borderRadius: BorderRadius.circular(50.r),
                  ),
                  textStyle: TextStyle(fontSize: 16.sp),
                ),
                onChanged: (pin) {},
                onCompleted: (pin) {},
              ),
            ),
          ),
        ],
      ),
    );
  }
}
