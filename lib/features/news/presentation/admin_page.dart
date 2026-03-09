import 'dart:typed_data';
import 'package:dr_amr_adel_news/core/localization/app_localization.dart';
import 'package:dr_amr_adel_news/models/model.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class AdminPage extends StatefulWidget {
  const AdminPage({super.key});

  @override
  State<AdminPage> createState() => _AdminPageState();
}

class _AdminPageState extends State<AdminPage> {
  final supabase = Supabase.instance.client;

  final titleController = TextEditingController();
  final summaryController = TextEditingController();
  final contentController = TextEditingController();
  final autherController = TextEditingController();
  final categoryController = TextEditingController();

  Uint8List? selectedImageBytes;
  String? editingId;

  /// ---------------- IMAGE PICKER (WEB SAFE) ----------------
  Future<void> pickImage() async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(source: ImageSource.gallery);

    if (picked != null) {
      final bytes = await picked.readAsBytes();

      setState(() {
        selectedImageBytes = bytes;
      });
    }
  }

  /// ---------------- UPLOAD TO SUPABASE STORAGE ----------------
  Future<String?> uploadImage(Uint8List imageBytes) async {
    final fileName = '${DateTime.now().millisecondsSinceEpoch}.png';

    await supabase.storage
        .from('news-images')
        .uploadBinary(fileName, imageBytes);

    final imageUrl = supabase.storage
        .from('news-images')
        .getPublicUrl(fileName);

    return imageUrl;
  }

  /// ---------------- SAVE (ADD / UPDATE) ----------------
  Future<void> saveNews() async {
    String? imageUrl;

    if (selectedImageBytes != null) {
      imageUrl = await uploadImage(selectedImageBytes!);
    }

    if (editingId == null) {
      NewsModel news1 = NewsModel(
        title: titleController.text,
        summary: summaryController.text,
        content: contentController.text,
        imageUrl: imageUrl!,
        author: autherController.text,
        category: categoryController.text,
      );
      await supabase.from('news').insert(news1.toJson());

      showMessage("article_published".tr());
    } else {
      await supabase
          .from('news')
          .update({
            'title': titleController.text,
            'summary': summaryController.text,
            'content': contentController.text,
            'author': autherController.text,
            'category': categoryController.text,
            if (imageUrl != null) 'image_url': imageUrl,
          })
          .eq('id', editingId!);

      showMessage("article_updated".tr());
      editingId = null;
    }

    clearFields();
    setState(() {});
  }

  /// ---------------- DELETE ----------------
  Future<void> deleteNews(Map<String, dynamic> article) async {
    try {
      final imageUrl = article['image_url'];

      /// حذف الصورة من Storage
      if (imageUrl != null && imageUrl.isNotEmpty) {
        /// استخراج اسم الملف من الرابط
        final fileName = imageUrl.split('/').last;

        await supabase.storage.from('news-images').remove(['$fileName']);
      }

      /// حذف الخبر من قاعدة البيانات
      await supabase.from('news').delete().eq('id', article['id']);

      showMessage("delete".tr());
    } catch (e) {
      showMessage("Error: $e");
    }
    setState(() {});
  }

  /// ---------------- EDIT ----------------
  void editNews(Map<String, dynamic> item) {
    titleController.text = item['title'] ?? '';
    summaryController.text = item['summary'] ?? '';
    contentController.text = item['content'] ?? '';
    autherController.text = item['author'] ?? '';
    categoryController.text = item['category'] ?? '';
    editingId = item['id'].toString();
    setState(() {});
  }

  void clearFields() {
    titleController.clear();
    summaryController.clear();
    contentController.clear();
    autherController.clear();
    categoryController.clear();
    selectedImageBytes = null;
  }

  void showMessage(String message) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }

  String? selectedValue;
  List<String> items = ["شاشات", "اجهزة", "اكسسوار", "لاب توب"];

  /// ---------------- UI ----------------
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("admin_dashboard".tr()),
        centerTitle: true,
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
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: ListView(
          children: [
            Text(
              "add_edit_article".tr(),
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: titleController,
              decoration: InputDecoration(labelText: "title_admin".tr()),
            ),
            TextField(
              controller: summaryController,
              decoration: InputDecoration(labelText: "summary".tr()),
            ),
            TextField(
              controller: contentController,
              maxLines: 5,
              decoration: InputDecoration(labelText: "content".tr()),
            ),
            TextField(
              controller: autherController,
              decoration: InputDecoration(labelText: "author".tr()),
            ),
            DropdownButton<String>(
              hint: Text("category".tr()),
              value: selectedValue,
              items: items.map((item) {
                return DropdownMenuItem(value: item, child: Text(item));
              }).toList(),
              onChanged: (value) {
                setState(() {
                  selectedValue = value;
                  categoryController.text = value!;
                });
              },
            ),

            const SizedBox(height: 15),

            ElevatedButton(
              onPressed: pickImage,
              child: Text("choose_image".tr()),
            ),

            if (selectedImageBytes != null)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 10),
                child: Image.memory(selectedImageBytes!, height: 150),
              ),

            const SizedBox(height: 15),

            ElevatedButton(
              onPressed: saveNews,
              child: Text(editingId == null ? "publish".tr() : "update".tr()),
            ),

            const SizedBox(height: 40),

            Text(
              "all_articles".tr(),
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 20),

            StreamBuilder(
              stream: supabase
                  .from('news')
                  .stream(primaryKey: ['id'])
                  .order('created_at', ascending: false),
              builder: (context, snapshot) {
                if (!snapshot.hasData) {
                  return const CircularProgressIndicator();
                }

                final news = snapshot.data!;

                if (news.isEmpty) {
                  return const Text("No articles yet");
                }

                return ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: news.length,
                  itemBuilder: (context, index) {
                    final item = news[index];

                    return Card(
                      child: ListTile(
                        leading: item['image_url'] != null
                            ? Image.network(
                                item['image_url'],
                                width: 60,
                                fit: BoxFit.cover,
                              )
                            : null,
                        title: Text(item['title'] ?? ''),
                        subtitle: Text(item['summary'] ?? ''),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              icon: const Icon(Icons.edit, color: Colors.blue),
                              onPressed: () => editNews(item),
                            ),
                            IconButton(
                              icon: const Icon(Icons.delete, color: Colors.red),
                              onPressed: () => deleteNews(item),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
