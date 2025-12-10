import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:glass_morphism_bottom_nav/home_page_container.dart';
import 'package:glass_morphism_bottom_nav/pin_put_screen.dart';
import 'package:glass_morphism_bottom_nav/skin_type.dart';
import 'package:glass_morphism_bottom_nav/utils/assets.dart';

class SignupOnboarding extends StatefulWidget {
  const SignupOnboarding({super.key});

  @override
  State<SignupOnboarding> createState() => _SignupOnboardingState();
}

class _SignupOnboardingState extends State<SignupOnboarding> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  // Only SkinType pages
  final List<Widget> _pages = [
    SkinType(),
    PinPutScreen(),
    HomePageContainer(),
    SkinType(),
  ];

  int get _totalPages => _pages.length;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _onPageChanged(int index) {
    setState(() {
      _currentPage = index;
    });
  }

  void _goToPreviousPage() {
    if (_currentPage > 0) {
      _pageController.previousPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  void _skipOnboarding() {
    if (_currentPage < _totalPages - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      Navigator.of(context).pop();
    }
  }

  double get _progressValue {
    return (_currentPage + 1) / _totalPages;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            Positioned(
              top: -40,
              left: 0,
              right: 0,
              child: SizedBox(
                width: double.infinity,
                height: 200.h,
                child: Image.asset(PngAssets.car, fit: BoxFit.cover),
              ),
            ),
            Column(
              children: [
                // Top Progress & Buttons
                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: 20.w,
                    vertical: 20.h,
                  ),
                  child: Column(
                    children: [
                      // Progress Bar
                      Row(
                        children: [
                          Text(
                            '${_currentPage + 1}/$_totalPages',
                            style: TextStyle(
                              fontSize: 16.sp,
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                            ),
                          ),
                          SizedBox(width: 12.w),
                          Expanded(
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(10.r),
                              child: LinearProgressIndicator(
                                value: _progressValue,
                                minHeight: 6.h,
                                backgroundColor: Colors.grey.withOpacity(0.2),
                                valueColor: AlwaysStoppedAnimation<Color>(
                                  Colors.green,
                                ),
                              ),
                            ),
                          ),
                          SizedBox(width: 12.w),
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
                      SizedBox(height: 16.h),

                      // Navigation Buttons Row
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          _currentPage > 0
                              ? IconButton(
                                  onPressed: _goToPreviousPage,
                                  icon: Icon(
                                    Icons.arrow_back_ios,
                                    size: 24.sp,
                                    color: Colors.black,
                                  ),
                                )
                              : SizedBox(),
                          TextButton.icon(
                            onPressed: _skipOnboarding,
                            icon: Icon(
                              Icons.arrow_forward_ios,
                              size: 16.sp,
                              color: Colors.black,
                            ),
                            label: Text(
                              'Skip',
                              style: TextStyle(
                                fontSize: 16.sp,
                                fontWeight: FontWeight.w500,
                                color: Colors.black,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                // PageView
                Expanded(
                  child: PageView.builder(
                    controller: _pageController,
                    onPageChanged: _onPageChanged,
                    itemCount: _totalPages,
                    itemBuilder: (context, index) {
                      return _pages[index]; // only SkinType()
                    },
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.all(20.w),
        child: ElevatedButton(
          onPressed: _skipOnboarding,
          style: ElevatedButton.styleFrom(
            minimumSize: Size(double.infinity, 56.h),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12.r),
            ),
          ),
          child: Text(
            _currentPage == _totalPages - 1 ? 'Finish' : 'Next',
            style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }
}
