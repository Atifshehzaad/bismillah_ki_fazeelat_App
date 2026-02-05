import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:share_plus/share_plus.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';
import '../models/content_model.dart';
import '../providers/settings_provider.dart';
import '../providers/bookmark_provider.dart';
import '../constants/app_colors.dart';
import '../constants/app_theme.dart';

class DetailScreen extends StatefulWidget {
  final ContentItem item;

  const DetailScreen({super.key, required this.item});

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  bool _isFullscreen = false;

  @override
  void initState() {
    super.initState();
    // Save as last read when opened
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<SettingsProvider>(context, listen: false).setLastRead(widget.item.title);
    });
  }

  void _shareContent() {
    Share.share('${widget.item.title}\n\n${widget.item.arabicText ?? ""}\n\n${widget.item.body}\n\nReference: ${widget.item.reference ?? "N/A"}');
  }

  void _copyContent(BuildContext context) {
    Clipboard.setData(ClipboardData(text: '${widget.item.title}\n\n${widget.item.body}'));
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Copied to clipboard')),
    );
  }

  Future<void> _sendEmail(String subject, String body) async {
    final String email = 'adv.atifshahzad@gmail.com'; // User provided email
    final Uri emailLaunchUri = Uri(
      scheme: 'mailto',
      path: email,
      query: _encodeQueryParameters(<String, String>{
        'subject': subject,
        'body': body,
      }),
    );

    try {
      if (!await launchUrl(emailLaunchUri)) {
        if (mounted) {
           ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Could not launch email app')),
          );
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error launching email: $e')),
        );
      }
    }
  }

  String? _encodeQueryParameters(Map<String, String> params) {
    return params.entries
        .map((MapEntry<String, String> e) =>
            '${Uri.encodeComponent(e.key)}=${Uri.encodeComponent(e.value)}')
        .join('&');
  }

  void _showFeedbackDialog(BuildContext context, String title) {
    final TextEditingController commentController = TextEditingController();
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(title),
        content: TextField(
          controller: commentController,
          maxLines: 5,
          decoration: const InputDecoration(
            hintText: 'اپنا پیغام درج کریں۔۔۔',
            border: OutlineInputBorder(),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(ctx);
              _sendEmail('$title - Bismillah App', commentController.text);
            },
            child: const Text('Send'),
          ),
        ],
      ),
    );
  }

  void _toggleFullscreen() {
    setState(() {
      _isFullscreen = !_isFullscreen;
    });

    if (_isFullscreen) {
      SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
    } else {
      SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    }
    
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(_isFullscreen ? 'Fullscreen Enabled' : 'Fullscreen Disabled')),
    );
  }

  @override
  void dispose() {
    if (_isFullscreen) {
      // Exit fullscreen when leaving the screen
      SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer2<SettingsProvider, BookmarkProvider>(
      builder: (context, settings, bookmarks, child) {
        final isBookmarked = bookmarks.isBookmarked(widget.item.title);
        
        return Scaffold(
          appBar: _isFullscreen ? null : AppBar( // Hide AppBar in fullscreen
            title: Text(widget.item.title, style: const TextStyle(fontSize: 18)),
            actions: [
              IconButton(
                icon: Icon(isBookmarked ? Icons.bookmark : Icons.bookmark_border),
                color: isBookmarked ? AppColors.goldAccent : null,
                onPressed: () {
                  bookmarks.toggleBookmark(widget.item.title);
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
                      _showFeedbackDialog(context, 'Report Error');
                      break;
                    case 'Feedback':
                      // _showFeedbackDialog(context, 'Send Feedback');
                      launchUrl(
                        Uri.parse('market://details?id=com.atifshahzad.bismillah_ki_fazeelat'),
                        mode: LaunchMode.externalApplication,
                      );
                      break;
                    case 'Fullscreen':
                      _toggleFullscreen();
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

          body: GestureDetector(
            onTap: () {
              // Optional: Tap to toggle fullscreen off if it's on?
              // For now, let's keep it manual via menu or back button
            },
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Fullscreen toggle button if AppBar is hidden is problematic as u cant access menu
                  // So we should provide a way to exit fullscreen if AppBar is gone.
                  // Usually standard Android back gesture works, or a floating button.
                  // Let's rely on standard system gestures or add a small FAB if fullscreen.
                  
                  if (widget.item.arabicText != null) ...[
                    Container(
                      padding: const EdgeInsets.all(16),
                      margin: const EdgeInsets.only(bottom: 16),
                      decoration: BoxDecoration(
                        color: AppColors.goldAccent.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: AppColors.goldAccent.withOpacity(0.3)),
                      ),
                      child: Text(
                        widget.item.arabicText!,
                        textAlign: TextAlign.center,
                        textDirection: TextDirection.rtl,
                        style: AppTheme.arabicTextStyle.copyWith(
                          fontSize: settings.fontSize + 8,
                          color: AppColors.goldAccent,
                        ),
                      ),
                    ),
                  ],
                  Text(
                    widget.item.body,
                    textAlign: TextAlign.justify,
                    textDirection: TextDirection.rtl,
                    style: AppTheme.urduTextStyle.copyWith(
                      fontSize: settings.fontSize,
                      height: 1.8,
                    ),
                  ),
                  if (widget.item.reference != null) ...[
                    const SizedBox(height: 20),
                    const Divider(),
                    Text(
                      'حوالہ: ${widget.item.reference}',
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
          ),
          floatingActionButton: _isFullscreen ? FloatingActionButton(
             mini: true,
             backgroundColor: Colors.white24,
             child: const Icon(Icons.fullscreen_exit),
             onPressed: _toggleFullscreen,
          ) : null,
        );
      },
    );
  }
}
