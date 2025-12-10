import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

void showCancelBookingSheet(BuildContext context) {
  showModalBottomSheet(
    backgroundColor: Colors.transparent,
    constraints: BoxConstraints(minWidth: double.infinity),
    context: context,
    isScrollControlled: true,

    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
    ),
    builder: (context) {
      return Container(
        color: Colors.transparent,
        padding: EdgeInsets.only(
          top: 10.h,
          left: 20.w,
          right: 20.w,

          bottom: MediaQuery.viewInsetsOf(context).bottom,
        ),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.all(Radius.circular(20.r)),
                ),
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          "Get Started",
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 20.sp,
                            color: Colors.black,
                          ),
                        ),

                        Spacer(),
                        Container(
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.grey,
                          ),
                          child: Icon(
                            Icons.close,
                            size: 24.h,
                            color: Colors.grey.shade200,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 10.h),
                    Text("sfsdfsdgdfdfdgdgdagdfaaffa"),

                    SizedBox(height: 10.h),

                    Container(
                      width: 200.w,
                      child: Text(
                        textAlign: TextAlign.center,
                        "Are you sure you want to cancel your booking? This action cannot be undone.",
                        style: TextStyle(
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                    SizedBox(height: 10.h),
                    Container(
                      height: 30.h,

                      color: Colors.black,
                      child: Center(
                        child: Text(
                          "Continue with phone",
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    ),
                    // Text input
                    SizedBox(height: 10.h),
                    Container(
                      height: 30.h,

                      color: Colors.black,
                      child: Center(
                        child: Text(
                          "Continue with Email",
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    ),
                    SizedBox(height: 10.h),
                    Row(
                      children: [
                        Container(
                          height: 30.h,

                          color: Colors.black,
                          child: Center(
                            child: Text(
                              "Continue with Email",
                              style: TextStyle(color: Colors.white),
                            ),
                          ),
                        ),
                        SizedBox(width: 10.w),
                        Container(
                          height: 30.h,

                          color: Colors.black,
                          child: Center(
                            child: Text(
                              "Continue with Email",
                              style: TextStyle(color: Colors.white),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      );
    },
  );
}
