import 'package:supabase_flutter/supabase_flutter.dart';

class NewsRepository {
  final supabase = Supabase.instance.client;

  Future<List<Map<String, dynamic>>> fetchNews() async {
    final response = await supabase
        .from('news')
        .select()
        .order('created_at', ascending: false);

    return List<Map<String, dynamic>>.from(response);
  }
}
