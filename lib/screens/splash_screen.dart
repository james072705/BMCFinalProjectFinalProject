import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:ecommerce_app/screens/auth_wrapper.dart';

class SplashScreen extends StatefulWidget {
  final int durationMs;

  const SplashScreen({super.key, this.durationMs = 1200});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  Timer? _timer;
  Timer? _failsafeTimer;
  bool _showAuth = false;

  @override
  void initState() {
    super.initState();
    _timer = Timer(Duration(milliseconds: widget.durationMs), () {
      _showAuthWrapper(reason: 'primary_timer');
    });

    _failsafeTimer = Timer(const Duration(seconds: 3), () {
      if (mounted) {
        _showAuthWrapper(reason: 'failsafe_timer');
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _failsafeTimer?.cancel();
    super.dispose();
  }

  void _showAuthWrapper({required String reason}) {
    if (!mounted) return;
    if (_showAuth) return;
    debugPrint('[SplashScreen] Showing AuthWrapper in-place (reason=$reason)');
    setState(() {
      _showAuth = true;
    });

    SchedulerBinding.instance.scheduleFrame();
  }

  @override
  Widget build(BuildContext context) {
    if (_showAuth) {
      return const AuthWrapper();
    }
    final theme = Theme.of(context);
    final bg = theme.scaffoldBackgroundColor;

    return Scaffold(
      backgroundColor: bg,
      body: Center(
        child: Icon(
          Icons.computer_outlined,
          size: 100,
          color: theme.colorScheme.secondary,
        ),
      ),
    );
  }
}
