import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../data/content_data.dart';
import '../models/content_model.dart';
import '../constants/app_colors.dart';
import '../providers/settings_provider.dart';
import 'detail_screen.dart';
import 'section_list_screen.dart';

import '../widgets/app_drawer.dart';
import 'search_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const AppDrawer(),
      appBar: AppBar(
        title: const Text('بسم اللہ کی فضیلت'),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {
              Navigator.push(context, MaterialPageRoute(builder: (_) => const SearchScreen()));
            },
          ),
        ],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16.0),
        itemCount: ContentData.sections.length,
        itemBuilder: (context, index) {
          final section = ContentData.sections[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 12.0),
            elevation: 2,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              leading: CircleAvatar(
                backgroundColor: AppColors.goldAccent.withOpacity(0.2),
                child: Text(
                  '${index + 1}',
                  style: TextStyle(
                    color: AppColors.goldAccent, 
                    fontWeight: FontWeight.bold
                  ),
                ),
              ),
              title: Text(
                section.title,
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {
                // If section has multiple items, go to list, else unique detail
                 if (section.items.length > 1) {
                   Navigator.push(
                     context,
                     MaterialPageRoute(builder: (_) => SectionListScreen(section: section)),
                   );
                 } else {
                   Navigator.push(
                     context,
                     MaterialPageRoute(builder: (_) => DetailScreen(item: section.items.first)),
                   );
                 }
              },
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          final lastReadTitle = Provider.of<SettingsProvider>(context, listen: false).lastReadTitle;
          if (lastReadTitle != null) {
            ContentItem? foundItem;
            // Search for the item
            for (var section in ContentData.sections) {
              for (var item in section.items) {
                if (item.title == lastReadTitle) {
                  foundItem = item;
                  break;
                }
              }
              if (foundItem != null) break;
            }
            
            if (foundItem != null) {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => DetailScreen(item: foundItem!)),
              );
            } else {
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Last read item not found')));
            }
          } else {
             ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('No reading history found')));
          }
        },
        label: const Text('پڑھنا جاری رکھیں'), // Resume Reading
        icon: const Icon(Icons.book),
        backgroundColor: AppColors.goldAccent,
      ),
    );
  }
}
