import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Dictionary App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const DictionaryPage(),
    );
  }
}

class DictionaryPage extends StatefulWidget {
  const DictionaryPage({super.key});

  @override
  State<DictionaryPage> createState() => _DictionaryPageState();
}

class _DictionaryPageState extends State<DictionaryPage> {
  final Map<String, String> _dictionary = {
    "flutter": "An open-source UI toolkit by Google for building apps.",
    "dart": "A programming language optimized for building UIs.",
    "widget": "A building block of a Flutter app’s user interface.",
    "state": "Information that can change during the lifetime of a widget.",
    "context": "Provides location of a widget in the widget tree.",
    "book": "A set of written or printed pages bound together.",
    "happy": "Feeling or showing pleasure or contentment."
  };

  String? _selectedWord;
  String? _selectedMeaning;

  void _showMeaning(String word) {
    setState(() {
      _selectedWord = word;
      _selectedMeaning = _dictionary[word];
    });
  }

  @override
  Widget build(BuildContext context) {
    final words = _dictionary.keys.toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Dictionary App"),
        centerTitle: true,
      ),
      body: Column(
        children: [
          const SizedBox(height: 10),
          const Text(
            "📖 Welcome to Dictionary App",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          Expanded(
            child: ListView.builder(
              itemCount: words.length,
              itemBuilder: (context, index) {
                final word = words[index];
                return Card(
                  color: Colors.blue.shade50,
                  margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  child: ListTile(
                    leading: const Icon(Icons.book, color: Colors.blue),
                    title: Text(
                      word,
                      style: const TextStyle(
                          fontSize: 18, fontWeight: FontWeight.w600),
                    ),
                    subtitle: Text(
                      _dictionary[word]!,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(color: Colors.black54),
                    ),
                    trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                    onTap: () => _showMeaning(word),
                  ),
                );
              },
            ),
          ),
          if (_selectedWord != null && _selectedMeaning != null)
            Card(
              color: Colors.blue.shade100,
              margin: const EdgeInsets.all(12),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    Image.network(
                      "https://cdn-icons-png.flaticon.com/512/2232/2232688.png",
                      height: 80,
                      width: 80,
                    ),
                    const SizedBox(height: 10),
                    Text(
                      "Word: $_selectedWord",
                      style: const TextStyle(
                          fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      "Meaning: $_selectedMeaning",
                      style: const TextStyle(fontSize: 16),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}