import 'package:flutter/material.dart';

class DetailsPage extends StatelessWidget {
  final Map<String, dynamic> news;

  const DetailsPage({super.key, required this.news});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(news['title'] ?? '')),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final width = constraints.maxWidth;

          if (width >= 1000) {
            return _buildDesktopLayout(width);
          } else if (width >= 600) {
            return _buildTabletLayout(width);
          } else {
            return _buildMobileLayout();
          }
        },
      ),
    );
  }

  // 💻 Desktop
  Widget _buildDesktopLayout(double width) {
    return Center(
      child: Container(
        constraints: const BoxConstraints(maxWidth: 1200),
        padding: const EdgeInsets.all(32),
        child: SingleChildScrollView(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (news['image_url'] != null)
                Expanded(
                  flex: 2,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: Image.network(
                      news['image_url'],
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
              const SizedBox(width: 40),
              Expanded(flex: 3, child: _ArticleContent(article: news)),
            ],
          ),
        ),
      ),
    );
  }

  // 📲 Tablet
  Widget _buildTabletLayout(double width) {
    return Center(
      child: Container(
        constraints: const BoxConstraints(maxWidth: 900),
        padding: const EdgeInsets.all(24),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (news['image_url'] != null)
                ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Image.network(
                    news['image_url'],
                    height: 350,
                    width: double.infinity,
                    fit: BoxFit.contain,
                  ),
                ),
              const SizedBox(height: 30),
              _ArticleContent(article: news),
            ],
          ),
        ),
      ),
    );
  }

  // 📱 Mobile
  Widget _buildMobileLayout() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (news['image_url'] != null)
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.network(
                news['image_url'],
                width: double.infinity,
                height: 250,
                fit: BoxFit.contain,
              ),
            ),
          const SizedBox(height: 20),
          _ArticleContent(article: news),
        ],
      ),
    );
  }
}

class _ArticleContent extends StatelessWidget {
  final Map<String, dynamic> article;

  const _ArticleContent({required this.article});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          article['title'] ?? '',
          style: TextStyle(
            fontSize: width > 1000 ? 32 : 26,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 15),
        Text(
          article['summary'] ?? '',
          style: TextStyle(
            fontSize: width > 1000 ? 20 : 18,
            color: Colors.grey[700],
          ),
        ),
        const SizedBox(height: 25),
        Text(
          article['author'] ?? '',
          style: TextStyle(
            fontSize: width > 1000 ? 20 : 18,
            color: Colors.grey[700],
          ),
        ),
        const SizedBox(height: 25),
        Text(
          article['content'] ?? '',
          style: TextStyle(fontSize: width > 1000 ? 20 : 17, height: 1.8),
        ),
      ],
    );
  }
}
