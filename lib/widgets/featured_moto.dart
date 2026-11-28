import 'package:flutter/material.dart';

import '../model/moto.dart';
import '../theme/app_colors.dart';
import 'moto_image.dart';

class FeaturedMotoCard extends StatelessWidget {
  final Moto moto;

  const FeaturedMotoCard({super.key, required this.moto});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 190,
      width: double.infinity,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Stack(
        fit: StackFit.expand,
        children: [
          MotoImage(moto: moto),
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Colors.black.withValues(alpha: 0.9),
                  Colors.black.withValues(alpha: 0.1),
                ],
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                const Text(
                  'FEATURED MOTORCYCLE',
                  style: TextStyle(
                    color: Colors.lightBlueAccent,
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1.2,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  '${moto.brand} ${moto.name}',
                  style: const TextStyle(
                    color: whiteColor,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  moto.engine,
                  style: const TextStyle(color: greyColor, fontSize: 13),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
