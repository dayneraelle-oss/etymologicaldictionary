import 'package:flutter/material.dart';
import '../models/word_model.dart';

class WordCard extends StatelessWidget {
  final WordModel word;
  final VoidCallback? onTap;

  const WordCard({super.key, required this.word, this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: ListTile(
        onTap: onTap,
        title: Text(
          word.word,
          style: Theme.of(
            context,
          ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (word.partOfSpeech != null)
              Text(
                word.partOfSpeech!,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),
            const SizedBox(height: 4),
            Text(word.definition, maxLines: 2, overflow: TextOverflow.ellipsis),
          ],
        ),
        trailing: word.pronunciation != null
            ? IconButton(
                icon: const Icon(Icons.volume_up),
                onPressed: () {
                  // TODO: Implement pronunciation playback
                },
              )
            : null,
      ),
    );
  }
}
