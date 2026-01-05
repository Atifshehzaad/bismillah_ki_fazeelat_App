class ContentItem {
  final String title;
  final String body; // HTML or Markdown or just plain text with newlines
  final String? reference;
  final String? arabicText;

  const ContentItem({
    required this.title,
    required this.body,
    this.reference,
    this.arabicText,
  });
}

class Section {
  final String id;
  final String title;
  final String iconAsset; // or IconData
  final List<ContentItem> items;

  const Section({
    required this.id,
    required this.title,
    required this.items,
    this.iconAsset = '',
  });
}
