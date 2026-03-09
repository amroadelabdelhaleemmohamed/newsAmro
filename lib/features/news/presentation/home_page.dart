import 'package:dr_amr_adel_news/core/localization/app_localization.dart';
import 'package:dr_amr_adel_news/models/model.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import '../data/news_repository.dart';
import '../../../core/router/app_router.dart';
import 'dart:ui' as ui;

class HomePage extends StatelessWidget {
  HomePage({super.key});

  final repo = NewsRepository();
  // NewsModel model = NewsModel(title: '', summary: '', content: '', imageUrl: '', id: '', createdAt: '', author: '', category: '');

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.pushNamed(context, AppRouter.teleRoute);
        },
        tooltip: 'Contact Us',
        child: const Icon(Icons.phone),
      ),
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            AppLocalization.changeLanguage(context);
          },
          icon: Row(
            children: [
              Icon(Icons.language),
              //SizedBox(width: 2),
              Text(context.locale.languageCode),
            ],
          ),
        ),
        title: Text("company_news".tr()),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.login),
            onPressed: () {
              Navigator.pushNamed(context, AppRouter.loginRoute);
              // المفروض يروح لصفحة بحث مش Login 😉
            },
          ),
        ],
      ),
      body: FutureBuilder(
        future: repo.fetchNews(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final news = snapshot.data!;

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: news.length,
            itemBuilder: (context, index) {
              final item = news[index];
              //final imageUrl = item['image_url']?.toString() ?? '';
              // final imageUrl = item['image'] ?? '';
              NewsModel model = NewsModel.fromJson(item);
              return Directionality(
                textDirection: ui.TextDirection.ltr,
                child: GestureDetector(
                  onTap: () {
                    Navigator.pushNamed(
                      context,
                      AppRouter.detailsRoute,
                      arguments: item,
                    );
                  },
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 16),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: Colors.white,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black12,
                          blurRadius: 6,
                          offset: Offset(0, 3),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        if (model.imageUrl.isNotEmpty)
                          ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: Image.network(
                              model.imageUrl,
                              width: 100,
                              height: 100,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) {
                                return Container(
                                  width: 100,
                                  height: 100,
                                  color: Colors.grey[300],
                                  child: const Icon(Icons.broken_image),
                                );
                              },
                            ),
                          ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const SizedBox(width: 12),
                              Text(
                                model.title,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                model.summary,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(color: Colors.grey),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                model.author,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(color: Colors.grey),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
