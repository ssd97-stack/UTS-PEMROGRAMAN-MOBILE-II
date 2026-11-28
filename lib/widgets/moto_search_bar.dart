import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

class MotoSearchBar extends StatelessWidget {
  final ValueChanged<String> onChanged;

  const MotoSearchBar({super.key, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 15),
      decoration: BoxDecoration(
        color: const Color.fromARGB(255, 255, 255, 255),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          const Icon(Icons.search, color: Color.fromARGB(255, 0, 0, 0)),
          const SizedBox(width: 10),
          Expanded(
            child: TextField(
              onChanged: onChanged,
              style: const TextStyle(color: Color.fromARGB(255, 0, 0, 0)),
              decoration: const InputDecoration(
                hintText: 'Cari sepeda motor...',
                hintStyle: TextStyle(color: greyColor),
                border: InputBorder.none,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
