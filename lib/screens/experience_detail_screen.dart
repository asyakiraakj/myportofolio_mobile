import 'package:flutter/material.dart';
import 'package:myportofolio_mobile/models/experience.dart';

class ExperienceDetailScreen extends StatelessWidget {
  final Experience experience;

  const ExperienceDetailScreen({super.key, required this.experience});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(experience.title)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image(image: AssetImage(experience.thumbnail)),
            const SizedBox(height: 12),
            Text('Category: ${experience.category}'),
            const SizedBox(height: 12),
            Text('Period: ${experience.startedAt} - ${experience.endedAt}'),
            const SizedBox(height: 12),
            Text(experience.description),
          ],
        ),
      ),
    );
  }
}
