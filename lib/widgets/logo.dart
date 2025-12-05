import 'package:flutter/material.dart';
import '../utils/constants.dart';

class Logo extends StatelessWidget {
  const Logo({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return const Text(
      'MOONvpn',
      style: TextStyle(
        fontSize: 48,
        fontWeight: FontWeight.bold,
        color: AppColors.textWhite,
        letterSpacing: 2,
      ),
    );
  }
}
