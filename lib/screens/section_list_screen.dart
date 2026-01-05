import 'package:flutter/material.dart';
import '../models/content_model.dart';
import '../constants/app_colors.dart';
import '../constants/app_theme.dart';
import 'detail_screen.dart';

class SectionListScreen extends StatelessWidget {
  final Section section;

  const SectionListScreen({super.key, required this.section});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(section.title),
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: section.items.length,
        separatorBuilder: (ctx, i) => const Divider(),
        itemBuilder: (context, index) {
          final item = section.items[index];
          return ListTile(
            title: Text(
              item.title,
              style: AppTheme.urduTextStyle.copyWith(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            subtitle: Text(
              item.body.substring(0, item.body.length > 50 ? 50 : item.body.length) + "...",
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            trailing: const Icon(Icons.arrow_forward_ios, size: 14),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => DetailScreen(item: item)),
              );
            },
          );
        },
      ),
    );
  }
}
