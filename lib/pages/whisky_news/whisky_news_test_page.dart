// ============================================
// WHISKY NEWS TEST PAGE - QUICK TEST
// ============================================

import 'package:flutter/material.dart';
import '../../models/news_item.dart';
import '../../services/whisky_news_api_service.dart';

class WhiskyNewsTestPage extends StatefulWidget {
  const WhiskyNewsTestPage({Key? key}) : super(key: key);

  @override
  State<WhiskyNewsTestPage> createState() => _WhiskyNewsTestPageState();
}

class _WhiskyNewsTestPageState extends State<WhiskyNewsTestPage> {
  String _status = 'Starting...';
  List<NewsItem> _news = [];
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _testConnection();
  }

  Future<void> _testConnection() async {
    setState(() {
      _isLoading = true;
      _status = 'Testing API connection...';
    });

    try {
      // 1. Test API health
      bool healthy = await WhiskyNewsApiService.checkApiHealth();
      if (!healthy) {
        setState(() {
          _status = '❌ API not available. Is the server running on Railway?';
          _isLoading = false;
        });
        return;
      }

      setState(() {
        _status = '✅ API available. Loading news...';
      });

      // 2. Load news
      List<NewsItem> news = await WhiskyNewsApiService.getAllNews();

      setState(() {
        _news = news;
        _status = '✅ Success! Loaded ${news.length} news from PlanetScale';
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _status = '❌ Error: $e';
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1A1A1A),
      appBar: AppBar(
        backgroundColor: const Color(0xFF2D1810),
        title: const Text(
          '🧪 Whisky News - Test',
          style: TextStyle(color: Color(0xFFD4AF37)),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh, color: Color(0xFFD4AF37)),
            onPressed: _testConnection,
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Connection status
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFF2D1810),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: _status.startsWith('✅')
                      ? Colors.green
                      : _status.startsWith('❌')
                          ? Colors.red
                          : const Color(0xFFD4AF37),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Connection Status:',
                    style: TextStyle(
                      color: Color(0xFFD4AF37),
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    _status,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                    ),
                  ),
                  if (_isLoading) ...[
                    const SizedBox(height: 12),
                    const LinearProgressIndicator(
                      color: Color(0xFFD4AF37),
                      backgroundColor: Colors.white24,
                    ),
                  ],
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Instructions
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFF2D1810),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '📋 Instructions:',
                    style: TextStyle(
                      color: Color(0xFFD4AF37),
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    '1. Backend is deployed on Railway\n'
                    '2. Server is at https://trustworthy-laughter-production.up.railway.app\n'
                    '3. Press the refresh button to test',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 14,
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // News list
            if (_news.isNotEmpty) ...[
              const Text(
                '📰 Loaded News:',
                style: TextStyle(
                  color: Color(0xFFD4AF37),
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              Expanded(
                child: ListView.builder(
                  itemCount: _news.length,
                  itemBuilder: (context, index) {
                    final news = _news[index];
                    return Container(
                      margin: const EdgeInsets.only(bottom: 12),
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: const Color(0xFF2D1810),
                        borderRadius: BorderRadius.circular(8),
                        border: news.isBreaking
                            ? Border.all(color: const Color(0xFFD4AF37))
                            : null,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (news.isBreaking)
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: const Color(0xFFD4AF37),
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: const Text(
                                '🚨 BREAKING',
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          if (news.isBreaking) const SizedBox(height: 8),
                          Text(
                            news.title,
                            style: const TextStyle(
                              color: Color(0xFFD4AF37),
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '${WhiskyNewsApiService.formatType(news.type)} • ${WhiskyNewsApiService.formatRegion(news.region)}',
                            style: const TextStyle(
                              color: Colors.white70,
                              fontSize: 12,
                            ),
                          ),
                          if (news.summary.isNotEmpty) ...[
                            const SizedBox(height: 8),
                            Text(
                              news.summary,
                              style: const TextStyle(
                                color: Colors.white60,
                                fontSize: 12,
                              ),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ],
                      ),
                    );
                  },
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
