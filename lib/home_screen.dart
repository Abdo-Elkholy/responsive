import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'feature_card.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF2E0249),
        title: Text(
          'SignSight',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 24.sp,
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(height: 20.h),
              Text(
                'SignSight',
                style: TextStyle(
                  fontSize: 32.sp,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF2E0249),
                ),
              ),
              SizedBox(height: 10.h),
              Text(
                'Breaking communication barriers with real-time sign language translation',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 14.sp, color: Colors.grey),
              ),
              SizedBox(height: 30.h),
              ElevatedButton.icon(
                onPressed: () {},
                icon: Icon(
                  Icons.camera_alt_outlined,
                  color: Colors.white,
                  size: 20.sp,
                ),
                label: Text(
                  'Start Translating',
                  style: TextStyle(color: Colors.white, fontSize: 16.sp),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF2E0249),
                  padding: EdgeInsets.symmetric(
                    horizontal: 30.w,
                    vertical: 15.h,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                ),
              ),
              SizedBox(height: 40.h),
              Wrap(
                spacing: 20.w,
                runSpacing: 20.h,
                alignment: WrapAlignment.center,
                children: const [
                  FeatureCard(
                    icon: Icons.camera_enhance_outlined,
                    title: 'Capture Signs',
                    description:
                        'Use your camera to capture sign language in real-time.',
                  ),
                  FeatureCard(
                    icon: Icons.notes,
                    title: 'Text Translation',
                    description: 'Convert signs to readable text instantly.',
                  ),
                  FeatureCard(
                    icon: Icons.volume_up_outlined,
                    title: 'Voice Output',
                    description:
                        'Listen to spoken translations for better communication.',
                  ),
                ],
              ),
              SizedBox(height: 40.h),
              Container(
                padding: EdgeInsets.all(25.r),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12.r),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 10.r,
                      spreadRadius: 2.r,
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'How It Works',
                      style: TextStyle(
                        fontSize: 22.sp,
                        fontWeight: FontWeight.bold,
                        color: const Color(0xFF2E0249),
                      ),
                    ),
                    SizedBox(height: 20.h),
                    _buildStep(
                      1,
                      'Point your camera at sign language gestures.',
                    ),
                    _buildStep(
                      2,
                      'Press and hold the record button to capture signs.',
                    ),
                    _buildStep(
                      3,
                      'View the translation as text or listen to voice output.',
                    ),
                    _buildStep(
                      4,
                      'All translations are saved in your History for future reference.',
                    ),
                  ],
                ),
              ),
              SizedBox(height: 40.h),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF2E0249),
                        padding: EdgeInsets.symmetric(vertical: 15.h),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8.r),
                        ),
                      ),
                      child: Text(
                        'Start Translating',
                        style: TextStyle(color: Colors.white, fontSize: 13.sp),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                  SizedBox(width: 10.w),
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () {},
                      icon: Icon(
                        Icons.history,
                        color: Colors.black87,
                        size: 18.sp,
                      ),
                      label: Text(
                        'View History',
                        style: TextStyle(
                          color: Colors.black87,
                          fontSize: 13.sp,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      style: OutlinedButton.styleFrom(
                        padding: EdgeInsets.symmetric(vertical: 15.h),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8.r),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 40.h),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        onTap: (index) {},
        selectedItemColor: const Color(0xFF2E0249),
        unselectedItemColor: Colors.grey,
        iconSize: 20.sp,
        selectedFontSize: 14.sp,
        unselectedFontSize: 12.sp,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
            icon: Icon(Icons.camera_alt),
            label: 'Translate',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.history), label: 'History'),
        ],
      ),
    );
  }

  Widget _buildStep(int number, String text) {
    return Padding(
      padding: EdgeInsets.only(bottom: 12.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '$number. ',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.grey,
              fontSize: 14.sp,
            ),
          ),
          Expanded(
            child: Text(
              text,
              style: TextStyle(fontSize: 14.sp, color: Colors.black87),
            ),
          ),
        ],
      ),
    );
  }
}
