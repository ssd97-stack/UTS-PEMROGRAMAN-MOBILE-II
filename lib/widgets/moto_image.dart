import 'package:flutter/material.dart';

import '../model/moto.dart';
import '../theme/app_colors.dart';

class MotoImage extends StatelessWidget {
  final Moto moto;

  const MotoImage({super.key, required this.moto});

  @override
  Widget build(BuildContext context) {
    if (moto.imageUrl.isEmpty) {
      return Container(
        color: navyColor,
        child: const Center(
          child: Icon(Icons.two_wheeler, color: Colors.white54, size: 65),
        ),
      );
    }

    return Image.asset(
      moto.imageUrl,
      fit: BoxFit.cover,
      errorBuilder: (context, error, stackTrace) {
        return Container(
          color: navyColor,
          child: const Center(
            child: Icon(Icons.two_wheeler, color: Colors.white54, size: 65),
          ),
        );
      },
    );
  }
}
