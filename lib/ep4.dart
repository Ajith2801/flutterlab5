import 'package:flutter/material.dart';

void main() {
  runApp(DictionaryApp());
}

class DictionaryApp extends StatefulWidget {
  const DictionaryApp({super.key});

  @override
  State<DictionaryApp> createState() => _DictionaryAppState();
}

class _DictionaryAppState extends State<DictionaryApp> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _wordController = TextEditingController();
  String _result = "";

  // A small built-in dictionary
  final Map<String, String> _dictionary = {
    'flutter': 'An open-source UI toolkit by Google for building natively compiled apps.',
    'dart': 'A programming language optimized for building user interfaces.',
    'widget': 'A basic building block of Flutter UI.',
    'stateful': 'A widget that has mutable state which can change over time.',
    'stateless': 'A widget that does not require mutable state.',
  };

  void _searchWord() {
    if (_formKey.currentState!.validate()) {
      String word = _wordController.text.trim().toLowerCase();
      setState(() {
        if (_dictionary.containsKey(word)) {
          _result = "Meaning: ${_dictionary[word]}";
        } else {
          _result = "Sorry, the word '$word' was not found in the dictionary.";
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Dictionary App',
      home: Scaffold(
        appBar: AppBar(
          title: const Text("📘 Dictionary App"),
          backgroundColor: Colors.blueAccent,
        ),
        body: Padding(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                TextFormField(
                  controller: _wordController,
                  decoration: InputDecoration(
                    labelText: "Enter a word",
                    hintText: "e.g., Flutter",
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12)),
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return "Please enter a word.";
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: _searchWord,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blueAccent,
                    padding:
                        const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                  ),
                  child: const Text("Search Meaning",
                      style: TextStyle(fontSize: 16, color: Colors.white)),
                ),
                const SizedBox(height: 20),
                Text(
                  _result,
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}