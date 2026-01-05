import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/bookmark_provider.dart';
import '../data/content_data.dart';
import '../models/content_model.dart';
import 'detail_screen.dart';

class BookmarksScreen extends StatelessWidget {
  const BookmarksScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('پسندیدہ (Bookmarks)'),
      ),
      body: Consumer<BookmarkProvider>(
        builder: (context, provider, child) {
          if (provider.bookmarkedTitles.isEmpty) {
            return const Center(child: Text('No bookmarks yet'));
          }

          // Find items by title (inefficient but okay for small data)
          final bookmarkedItems = <ContentItem>[];
          for (var section in ContentData.sections) {
            for (var item in section.items) {
              if (provider.isBookmarked(item.title)) {
                bookmarkedItems.add(item);
              }
            }
          }

          return ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: bookmarkedItems.length,
            separatorBuilder: (ctx, i) => const Divider(),
            itemBuilder: (context, index) {
              final item = bookmarkedItems[index];
              return ListTile(
                title: Text(item.title, style: const TextStyle(fontWeight: FontWeight.bold)),
                trailing: IconButton(
                  icon: const Icon(Icons.delete, color: Colors.redAccent),
                  onPressed: () {
                    provider.toggleBookmark(item.title);
                    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Removed from bookmarks')));
                  },
                ),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => DetailScreen(item: item)),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}
