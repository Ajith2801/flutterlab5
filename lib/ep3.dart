import 'package:flutter/material.dart';

void main() {
  runApp(DictionaryApp());
}

class DictionaryApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Dictionary App',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: DictionaryHome(),
    );
  }
}

class DictionaryHome extends StatelessWidget {
  final List<Map<String, String>> words = [
    {"word": "Abandon", "meaning": "To leave completely and finally."},
    {"word": "Benevolent", "meaning": "Well meaning and kindly."},
    {"word": "Candid", "meaning": "Truthful and straightforward."},
    {"word": "Diligent", "meaning": "Showing care in one's work or duties."},
    {"word": "Eloquent", "meaning": "Fluent or persuasive in speaking or writing."},
    {"word": "Frugal", "meaning": "Economical in use or expenditure."},
    {"word": "Gratitude", "meaning": "The quality of being thankful."},
    {"word": "Harmony", "meaning": "Agreement or concord."},
    {"word": "Illuminate", "meaning": "To light up or make clear."},
    {"word": "Jovial", "meaning": "Cheerful and friendly."},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('📚 My Dictionary'),
        centerTitle: true,
      ),
      body: ListView.builder(
        itemCount: words.length,
        itemBuilder: (context, index) {
          final wordItem = words[index];
          return Column(
            children: [
              ListTile(
                leading: CircleAvatar(
                  backgroundColor: Colors.blueAccent,
                  child: Text(
                    wordItem["word"]![0],
                    style: TextStyle(color: Colors.white),
                  ),
                ),
                title: Text(
                  wordItem["word"]!,
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                ),
                subtitle: Text('Tap to see meaning'),
                onTap: () {
                  showDialog(
                    context: context,
                    builder: (context) => AlertDialog(
                      title: Text(wordItem["word"]!),
                      content: Text(wordItem["meaning"]!),
                      actions: [
                        TextButton(
                          child: Text("OK"),
                          onPressed: () => Navigator.pop(context),
                        )
                      ],
                    ),
                  );
                },
              ),
              Divider()
            ],
          );
        },
      ),
    );
  }
}