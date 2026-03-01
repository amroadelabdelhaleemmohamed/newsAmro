import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'core/router/app_router.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url: 'https://yvicfmyjrxxvhyaugzuu.supabase.co',
    anonKey:
        'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Inl2aWNmbXlqcnh4dmh5YXVnenV1Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3NzIxMzU0MjEsImV4cCI6MjA4NzcxMTQyMX0.6PjBNEEJcsscazFQ14PvbD-d9cFcF4K92-AaKWkG2yc',
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      onGenerateRoute: AppRouter.onGenerateRoute,
      initialRoute: AppRouter.homeRoute,
      title: 'Dr. Amr Adel News',
    );
  }
}
