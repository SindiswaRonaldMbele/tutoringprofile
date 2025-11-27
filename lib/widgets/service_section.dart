import 'package:flutter/material.dart';
import 'package:my_profile/widgets/services_card.dart';
import '../data/tile_details.dart';

class ServicesSection extends StatelessWidget {
  final void Function(TileDetail) onTileTap;

  const ServicesSection({super.key, required this.onTileTap});

  @override
  Widget build(BuildContext context) {
    final tiles = [
      TileDetails.appliedMaths,
      TileDetails.statistics,
      TileDetails.python,
      TileDetails.universityModules,
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Academic Subjects & Skills',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),
        const SizedBox(height: 16),
        Wrap(
          spacing: 20,
          runSpacing: 20,
          children: tiles
              .map(
                (d) => SkillCategoryCard(
                  title: d.title,
                  items: d.highlights.take(3).toList(),
                  onTap: () => onTileTap(d),
                ),
              )
              .toList(),
        ),
        const SizedBox(height: 32),
        Text(
          'Freelance Data / Writing Help',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),
        const SizedBox(height: 16),
        Wrap(
          spacing: 20,
          runSpacing: 20,
          children: [
            SimpleListCard(
              title: TileDetails.dataCleaning.title,
              items: TileDetails.dataCleaning.highlights,
              onTap: () => onTileTap(TileDetails.dataCleaning),
            ),
            SimpleListCard(
              title: TileDetails.writingSupport.title,
              items: TileDetails.writingSupport.highlights,
              onTap: () => onTileTap(TileDetails.writingSupport),
            ),
          ],
        ),
        const SizedBox(height: 32),
        Text(
          'Digital & Excel Services',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),
        const SizedBox(height: 16),
        Wrap(
          spacing: 20,
          runSpacing: 20,
          children: [
            SimpleListCard(
              title: TileDetails.digitalDesign.title,
              items: TileDetails.digitalDesign.highlights,
              onTap: () => onTileTap(TileDetails.digitalDesign),
            ),
            SimpleListCard(
              title: TileDetails.excelFixing.title,
              items: TileDetails.excelFixing.highlights,
              onTap: () => onTileTap(TileDetails.excelFixing),
            ),
            SimpleListCard(
              title: TileDetails.dataAnalysis.title,
              items: TileDetails.dataAnalysis.highlights,
              onTap: () => onTileTap(TileDetails.dataAnalysis),
            ),
          ],
        ),
      ],
    );
  }
}
