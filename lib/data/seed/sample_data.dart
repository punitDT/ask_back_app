import 'package:ask_back_app/domain/models/topic_idea.dart';

class SampleIdea {
  final String id;
  final String name;
  final String category;
  final int askCount;
  final String sourcePost;
  final List<String> sampleComments;
  final List<String> hooks;
  final String script;
  final Map<String, String> captions;
  final Language language;

  const SampleIdea({
    required this.id,
    required this.name,
    required this.category,
    required this.askCount,
    required this.sourcePost,
    required this.sampleComments,
    required this.hooks,
    required this.script,
    required this.captions,
    required this.language,
  });
}

const sampleIdeas = <SampleIdea>[
  SampleIdea(
    id: 'dinner',
    name: '15-min weeknight dinner',
    category: 'Food',
    askCount: 12,
    sourcePost: 'Paneer bhurji reel',
    sampleComments: [
      'recipe please 🙏',
      'plzz full recipe with measurements',
      'which oil did you use?',
    ],
    hooks: [
      'You keep asking for the recipe. Here it is in under 15 minutes.',
      'Busy weeknight? This paneer bhurji is done before the rice.',
    ],
    script:
        "0-3s: Say the hook — “You asked for the recipe.”\n3-8s: Show ingredients on the counter.\n8-20s: Cook steps: onions → spices → paneer → finish.\n20-28s: Plate and taste.\n28-30s: “Save this for busy weeknights.”",
    captions: {
      'en': '15-min paneer bhurji you kept asking for 🍳 Full steps in the reel #weeknightdinner #indianfood',
      'hi': '15 मिनट में पनीर भुर्जी — जो आप सब पूछ रहे थे! 🍳 पूरी रेसिपी रील में #weeknightdinner',
      'hinglish': '15-min paneer bhurji jo aap sab pooch rahe the 🍳 Full steps reel mein #weeknightdinner',
    },
    language: Language.en,
  ),
  SampleIdea(
    id: 'adventure',
    name: 'Himalayan trek adventure',
    category: 'Travel',
    askCount: 10,
    sourcePost: 'Patagonia trek reel',
    sampleComments: [
      'how did you handle the altitude?',
      'what gear did you pack?',
      'when is the best month to go?',
    ],
    hooks: [
      'The mountains call — answer with your backpack.',
      'From base camp to summit: our 10-day Patagonia trek.',
    ],
    script:
        "0-3s: Hook — “The mountains call.”\n3-12s: Day 1 — Fly to El Calafate, transfer to trailhead.\n12-24s: Day 2-5: Glacier crossing, mountain refuge stays, weather window waits.\n24-28s: Day 6-8: Summit push, panoramic views, descent begins.\n28-30s: “Save for your next adventure.”",
    captions: {
      'en': 'Patagonia trek: 10 days of glaciers, peaks, and pure adventure. Save for your next trip! #patagonia #trekking #adventure',
      'hi': 'पातागोनिया ट्रेक: 10 दिन की हिमालय यात्रा। अगली यात्रा के लिए सेव करें!',
      'hinglish': 'Patagonia trek: 10 days of glaciers, peaks, and pure adventure. Save for your next adventure! #patagonia',
    },
    language: Language.en,
  ),
  SampleIdea(
    id: 'workout',
    name: 'Beginner home workout',
    category: 'Fitness',
    askCount: 6,
    sourcePost: 'No equipment routine',
    sampleComments: [
      'is this beginner friendly?',
      'how many days a week?',
      'gym routine share karo',
    ],
    hooks: [
      'Beginner? Do this at home — no equipment.',
      'Shuru kahaan se karein? Ye simple routine follow karo.',
    ],
    script:
        "0-3s: Hook — “Beginner? Start here.”\n3-10s: Warm up 5 minutes.\n10-22s: Squats, wall pushups, plank — 3 rounds.\n22-28s: Cool down + stretch.\n28-30s: “Save and try tomorrow.”",
    captions: {
      'en': 'Beginner home workout 💪 No equipment. Save & try tomorrow. #homeworkout #fitness',
      'hi': 'शुरुआती होम वर्कआउट 💪 बिना इक्विपमेंट। सेव करो और कल ट्राय करो।',
      'hinglish': 'Beginner home workout 💪 no equipment. Save karo, kal try karo. #fitness',
    },
    language: Language.hinglish,
  ),
];

SampleIdea ideaById(String id) => sampleIdeas.firstWhere((e) => e.id == id, orElse: () => sampleIdeas.first);
