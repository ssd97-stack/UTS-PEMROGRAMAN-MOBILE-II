import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../model/moto.dart';
import '../providers/moto_provider.dart';
import '../theme/app_colors.dart';
import 'moto_image.dart';

class MotoCard extends StatelessWidget {
  final Moto moto;

  const MotoCard({super.key, required this.moto});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<MotoProvider>();
    final favorite = provider.isFavorite(moto.id);

    return Card(
      color: cardColor,
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Stack(
              fit: StackFit.expand,
              children: [
                MotoImage(moto: moto),
                Positioned(
                  top: 5,
                  right: 5,
                  child: Container(
                    width: 30,
                    height: 30,
                    decoration: const BoxDecoration(
                      color: Colors.black54,
                      shape: BoxShape.circle,
                    ),
                    child: IconButton(
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(),
                      onPressed: () {
                        context.read<MotoProvider>().toggleFavorite(moto.id);
                      },
                      icon: Icon(
                        favorite ? Icons.favorite : Icons.favorite_border,
                        color: favorite ? Colors.redAccent : whiteColor,
                        size: 20,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${moto.brand} ${moto.name}',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: whiteColor,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  '${moto.category} • ${moto.engine}',
                  style: const TextStyle(color: greyColor, fontSize: 11),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
