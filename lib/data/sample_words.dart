import '../models/word_model.dart';

final List<WordModel> sampleWords = [
  WordModel(
    id: 'preview-1',
    word: 'Dictionary',
    definition: 'A reference work containing words and their meanings.',
    etymology:
        'From Medieval Latin dictionarium, from Latin dictio meaning "a saying or expression".',
    partOfSpeech: 'noun',
    pronunciation: 'dik-shuh-ner-ee',
    examples: const [
      'She opened the dictionary to trace the history of the word.',
    ],
    synonyms: const ['lexicon', 'wordbook'],
  ),
  WordModel(
    id: 'preview-2',
    word: 'Etymology',
    definition: 'The study of the origin and historical development of words.',
    etymology:
        'From Greek etymologia, from etymon meaning "true sense" and logia meaning "study".',
    partOfSpeech: 'noun',
    pronunciation: 'et-uh-mol-uh-jee',
    examples: const [
      'The app highlights etymology to show how meanings changed over time.',
    ],
  ),
  WordModel(
    id: 'preview-3',
    word: 'Lexicon',
    definition: 'The vocabulary of a language, field, or speaker.',
    etymology:
        'From Greek lexikon, meaning "of words", from lexis meaning "speech".',
    partOfSpeech: 'noun',
    examples: const [
      'Its growing lexicon made the interface feel alive and useful.',
    ],
  ),
  WordModel(
    id: 'preview-4',
    word: 'Root',
    definition: 'The fundamental source or origin of a word.',
    etymology:
        'From Old Norse rot and Old English rot, referring to an underground base or source.',
    partOfSpeech: 'noun',
    examples: const [
      'Tracing a root can reveal how a family of words evolved.',
    ],
    synonyms: const ['origin', 'source'],
  ),
  WordModel(
    id: 'preview-5',
    word: 'Borrowing',
    definition:
        'A word adopted from one language into another without full translation.',
    etymology:
        'From Old English borgian, later used in linguistics for lexical adoption.',
    partOfSpeech: 'noun',
    examples: const [
      'Many English terms are borrowings from French and Latin.',
    ],
  ),
];
