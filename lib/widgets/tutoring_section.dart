import 'package:flutter/material.dart';
import '../data/tile_details.dart';
import 'subject_tile.dart';

class TutoringSection extends StatelessWidget {
  final void Function(TileDetail) onTileTap;

  const TutoringSection({super.key, required this.onTileTap});

  @override
  Widget build(BuildContext context) {
    final maths = TileDetails.nscMaths;
    final physics = TileDetails.nscPhysicalSciences;

    return LayoutBuilder(
      builder: (context, constraints) {
        final isWide = constraints.maxWidth > 800;
        final width = isWide ? constraints.maxWidth / 2 - 16 : double.infinity;

        return Wrap(
          spacing: 20,
          runSpacing: 20,
          children: [
            SizedBox(
              width: width,
              child: SubjectTile(
                title: maths.title,
                subtitle: 'Grades 10-12 • NSC CAPS',
                onTap: () => onTileTap(maths),
              ),
            ),
            SizedBox(
              width: width,
              child: SubjectTile(
                title: physics.title,
                subtitle: 'Grades 10-12 • NSC CAPS',
                onTap: () => onTileTap(physics),
              ),
            ),
          ],
        );
      },
    );
  }
}
