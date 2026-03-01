import 'package:flutter/material.dart';
import '../data/news_repository.dart';
import '../../../core/router/app_router.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});

  final repo = NewsRepository();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Dr. Amr Adel News"),
        actions: [
          IconButton(
            icon: Icon(Icons.search), // أيقونة البحث
            onPressed: () {
              Navigator.pushNamed(context, AppRouter.loginRoute);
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

          return ListView.separated(
            itemCount: 100,
            separatorBuilder: (_, __) => const Divider(),
            itemBuilder: (context, index) {
              final item = news[0];

              return SizedBox(
                width: 100,
                child: ListTile(
                  title: SizedBox(
                    width: 100,
                    child: Text(
                      item['title'],
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                  subtitle: SizedBox(
                    width: 100,
                    child: Text(item['summary'] ?? ''),
                  ),
                  onTap: () {
                    Navigator.pushNamed(
                      context,
                      AppRouter.detailsRoute,
                      arguments: item,
                    );
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}
