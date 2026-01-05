import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:share_plus/share_plus.dart';
import 'package:provider/provider.dart';
import '../models/content_model.dart';
import '../providers/settings_provider.dart';
import '../providers/bookmark_provider.dart';
import '../constants/app_colors.dart';
import '../constants/app_theme.dart';

class DetailScreen extends StatelessWidget {
  final ContentItem item;

  const DetailScreen({super.key, required this.item});

  void _shareContent() {
    Share.share('${item.title}\n\n${item.arabicText ?? ""}\n\n${item.body}\n\nReference: ${item.reference ?? "N/A"}');
  }

  void _copyContent(BuildContext context) {
    Clipboard.setData(ClipboardData(text: '${item.title}\n\n${item.body}'));
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Copied to clipboard')),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Save as last read when opened
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<SettingsProvider>(context, listen: false).setLastRead(item.title);
    });

    return Consumer2<SettingsProvider, BookmarkProvider>(
      builder: (context, settings, bookmarks, child) {
        final isBookmarked = bookmarks.isBookmarked(item.title);
        
        return Scaffold(
          appBar: AppBar(
            title: Text(item.title, style: const TextStyle(fontSize: 18)),
            actions: [
              IconButton(
                icon: Icon(isBookmarked ? Icons.bookmark : Icons.bookmark_border),
                color: isBookmarked ? AppColors.goldAccent : null,
                onPressed: () {
                  bookmarks.toggleBookmark(item.title);
                },
              ),
              PopupMenuButton<String>(
                onSelected: (value) {
                  switch (value) {
                    case 'Share':
                      _shareContent();
                      break;
                    case 'Copy':
                      _copyContent(context);
                      break;
                    case 'ZoomIn':
                      settings.setFontSize(settings.fontSize + 2);
                      break;
                    case 'ZoomOut':
                      settings.setFontSize(settings.fontSize - 2);
                      break;
                    case 'Report':
                    case 'Feedback':
                      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Feedback/Report feature coming soon')));
                      break;
                    case 'Fullscreen':
                      // Toggle full screen logic here (requires stateful widget or provider, for now just toast)
                      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Toggled Fullscreen')));
                      break;
                  }
                },
                itemBuilder: (BuildContext context) {
                  return [
                    const PopupMenuItem(value: 'Share', child: Row(children: [Icon(Icons.share), SizedBox(width: 8), Text('Share')])),
                    const PopupMenuItem(value: 'Copy', child: Row(children: [Icon(Icons.copy), SizedBox(width: 8), Text('Copy')])),
                    const PopupMenuDivider(),
                    const PopupMenuItem(value: 'Report', child: Row(children: [Icon(Icons.flag), SizedBox(width: 8), Text('Report Error')])),
                    const PopupMenuItem(value: 'Feedback', child: Row(children: [Icon(Icons.feedback), SizedBox(width: 8), Text('Send Feedback')])),
                    const PopupMenuItem(value: 'Fullscreen', child: Row(children: [Icon(Icons.fullscreen), SizedBox(width: 8), Text('Toggle Fullscreen')])),
                    const PopupMenuDivider(),
                    const PopupMenuItem(value: 'ZoomIn', child: Row(children: [Icon(Icons.zoom_in), SizedBox(width: 8), Text('Increase Font')])),
                    const PopupMenuItem(value: 'ZoomOut', child: Row(children: [Icon(Icons.zoom_out), SizedBox(width: 8), Text('Decrease Font')])),
                  ];
                },
              ),
            ],
          ),

          body: SingleChildScrollView(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (item.arabicText != null) ...[
                  Container(
                    padding: const EdgeInsets.all(16),
                    margin: const EdgeInsets.only(bottom: 16),
                    decoration: BoxDecoration(
                      color: AppColors.goldAccent.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: AppColors.goldAccent.withOpacity(0.3)),
                    ),
                    child: Text(
                      item.arabicText!,
                      textAlign: TextAlign.center,
                      style: AppTheme.arabicTextStyle.copyWith(
                        fontSize: settings.fontSize + 8,
                        color: AppColors.goldAccent,
                      ),
                    ),
                  ),
                ],
                Text(
                  item.body,
                  textAlign: TextAlign.justify,
                  style: AppTheme.urduTextStyle.copyWith(
                    fontSize: settings.fontSize,
                    height: 1.8,
                  ),
                ),
                if (item.reference != null) ...[
                  const SizedBox(height: 20),
                  const Divider(),
                  Text(
                    'حوالہ: ${item.reference}',
                    style: TextStyle(
                      fontSize: settings.fontSize - 2,
                      color: Colors.grey,
                      fontStyle: FontStyle.italic,
                    ),
                    textAlign: TextAlign.left,
                  ),
                ],
              ],
            ),
          ),
        );
      },
    );
  }
}
