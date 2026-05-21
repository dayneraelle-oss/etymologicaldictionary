import 'package:flutter/material.dart';
import '../models/word_model.dart';
import '../services/library_repository.dart';

class AddWordScreen extends StatefulWidget {
  const AddWordScreen({super.key});

  @override
  State<AddWordScreen> createState() => _AddWordScreenState();
}

class _AddWordScreenState extends State<AddWordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _wordController = TextEditingController();
  final _definitionController = TextEditingController();
  final _etymologyController = TextEditingController();
  final _examplesController = TextEditingController();
  final _synonymsController = TextEditingController();
  final _antonymsController = TextEditingController();
  final _pronunciationController = TextEditingController();
  final _partOfSpeechController = TextEditingController();
  final LibraryRepository _libraryRepository = LibraryRepository.instance;
  bool _isLoading = false;

  @override
  void dispose() {
    _wordController.dispose();
    _definitionController.dispose();
    _etymologyController.dispose();
    _examplesController.dispose();
    _synonymsController.dispose();
    _antonymsController.dispose();
    _pronunciationController.dispose();
    _partOfSpeechController.dispose();
    super.dispose();
  }

  Future<void> _saveWord() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);
    try {
      final word = WordModel(
        id: '',
        word: _wordController.text.trim(),
        definition: _definitionController.text.trim(),
        etymology: _etymologyController.text.trim().isEmpty
            ? null
            : _etymologyController.text.trim(),
        examples: _examplesController.text.trim().isEmpty
            ? null
            : _examplesController.text
                .trim()
                .split('\n')
                .map((e) => e.trim())
                .where((e) => e.isNotEmpty)
                .toList(),
        synonyms: _synonymsController.text.trim().isEmpty
            ? null
            : _synonymsController.text
                .trim()
                .split(',')
                .map((e) => e.trim())
                .where((e) => e.isNotEmpty)
                .toList(),
        antonyms: _antonymsController.text.trim().isEmpty
            ? null
            : _antonymsController.text
                .trim()
                .split(',')
                .map((e) => e.trim())
                .where((e) => e.isNotEmpty)
                .toList(),
        pronunciation: _pronunciationController.text.trim().isEmpty
            ? null
            : _pronunciationController.text.trim(),
        partOfSpeech: _partOfSpeechController.text.trim().isEmpty
            ? null
            : _partOfSpeechController.text.trim(),
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );

      await _libraryRepository.addWord(word);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Word added successfully!')),
        );
        Navigator.pop(context, true);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error adding word: $e')),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add New Word'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              TextFormField(
                controller: _wordController,
                decoration: const InputDecoration(
                  labelText: 'Word',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter a word';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _definitionController,
                decoration: const InputDecoration(
                  labelText: 'Definition',
                  border: OutlineInputBorder(),
                ),
                maxLines: 3,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter a definition';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _partOfSpeechController,
                decoration: const InputDecoration(
                  labelText: 'Part of Speech (optional)',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _pronunciationController,
                decoration: const InputDecoration(
                  labelText: 'Pronunciation (optional)',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _etymologyController,
                decoration: const InputDecoration(
                  labelText: 'Etymology (optional)',
                  border: OutlineInputBorder(),
                ),
                maxLines: 2,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _examplesController,
                decoration: const InputDecoration(
                  labelText: 'Examples (optional, one per line)',
                  border: OutlineInputBorder(),
                ),
                maxLines: 3,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _synonymsController,
                decoration: const InputDecoration(
                  labelText: 'Synonyms (optional, comma separated)',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _antonymsController,
                decoration: const InputDecoration(
                  labelText: 'Antonyms (optional, comma separated)',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _isLoading ? null : _saveWord,
                  child: _isLoading
                      ? const CircularProgressIndicator()
                      : const Text('Save Word'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
