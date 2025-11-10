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
  final TextEditingController _wordController = TextEditingController();
  String? _searchedWord;
  String? _meaning;

  /// Mini dictionary (works offline in online compiler)
  final Map<String, String> _dictionary = {
    "flutter": "An open-source UI toolkit by Google for building apps.",
    "dart": "A programming language optimized for building UIs.",
    "widget": "A building block of a Flutter app’s user interface.",
    "state": "Information that can change during the lifetime of a widget.",
    "context": "Provides location of a widget in the widget tree.",
    "book": "A set of written or printed pages bound together.",
    "happy": "Feeling or showing pleasure or contentment."
  };

  void _searchWord() {
    String query = _wordController.text.trim().toLowerCase();
    setState(() {
      _searchedWord = query;
      _meaning = _dictionary[query] ?? "Sorry, meaning not found.";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Dictionary App"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              "📖 Welcome to Dictionary App",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            TextField(
              controller: _wordController,
              decoration: InputDecoration(
                hintText: "Type a word...",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 10),
            ElevatedButton.icon(
              onPressed: _searchWord,
              icon: const Icon(Icons.search),
              label: const Text("Search"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
              ),
            ),
            const SizedBox(height: 20),
            if (_searchedWord != null && _meaning != null)
              Card(
                color: Colors.blue.shade50,
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Image.network(
                        "https://cdn-icons-png.flaticon.com/512/2232/2232688.png",
                        height: 80,
                        width: 80,
                      ),
                      const SizedBox(height: 15),
                      Text(
                        "Word: ${_searchedWord!}",
                        style: const TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        "Meaning: $_meaning",
                        style: const TextStyle(fontSize: 16),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}