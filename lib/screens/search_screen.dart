import 'package:flutter/material.dart';
import '../data/content_data.dart';
import '../models/content_model.dart';
import 'detail_screen.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  String _query = '';
  List<ContentItem> _results = [];

  void _search(String query) {
    setState(() {
      _query = query;
      if (query.isEmpty) {
        _results = [];
      } else {
        _results = [];
        for (var section in ContentData.sections) {
          for (var item in section.items) {
            if (item.title.contains(query) || item.body.contains(query) || (item.arabicText?.contains(query) ?? false)) {
              _results.add(item);
            }
          }
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: TextField(
          autofocus: true,
          decoration: const InputDecoration(
            hintText: 'تلاش کریں... (Search)',
            border: InputBorder.none,
            hintStyle: TextStyle(color: Colors.blueGrey),
          ),
          style: const TextStyle(color: Colors.yellow),
          onChanged: _search,
        ),
      ),
      body: _query.isEmpty
          ? const Center(child: Text('Please enter text to search'))
          : _results.isEmpty
              ? const Center(child: Text('No results found / کوئی نتیجہ نہیں ملا'))
              : ListView.separated(
                  itemCount: _results.length,
                  separatorBuilder: (ctx, i) => const Divider(),
                  itemBuilder: (context, index) {
                    final item = _results[index];
                    return ListTile(
                      title: Text(item.title, style: const TextStyle(fontWeight: FontWeight.bold)),
                      subtitle: Text(
                        item.body.replaceAll('\n', ' ').substring(0, item.body.length > 50 ? 50 : item.body.length) + '...',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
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
