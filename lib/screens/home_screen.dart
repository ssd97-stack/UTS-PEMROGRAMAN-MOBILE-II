import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../data/moto_data.dart';
import '../providers/moto_provider.dart';
import '../theme/app_colors.dart';
import '../widgets/featured_moto.dart';
import '../widgets/moto_card.dart';
import '../widgets/moto_category_list.dart';
import '../widgets/moto_search_bar.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<MotoProvider>();
    final motos = provider.filteredMotos;

    return Scaffold(
      backgroundColor: bgColor,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // HEADER
              Row(
                children: [
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'MotoPedia',
                          style: TextStyle(
                            color: whiteColor,
                            fontSize: 25,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          'Explore the world of motorcycles',
                          style: TextStyle(color: greyColor, fontSize: 12),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: cardColor,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.person_outline, color: whiteColor),
                  ),
                ],
              ),

              const SizedBox(height: 25),

              MotoSearchBar(onChanged: context.read<MotoProvider>().searchMoto),

              const SizedBox(height: 25),

              // KATEGORI
              const Text(
                'Kategori Motor',
                style: TextStyle(
                  color: whiteColor,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 12),

              MotoCategoryList(
                categories: provider.categories,
                selectedCategory: provider.selectedCategory,
                onSelected: context.read<MotoProvider>().selectCategory,
              ),

              const SizedBox(height: 25),

              // MOTOR UNGGULAN
              const Text(
                'Motor Unggulan',
                style: TextStyle(
                  color: whiteColor,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 12),

              if (motoList.isNotEmpty) FeaturedMotoCard(moto: motoList.first),

              const SizedBox(height: 25),

              // DAFTAR MOTOR
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Jelajahi Motor',
                    style: TextStyle(
                      color: whiteColor,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    '${motos.length} Motor',
                    style: const TextStyle(color: greyColor, fontSize: 12),
                  ),
                ],
              ),

              const SizedBox(height: 15),

              if (motos.isEmpty)
                const Center(
                  child: Padding(
                    padding: EdgeInsets.all(30),
                    child: Text(
                      'Info Motor Sedang Kosong',
                      style: TextStyle(color: greyColor),
                    ),
                  ),
                )
              else
                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: motos.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: 0.72,
                  ),
                  itemBuilder: (context, index) {
                    return MotoCard(moto: motos[index]);
                  },
                ),
            ],
          ),
        ),
      ),
    );
  }
}
