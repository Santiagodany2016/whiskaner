
class NewsItem {
  final String id;
  final String title;
  final String summary;
  final String url;
  final String type; // 'video', 'podcast', 'article', 'book', 'event'
  final String source;
  final String imageUrl;
  final DateTime publishedDate;
  final List<String> tags;
  final bool isBreaking;
  final String region; // 'global', 'scotland', 'ireland', 'japan', etc.

  NewsItem({
    required this.id,
    required this.title,
    required this.summary,
    required this.url,
    required this.type,
    required this.source,
    required this.imageUrl,
    required this.publishedDate,
    required this.tags,
    this.isBreaking = false,
    this.region = 'global',
  });

  factory NewsItem.fromJson(Map<String, dynamic> json) {
    return NewsItem(
      id: json['id']?.toString() ?? '',
      title: json['title']?.toString() ?? '',
      summary: json['summary']?.toString() ?? '',
      url: json['url']?.toString() ?? '',
      type: json['type']?.toString() ?? 'article',
      source: json['source']?.toString() ?? '',
      imageUrl: json['image_url']?.toString() ?? '',
      publishedDate:
          DateTime.tryParse(json['published_date']?.toString() ?? '') ??
              DateTime.now(),
      tags: (json['tags'] is String)
          ? (json['tags'] as String)
              .split(',')
              .map((e) => e.trim())
              .where((e) => e.isNotEmpty)
              .toList()
          : (json['tags'] as List<dynamic>?)
                  ?.map((e) => e.toString())
                  .toList() ??
              [],
      isBreaking: json['is_breaking'] == true,
      region: json['region']?.toString() ?? 'global',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'summary': summary,
      'url': url,
      'type': type,
      'source': source,
      'image_url': imageUrl,
      'published_date': publishedDate.toIso8601String(),
      'tags': tags,
      'is_breaking': isBreaking,
      'region': region,
    };
  }

  // Getter para el icono según el tipo
  String get typeIcon {
    switch (type.toLowerCase()) {
      case 'video':
        return '🎥';
      case 'podcast':
        return '🎧';
      case 'article':
        return '📰';
      case 'book':
        return '📚';
      case 'event':
        return '🎪';
      default:
        return '📄';
    }
  }

  // Getter para el color según el tipo
  String get typeColor {
    switch (type.toLowerCase()) {
      case 'video':
        return '#FF4444';
      case 'podcast':
        return '#9C27B0';
      case 'article':
        return '#2196F3';
      case 'book':
        return '#4CAF50';
      case 'event':
        return '#FF9800';
      default:
        return '#757575';
    }
  }

  // Getter para texto formateado de fecha
  String get formattedDate {
    final now = DateTime.now();
    final difference = now.difference(publishedDate);

    if (difference.inDays == 0) {
      if (difference.inHours == 0) {
        return '${difference.inMinutes}m ago';
      }
      return '${difference.inHours}h ago';
    } else if (difference.inDays == 1) {
      return 'Yesterday';
    } else if (difference.inDays < 7) {
      return '${difference.inDays}d ago';
    } else {
      return '${publishedDate.day}/${publishedDate.month}/${publishedDate.year}';
    }
  }

  // Getter para determinar si es noticia reciente (menos de 24 horas)
  bool get isRecent {
    final now = DateTime.now();
    final difference = now.difference(publishedDate);
    return difference.inHours < 24;
  }
}
