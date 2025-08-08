// ============================================
// WHISKY NEWS PAGE - REDESIGNED
// ============================================

import 'dart:math';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:go_router/go_router.dart';
import '../../models/news_item.dart';
import '../../services/whisky_news_api_service.dart';

class WhiskyNewsPage extends StatefulWidget {
  const WhiskyNewsPage({Key? key}) : super(key: key);

  @override
  State<WhiskyNewsPage> createState() => _WhiskyNewsPageState();
}

class _WhiskyNewsPageState extends State<WhiskyNewsPage> {
  List<NewsItem> _allNews = [];
  List<NewsItem> _filteredNews = [];
  bool _isLoading = true;
  String _error = '';
  String _selectedType = 'all';
  String _selectedRegion = 'all';
  bool _showBreakingOnly = false;

  // List of available random images
  final List<String> _randomImages = [
    'assets/images/news/whisky-1.png',
    'assets/images/news/whisky-2.png',
    'assets/images/news/whisky-3.png',
    'assets/images/news/whisky-4.png',
    'assets/images/news/whisky-5.png',
    'assets/images/news/whisky-6.png',
    'assets/images/news/whisky-7.png',
    'assets/images/news/whisky-8.png',
    'assets/images/news/whisky-9.png',
    'assets/images/news/whisky-10.png',
    'assets/images/news/whisky-11.png',
    'assets/images/news/whisky-12.png',
    'assets/images/news/whisky-13.png',
    'assets/images/news/whisky-14.png',
    'assets/images/news/whisky-15.png',
    'assets/images/news/whisky-16.png',
    'assets/images/news/whisky-17.png',
    'assets/images/news/whisky-18.png',
    'assets/images/news/whisky-19.png',
    'assets/images/news/whisky-20.png',
  ];

  @override
  void initState() {
    super.initState();
    _loadNews();
  }

  // ============================================
  // LOAD NEWS
  // ============================================

  Future<void> _loadNews() async {
    setState(() {
      _isLoading = true;
      _error = '';
    });

    try {
      // Check API health first
      bool apiHealthy = await WhiskyNewsApiService.checkApiHealth();
      if (!apiHealthy) {
        throw Exception(
            'API not available. Make sure the server is running on Railway');
      }

      List<NewsItem> news = await WhiskyNewsApiService.getAllNews();

      setState(() {
        _allNews = news;
        _filteredNews = news;
        _isLoading = false;
      });

      _applyFilters();
    } catch (e) {
      setState(() {
        _error = e.toString();
        _isLoading = false;
      });
    }
  }

  // ============================================
  // APPLY FILTERS
  // ============================================

  void _applyFilters() {
    List<NewsItem> filtered = List.from(_allNews);

    // Filter by breaking news
    if (_showBreakingOnly) {
      filtered = filtered.where((news) => news.isBreaking).toList();
    }

    // Filter by type
    if (_selectedType != 'all') {
      filtered = filtered.where((news) => news.type == _selectedType).toList();
    }

    // Filter by region
    if (_selectedRegion != 'all') {
      filtered =
          filtered.where((news) => news.region == _selectedRegion).toList();
    }

    setState(() {
      _filteredNews = filtered;
    });
  }

  // ============================================
  // LAUNCH URL
  // ============================================

  Future<void> _launchUrl(String url) async {
    try {
      final Uri uri = Uri.parse(url);
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri, mode: LaunchMode.externalApplication);
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Could not open link: $url')),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error opening link: $e')),
      );
    }
  }

  // ============================================
  // BUILD NEWS IMAGE WITH FALLBACK
  // ============================================

  Widget _buildNewsImage(NewsItem news) {
    // Check if news has an image URL and it's not empty
    if (news.imageUrl.isNotEmpty) {
      // Try to load the original image from the news
      return Image.network(
        news.imageUrl,
        width: double.infinity,
        height: 200,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          // If original image fails to load, show default image
          return _buildDefaultImage();
        },
        loadingBuilder: (context, child, loadingProgress) {
          if (loadingProgress == null) return child;
          return Container(
            width: double.infinity,
            height: 200,
            color: const Color(0xFF1A1A1A),
            child: const Center(
              child: CircularProgressIndicator(
                color: Color(0xFFD4AF37),
              ),
            ),
          );
        },
      );
    } else {
      // No image URL provided, show default image
      return _buildDefaultImage();
    }
  }

  // ============================================
  // GET RANDOM WHISKY IMAGE
  // ============================================

  String _getRandomWhiskyImage() {
    final random = Random();
    return _randomImages[random.nextInt(_randomImages.length)];
  }

  // ============================================
  // BUILD DEFAULT IMAGE
  // ============================================

  Widget _buildDefaultImage() {
    // Use a random whisky image from assets
    return Image.asset(
      _getRandomWhiskyImage(),
      width: double.infinity,
      height: 200,
      fit: BoxFit.cover,
      errorBuilder: (context, error, stackTrace) {
        // If random image fails, show gradient placeholder
        return Container(
          width: double.infinity,
          height: 200,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                const Color(0xFFD4AF37).withOpacity(0.3),
                const Color(0xFF8B4513).withOpacity(0.3),
              ],
            ),
          ),
          child: const Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.local_bar,
                  size: 48,
                  color: Color(0xFFD4AF37),
                ),
                SizedBox(height: 8),
                Text(
                  'Whisky News',
                  style: TextStyle(
                    color: Color(0xFFD4AF37),
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  // ============================================
  // BUILD UI
  // ============================================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        automaticallyImplyLeading: false,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back,
            color: Colors.white,
            size: 24.0,
          ),
          onPressed: () {
            context.pushReplacementNamed('Landing');
          },
        ),
        title: Text(
          'Whisky News',
          style: TextStyle(
            color: Colors.white,
            fontSize: 22.0,
            fontWeight: FontWeight.w500,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh, color: Colors.white),
            onPressed: _loadNews,
          ),
        ],
        centerTitle: false,
        elevation: 2.0,
      ),
      body: Column(
        children: [
          // ============================================
          // FILTERS
          // ============================================
          Container(
            padding: const EdgeInsets.all(16),
            decoration: const BoxDecoration(
              color: Colors.black,
              boxShadow: [
                BoxShadow(
                  color: Colors.black26,
                  blurRadius: 4,
                  offset: Offset(0, 2),
                ),
              ],
            ),
            child: Column(
              children: [
                // Breaking News Toggle
                Row(
                  children: [
                    const Text(
                      '🚨 Breaking News Only',
                      style: TextStyle(color: Colors.white, fontSize: 16),
                    ),
                    const Spacer(),
                    Switch(
                      value: _showBreakingOnly,
                      onChanged: (value) {
                        setState(() {
                          _showBreakingOnly = value;
                        });
                        _applyFilters();
                      },
                      activeColor: const Color(0xFFD4AF37),
                    ),
                  ],
                ),
                const SizedBox(height: 12),

                // Type and Region Filters
                Row(
                  children: [
                    // Type Filter
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Type:',
                            style:
                                TextStyle(color: Colors.white70, fontSize: 14),
                          ),
                          DropdownButton<String>(
                            value: _selectedType,
                            dropdownColor: Colors.black,
                            style: const TextStyle(color: Colors.white),
                            items: [
                              const DropdownMenuItem(
                                  value: 'all', child: Text('🌟 All')),
                              ...WhiskyNewsApiService.getValidTypes().map(
                                (type) => DropdownMenuItem(
                                  value: type,
                                  child: Text(
                                      WhiskyNewsApiService.formatType(type)),
                                ),
                              ),
                            ],
                            onChanged: (value) {
                              setState(() {
                                _selectedType = value!;
                              });
                              _applyFilters();
                            },
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 16),

                    // Region Filter
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Region:',
                            style:
                                TextStyle(color: Colors.white70, fontSize: 14),
                          ),
                          DropdownButton<String>(
                            value: _selectedRegion,
                            dropdownColor: Colors.black,
                            style: const TextStyle(color: Colors.white),
                            items: [
                              const DropdownMenuItem(
                                  value: 'all', child: Text('🌍 All')),
                              ...WhiskyNewsApiService.getValidRegions().map(
                                (region) => DropdownMenuItem(
                                  value: region,
                                  child: Text(WhiskyNewsApiService.formatRegion(
                                      region)),
                                ),
                              ),
                            ],
                            onChanged: (value) {
                              setState(() {
                                _selectedRegion = value!;
                              });
                              _applyFilters();
                            },
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // ============================================
          // MAIN CONTENT
          // ============================================
          Expanded(
            child: _isLoading
                ? const Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        CircularProgressIndicator(color: Color(0xFFD4AF37)),
                        SizedBox(height: 16),
                        Text(
                          'Loading whisky news...',
                          style: TextStyle(color: Colors.white70),
                        ),
                      ],
                    ),
                  )
                : _error.isNotEmpty
                    ? Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(
                              Icons.error_outline,
                              color: Colors.red,
                              size: 64,
                            ),
                            const SizedBox(height: 16),
                            const Text(
                              'Error loading news',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 32),
                              child: Text(
                                _error,
                                style: const TextStyle(color: Colors.white70),
                                textAlign: TextAlign.center,
                              ),
                            ),
                            const SizedBox(height: 16),
                            ElevatedButton(
                              onPressed: _loadNews,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFFD4AF37),
                                foregroundColor: Colors.black,
                              ),
                              child: const Text('Retry'),
                            ),
                          ],
                        ),
                      )
                    : _filteredNews.isEmpty
                        ? const Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.article_outlined,
                                  color: Colors.white54,
                                  size: 64,
                                ),
                                SizedBox(height: 16),
                                Text(
                                  'No news available',
                                  style: TextStyle(
                                    color: Colors.white70,
                                    fontSize: 18,
                                  ),
                                ),
                                SizedBox(height: 8),
                                Text(
                                  'Try changing the filters',
                                  style: TextStyle(color: Colors.white54),
                                ),
                              ],
                            ),
                          )
                        : RefreshIndicator(
                            onRefresh: _loadNews,
                            color: const Color(0xFFD4AF37),
                            child: ListView.builder(
                              padding: const EdgeInsets.all(16),
                              itemCount: _filteredNews.length,
                              itemBuilder: (context, index) {
                                final news = _filteredNews[index];
                                return _buildNewsCard(news);
                              },
                            ),
                          ),
          ),
        ],
      ),
    );
  }

  // ============================================
  // BUILD NEWS CARD - BLOG STYLE
  // ============================================

  Widget _buildNewsCard(NewsItem news) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A1A),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: news.isBreaking
              ? const Color(0xFFD4AF37)
              : const Color(0xFF333333),
          width: news.isBreaking ? 2 : 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.5),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: InkWell(
        onTap: () => _launchUrl(news.url),
        borderRadius: BorderRadius.circular(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image with fallback to default
            Container(
              height: 200,
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(16),
                  topRight: Radius.circular(16),
                ),
              ),
              child: ClipRRect(
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(16),
                  topRight: Radius.circular(16),
                ),
                child: _buildNewsImage(news),
              ),
            ),

            // Content
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Category and Breaking News badge
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: const Color(0xFFD4AF37),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          WhiskyNewsApiService.formatType(news.type)
                              .toUpperCase(),
                          style: const TextStyle(
                            color: Colors.black,
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 1,
                          ),
                        ),
                      ),
                      if (news.isBreaking) ...[
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: Colors.red,
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: const Text(
                            'BREAKING',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 1,
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                  const SizedBox(height: 12),

                  // Title
                  Text(
                    news.title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      height: 1.3,
                    ),
                  ),
                  const SizedBox(height: 12),

                  // Summary
                  if (news.summary.isNotEmpty)
                    Text(
                      news.summary,
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 14,
                        height: 1.5,
                      ),
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                    ),
                  const SizedBox(height: 16),

                  // Footer with metadata
                  Row(
                    children: [
                      // Region
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          WhiskyNewsApiService.formatRegion(news.region),
                          style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 12,
                          ),
                        ),
                      ),
                      const Spacer(),

                      // Source
                      if (news.source.isNotEmpty)
                        Text(
                          news.source,
                          style: const TextStyle(
                            color: Colors.white54,
                            fontSize: 12,
                            fontStyle: FontStyle.italic,
                          ),
                        ),
                    ],
                  ),

                  // Tags
                  if (news.tags.isNotEmpty) ...[
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 6,
                      runSpacing: 6,
                      children: news.tags.take(5).map((tag) {
                        return Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: const Color(0xFFD4AF37).withOpacity(0.2),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: const Color(0xFFD4AF37).withOpacity(0.3),
                            ),
                          ),
                          child: Text(
                            '#$tag',
                            style: const TextStyle(
                              color: Color(0xFFD4AF37),
                              fontSize: 11,
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ],

                  // Read More button
                  const SizedBox(height: 16),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    decoration: BoxDecoration(
                      border: Border.all(color: const Color(0xFFD4AF37)),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Text(
                      'Read More',
                      style: TextStyle(
                        color: Color(0xFFD4AF37),
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
