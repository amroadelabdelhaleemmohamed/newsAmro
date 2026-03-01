import 'package:dr_amr_adel_news/features/news/presentation/admin_page.dart';
import 'package:dr_amr_adel_news/features/news/presentation/login_page.dart';
import 'package:flutter/material.dart';
import '../../features/news/presentation/home_page.dart';
import '../../features/news/presentation/details_page.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class AppRouter {
  static const String homeRoute = '/';
  static const String detailsRoute = '/details';
  static const String loginRoute = '/login';
  static const String adminRoute = '/admin';

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case homeRoute:
        return MaterialPageRoute(builder: (_) => HomePage());
      case detailsRoute:
        final news = settings.arguments as Map<String, dynamic>? ?? {};
        return MaterialPageRoute(builder: (_) => DetailsPage(news: news));
      case loginRoute:
        return MaterialPageRoute(builder: (_) => const LoginPage());
      case adminRoute:
        final session = Supabase.instance.client.auth.currentSession;
        if (session == null) {
          return MaterialPageRoute(builder: (_) => const LoginPage());
        }
        return MaterialPageRoute(builder: (_) => const AdminPage());
      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(child: Text('No route defined for ${settings.name}')),
          ),
        );
    }
  }
}
