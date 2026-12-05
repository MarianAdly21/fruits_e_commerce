import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:fruits_e_commerce/constant.dart';
import 'package:fruits_e_commerce/core/services/shared_preferences_singleton.dart';
import 'package:fruits_e_commerce/features/auth/presentation/views/login_view.dart';
import 'package:fruits_e_commerce/features/home/presentation/views/home_view.dart';
import 'package:fruits_e_commerce/features/on_bording/presentation/views/on_bording_view.dart';
import 'package:fruits_e_commerce/res/app_assets.dart';

class SplashView extends StatefulWidget {
  const new({super.key});
  static const String routeName = "/splash";

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView> {
  @override
  void initState() {
    super.initState();
    _startTime();
  }

  Timer? _timer;
  Future<void> _startTime() async {
    final duration = const Duration(milliseconds: 2000);
    bool isOnBordingViewSeen = Prefs.getBool(kIsOnBordingViewSeen);
    _timer = Timer(duration, () {
      if (!mounted) return;

      final user = FirebaseAuth.instance.currentUser;
      if (isOnBordingViewSeen) {
        if (user == null) {
          Navigator.pushReplacementNamed(context, LoginView.routeName);
        } else {
          Navigator.pushReplacementNamed(context, HomeView.routeName);
        }
      } else {
        Navigator.pushReplacementNamed(context, OnBordingView.routeName);
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Align(
            alignment: AlignmentGeometry.topLeft,
            child: SvgPicture.asset(AppAssets.plant),
          ),
          SvgPicture.asset(AppAssets.appLogo),
          SizedBox(
            width: double.infinity,
            child: SvgPicture.asset(AppAssets.splashBottom),
          ),
        ],
      ),
    );
  }
}
