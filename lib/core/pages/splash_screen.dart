import 'package:flutter/material.dart';
import 'dart:async';
import 'package:get/get.dart';
import 'package:project_skripsi/core/constant/colors.dart';
import 'package:project_skripsi/core/services/local_storage_service.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    print('SplashScreen initialized');

    // Animasi fade-in
    _controller = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    );
    _animation = Tween<double>(begin: 0, end: 1).animate(_controller);
    _controller.forward();

    // cek login setelah delay
    Timer(const Duration(seconds: 2), () async {
      await _checkAuth();
    });
  }

  Future<void> _checkAuth() async {
    final storage = Get.find<LocalStorageService>();
    final token = storage.getToken(); // pastikan kamu punya method getToken()

    if (token != null && token.isNotEmpty) {
      print("DEBUG: Token ditemukan, pindah ke /main");
      Get.offAllNamed('/main'); // masuk ke Home dengan DashboardBinding
    } else {
      print("DEBUG: Token tidak ada, pindah ke /login");
      Get.offAllNamed('/login');
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: FadeTransition(
          opacity: _animation,
          child: Text(
            'Kalkulate',
            style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                  color: AppColors.textColorPrimary,
                ),
          ),
        ),
      ),
    );
  }
}
