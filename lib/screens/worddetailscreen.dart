import 'package:flutter/material.dart';

import '../models/word_model.dart';

class WordDetailScreen extends StatelessWidget {
  final WordModel word;

  const WordDetailScreen({super.key, required this.word});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(word.word),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    word.word,
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                ),
                if (word.pronunciation != null)
                  IconButton(
                    icon: const Icon(Icons.volume_up),
                    onPressed: () {
                      // TODO: Implement pronunciation playback
                    },
                  ),
              ],
            ),
            if (word.partOfSpeech != null) ...[
              const SizedBox(height: 8),
              Text(
                word.partOfSpeech!,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: Theme.of(context).colorScheme.primary,
                      fontStyle: FontStyle.italic,
                    ),
              ),
            ],
            const SizedBox(height: 16),
            const Text(
              'Definition',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(word.definition, style: Theme.of(context).textTheme.bodyLarge),
            if (word.etymology != null && word.etymology!.isNotEmpty) ...[
              const SizedBox(height: 24),
              const Text(
                'Etymology',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Text(
                word.etymology!,
                style: Theme.of(context).textTheme.bodyLarge,
              ),
            ],
            if (word.examples != null && word.examples!.isNotEmpty) ...[
              const SizedBox(height: 24),
              const Text(
                'Examples',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              ...word.examples!.map(
                (example) => Padding(
                  padding: const EdgeInsets.only(bottom: 8.0),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('- '),
                      Expanded(child: Text(example)),
                    ],
                  ),
                ),
              ),
            ],
            if (word.synonyms != null && word.synonyms!.isNotEmpty) ...[
              const SizedBox(height: 24),
              const Text(
                'Synonyms',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 4,
                children: word.synonyms!
                    .map((synonym) => Chip(label: Text(synonym)))
                    .toList(),
              ),
            ],
            if (word.antonyms != null && word.antonyms!.isNotEmpty) ...[
              const SizedBox(height: 24),
              const Text(
                'Antonyms',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 4,
                children: word.antonyms!
                    .map((antonym) => Chip(label: Text(antonym)))
                    .toList(),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
