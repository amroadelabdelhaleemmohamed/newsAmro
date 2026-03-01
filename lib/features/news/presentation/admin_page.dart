import 'dart:typed_data';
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
      await supabase.from('news').insert({
        'title': titleController.text,
        'summary': summaryController.text,
        'content': contentController.text,
        'image_url': imageUrl,
      });

      showMessage("Article Published ✅");
    } else {
      await supabase
          .from('news')
          .update({
            'title': titleController.text,
            'summary': summaryController.text,
            'content': contentController.text,
            if (imageUrl != null) 'image_url': imageUrl,
          })
          .eq('id', editingId!);

      showMessage("Article Updated ✏️");
      editingId = null;
    }

    clearFields();
    setState(() {});
  }

  /// ---------------- DELETE ----------------
  Future<void> deleteNews(String id) async {
    await supabase.from('news').delete().eq('id', id);
    showMessage("Deleted 🗑️");
  }

  /// ---------------- EDIT ----------------
  void editNews(Map<String, dynamic> item) {
    titleController.text = item['title'] ?? '';
    summaryController.text = item['summary'] ?? '';
    contentController.text = item['content'] ?? '';
    editingId = item['id'].toString();
    setState(() {});
  }

  void clearFields() {
    titleController.clear();
    summaryController.clear();
    contentController.clear();
    selectedImageBytes = null;
  }

  void showMessage(String message) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }

  /// ---------------- UI ----------------
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Admin Dashboard"), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: ListView(
          children: [
            const Text(
              "Add / Edit Article",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: titleController,
              decoration: const InputDecoration(labelText: "Title"),
            ),
            TextField(
              controller: summaryController,
              decoration: const InputDecoration(labelText: "Summary"),
            ),
            TextField(
              controller: contentController,
              maxLines: 5,
              decoration: const InputDecoration(labelText: "Content"),
            ),

            const SizedBox(height: 15),

            ElevatedButton(
              onPressed: pickImage,
              child: const Text("Choose Image"),
            ),

            if (selectedImageBytes != null)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 10),
                child: Image.memory(selectedImageBytes!, height: 150),
              ),

            const SizedBox(height: 15),

            ElevatedButton(
              onPressed: saveNews,
              child: Text(editingId == null ? "Publish" : "Update"),
            ),

            const SizedBox(height: 40),

            const Text(
              "All Articles",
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
                              onPressed: () =>
                                  deleteNews(item['id'].toString()),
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
