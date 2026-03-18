import 'package:flutter/material.dart';

void main() {
  runApp(const EnglishVisualApp());
}

class EnglishVisualApp extends StatelessWidget {
  const EnglishVisualApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.indigo,
        scaffoldBackgroundColor: Colors.grey[100],
        useMaterial3: true,
      ),
      home: const DashboardScreen(),
    );
  }
}

// ==========================================
// 1. THE INDEX / DASHBOARD SCREEN
// ==========================================
class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Visual Grammar Learner", style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.indigoAccent,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("What do you want to learn today?", 
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.black87)),
            const SizedBox(height: 20),
            Expanded(
              child: Column(
                children: [
                  Expanded(
                    child: Row(
                      children: [
                        Expanded(child: _buildTopicCard(context, "Tenses", "Time Machine", Icons.hourglass_bottom, Colors.blue, "tenses")),
                        const SizedBox(width: 15),
                        Expanded(child: _buildTopicCard(context, "Prepositions", "Time, Place, Direction", Icons.widgets, Colors.orange, "prepositions")),
                      ],
                    ),
                  ),
                  const SizedBox(height: 15),
                  Expanded(
                    child: Row(
                      children: [
                        Expanded(child: _buildTopicCard(context, "Voice", "Active/Passive Swap", Icons.swap_horiz, Colors.green, "voice")),
                        const SizedBox(width: 15),
                        Expanded(child: _buildTopicCard(context, "Parts of Speech", "All 8 Building Blocks", Icons.extension, Colors.purple, "parts")),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTopicCard(BuildContext context, String title, String subtitle, IconData icon, MaterialColor color, String topicKey) {
    return GestureDetector(
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (context) => LessonScreen(topicKey: topicKey, color: color)));
      },
      child: Container(
        decoration: BoxDecoration(
          color: color.shade50,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: color.shade200, width: 2),
          boxShadow: [BoxShadow(color: color.withOpacity(0.2), blurRadius: 10, offset: const Offset(0, 5))],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(radius: 30, backgroundColor: color.shade100, child: Icon(icon, size: 35, color: color)),
            const SizedBox(height: 15),
            Text(title, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: color.shade700)),
            Text(subtitle, style: const TextStyle(fontSize: 12, color: Colors.grey)),
          ],
        ),
      ),
    );
  }
}

// ==========================================
// 2. THE LESSON SCREEN
// ==========================================
class LessonScreen extends StatelessWidget {
  final String topicKey;
  final MaterialColor color;

  LessonScreen({super.key, required this.topicKey, required this.color});

  final Map<String, dynamic> _database = {
    "tenses": {
      "title": "Mastering Tenses",
      "explanation": "A tense is the 'Time Machine' of grammar. It changes the verb to show exactly WHEN an action happens. Move the timeline below to explore the different types!",
      "visual_type": "animated_timeline", 
    },
    "prepositions": {
      "title": "Prepositions",
      "explanation": "Prepositions show relationship between words. Learn the types and watch the ball move below!",
      "visual_type": "prep_animator",
    },
    "voice": {
      "title": "Active vs Passive Voice",
      "explanation": "Watch how the Subject and Object switch places depending on who is in focus!",
      "visual_type": "voice_swap", 
    },
    "parts": {
      "title": "Parts of Speech",
      "explanation": "Every word in an English sentence has a specific job to do. Click through all 8 types below to learn them!",
      "visual_type": "parts_interactive",
    }
  };

  @override
  Widget build(BuildContext context) {
    final data = _database[topicKey]!;
    final String visualType = data['visual_type'];

    return Scaffold(
      appBar: AppBar(title: Text(data['title']), backgroundColor: color, foregroundColor: Colors.white),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            width: double.infinity,
            color: color.shade50,
            child: Text(data['explanation'], style: TextStyle(fontSize: 18, color: color.shade900, fontStyle: FontStyle.italic)),
          ),
          
          Expanded(
            child: visualType == "animated_timeline" ? const Padding(padding: EdgeInsets.symmetric(horizontal: 20), child: TenseAnimator())
              : visualType == "voice_swap" ? const Padding(padding: EdgeInsets.all(20), child: VoiceAnimator())
              : visualType == "prep_animator" ? const PrepositionAnimator()
              : visualType == "parts_interactive" ? PartsOfSpeechInteractive(color: color)
              : const Center(child: Text("Coming soon!", style: TextStyle(fontSize: 18))),
          ),

          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            child: ElevatedButton.icon(
              icon: const Icon(Icons.quiz, size: 28),
              label: const Text("Take the Quiz!", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
              style: ElevatedButton.styleFrom(
                backgroundColor: color,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 15),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                elevation: 5,
              ),
              onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) => QuizScreen(topicKey: topicKey, color: color)));
              },
            ),
          )
        ],
      ),
    );
  }
}

// ==========================================
// 3. PREPOSITION ANIMATOR & CONTENT
// ==========================================
class PrepositionAnimator extends StatefulWidget {
  const PrepositionAnimator({super.key});
  @override
  State<PrepositionAnimator> createState() => _PrepositionAnimatorState();
}

class _PrepositionAnimatorState extends State<PrepositionAnimator> {
  String selectedPrep = "ON";

  final Map<String, dynamic> prepContent = {
    "IN": {"ex": "The ball is IN the box."},
    "ON": {"ex": "The ball is ON the box."},
    "UNDER": {"ex": "The ball is UNDER the box."},
    "BESIDE": {"ex": "The ball is BESIDE the box."},
  };

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(color: Colors.orange.shade50, borderRadius: BorderRadius.circular(15), border: Border.all(color: Colors.orange.shade200)),
            child: const Column(
              children: [
                Text("What is a Preposition?", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.orange)),
                SizedBox(height: 8),
                Text("Prepositions are words that show where or when something is.", textAlign: TextAlign.center, style: TextStyle(fontSize: 16)),
              ],
            ),
          ),
          const SizedBox(height: 15),
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _PrepChip(label: "📍 Place", color: Colors.red),
              _PrepChip(label: "⏰ Time", color: Colors.blue),
              _PrepChip(label: "🚀 Direction", color: Colors.green),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: prepContent.keys.map((p) => _buildPrepButton(p)).toList(),
          ),
          const SizedBox(height: 20),
          Expanded(
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), border: Border.all(color: Colors.grey.shade300)),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Container(width: 80, height: 80, decoration: BoxDecoration(color: Colors.brown.shade400, borderRadius: BorderRadius.circular(5))),
                  AnimatedAlign(
                    duration: const Duration(milliseconds: 500),
                    curve: Curves.elasticOut,
                    alignment: _getAlignment(selectedPrep),
                    child: Container(
                      width: 30, height: 30,
                      margin: const EdgeInsets.all(10),
                      decoration: const BoxDecoration(color: Colors.redAccent, shape: BoxShape.circle, boxShadow: [BoxShadow(color: Colors.black26, blurRadius: 5)]),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 15),
          Text(prepContent[selectedPrep]["ex"], style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, fontStyle: FontStyle.italic, color: Colors.orange)),
        ],
      ),
    );
  }

  Widget _buildPrepButton(String prep) {
    bool isSelected = selectedPrep == prep;
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: isSelected ? Colors.orange : Colors.white,
        foregroundColor: isSelected ? Colors.white : Colors.orange,
        side: const BorderSide(color: Colors.orange, width: 2),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      ),
      onPressed: () => setState(() => selectedPrep = prep),
      child: Text(prep, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
    );
  }

  Alignment _getAlignment(String p) {
    if (p == "ON") return const Alignment(0, -0.6);
    if (p == "UNDER") return const Alignment(0, 0.6);
    if (p == "IN") return const Alignment(0, 0);
    if (p == "BESIDE") return const Alignment(0.6, 0.2);
    return Alignment.center;
  }
}

class _PrepChip extends StatelessWidget {
  final String label; final Color color;
  const _PrepChip({required this.label, required this.color});
  @override Widget build(BuildContext context) {
    return Container(padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6), decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(20), border: Border.all(color: color)), child: Text(label, style: TextStyle(color: color, fontWeight: FontWeight.bold)));
  }
}

// ==========================================
// 4. ANIMATORS (TENSES, VOICE, PARTS)
// ==========================================

class TenseAnimator extends StatefulWidget { const TenseAnimator({super.key}); @override State<TenseAnimator> createState() => _TenseAnimatorState(); }
class _TenseAnimatorState extends State<TenseAnimator> {
  int _currentIndex = 1;
  final List<Map<String, dynamic>> _tenseData = [
    {"title": "Past", "alignment": Alignment.centerLeft, "color": Colors.blue, "icon": Icons.history, "meaning": "Talks about actions that already finished.", "clues": "Yesterday, Last week.", "types": [{"name": "Simple Past", "ex": "I walked to the park."}, {"name": "Past Perfect", "ex": "I had walked before sunset."}, {"name": "Past Continuous", "ex": "I was walking when it rained."}]},
    {"title": "Present", "alignment": Alignment.center, "color": Colors.green, "icon": Icons.directions_run, "meaning": "Talks about things happening now, or habits.", "clues": "Today, Right now, Every day.", "types": [{"name": "Simple Present", "ex": "I walk to the park every Sunday."}, {"name": "Present Perfect", "ex": "I have walked there many times."}, {"name": "Present Continuous", "ex": "I am walking to the park right now."}]},
    {"title": "Future", "alignment": Alignment.centerRight, "color": Colors.orange, "icon": Icons.rocket_launch, "meaning": "Talks about things that have not happened yet.", "clues": "Tomorrow, Next week, Soon.", "types": [{"name": "Simple Future", "ex": "I will walk to the park tomorrow."}, {"name": "Future Perfect", "ex": "By 6 PM, I will have walked back."}, {"name": "Future Continuous", "ex": "At 5 PM tomorrow, I will be walking."}]}
  ];
  @override Widget build(BuildContext context) {
    var currentData = _tenseData[_currentIndex];
    return Column(children: [
      Container(height: 100, decoration: BoxDecoration(color: Colors.grey.shade200, borderRadius: BorderRadius.circular(50)), child: Stack(children: [Center(child: Container(height: 4, width: double.infinity, color: Colors.grey.shade400)), AnimatedAlign(alignment: currentData["alignment"], duration: const Duration(milliseconds: 600), curve: Curves.easeInOutBack, child: Container(width: 70, height: 70, decoration: BoxDecoration(color: currentData["color"], shape: BoxShape.circle, boxShadow: const [BoxShadow(color: Colors.black26, blurRadius: 10, offset: Offset(0, 5))]), child: Icon(currentData["icon"], color: Colors.white, size: 35)))] )),
      const SizedBox(height: 15),
      Expanded(child: AnimatedSwitcher(duration: const Duration(milliseconds: 400), child: Container(key: ValueKey<int>(_currentIndex), width: double.infinity, padding: const EdgeInsets.all(20), decoration: BoxDecoration(color: currentData["color"].withOpacity(0.05), borderRadius: BorderRadius.circular(20), border: Border.all(color: currentData["color"].withOpacity(0.5), width: 2)), child: SingleChildScrollView(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(currentData["meaning"], style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black87)), const SizedBox(height: 5), Text("Clues: ${currentData["clues"]}", style: const TextStyle(fontSize: 16, fontStyle: FontStyle.italic, color: Colors.black54)), const Padding(padding: EdgeInsets.symmetric(vertical: 10), child: Divider()), Text("Examples:", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: currentData["color"])), const SizedBox(height: 10), IntrinsicHeight(child: Row(crossAxisAlignment: CrossAxisAlignment.stretch, children: List.generate(currentData["types"].length, (index) { var typeData = currentData["types"][index]; return Expanded(child: Container(margin: EdgeInsets.only(right: index == currentData["types"].length - 1 ? 0 : 15), padding: const EdgeInsets.all(15), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: currentData["color"].withOpacity(0.3)), boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 3, offset: Offset(0, 2))]), child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [Text(typeData["name"], style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: currentData["color"])), const SizedBox(height: 8), Text(typeData["ex"], style: const TextStyle(fontSize: 15, fontStyle: FontStyle.italic, color: Colors.black87))]))); })), ), const SizedBox(height: 10)]))))),
      const SizedBox(height: 15),
      Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [_buildTimeButton("Past", 0, Colors.blue), _buildTimeButton("Present", 1, Colors.green), _buildTimeButton("Future", 2, Colors.orange)]),
      const SizedBox(height: 10),
    ]);
  }
  Widget _buildTimeButton(String label, int index, Color color) { bool isSelected = _currentIndex == index; return ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: isSelected ? color : Colors.white, foregroundColor: isSelected ? Colors.white : color, side: BorderSide(color: color, width: 2), padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15)), onPressed: () { setState(() { _currentIndex = index; }); }, child: Text(label, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold))); }
}

class VoiceAnimator extends StatefulWidget { const VoiceAnimator({super.key}); @override State<VoiceAnimator> createState() => _VoiceAnimatorState(); }
class _VoiceAnimatorState extends State<VoiceAnimator> {
  bool isPassive = false;
  @override Widget build(BuildContext context) {
    return ListView(children: [_buildDefinitionCard("🎯 Active Voice", "The subject of the sentence PERFORMS the action. It is direct, strong, and easy to read.", "The chef cooked the delicious meal.", Colors.green), const SizedBox(height: 15), _buildDefinitionCard("🔄 Passive Voice", "The subject RECEIVES the action. The focus is on what happened, rather than who did it.", "The delicious meal was cooked by the chef.", Colors.purple), const SizedBox(height: 30), const Center(child: Text("Interactive Swap Visualizer:", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold))), const SizedBox(height: 20), AnimatedSwitcher(duration: const Duration(milliseconds: 400), child: Container(key: ValueKey<bool>(isPassive), width: double.infinity, padding: const EdgeInsets.all(20), decoration: BoxDecoration(color: isPassive ? Colors.purple.shade50 : Colors.green.shade50, borderRadius: BorderRadius.circular(15), border: Border.all(color: isPassive ? Colors.purple.shade200 : Colors.green.shade200, width: 2)), child: Text(isPassive ? "Right now, the focus is on the Receiver." : "Right now, the focus is on the Doer.", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: isPassive ? Colors.purple.shade900 : Colors.green.shade900), textAlign: TextAlign.center))), const SizedBox(height: 40), SizedBox(height: 120, child: Stack(children: [AnimatedAlign(alignment: isPassive ? Alignment.centerRight : Alignment.centerLeft, duration: const Duration(milliseconds: 800), curve: Curves.easeInOutCubic, child: _buildGrammarBlock("The Dog", "(Doer)", Colors.blue)), Align(alignment: Alignment.center, child: AnimatedSwitcher(duration: const Duration(milliseconds: 400), child: _buildGrammarBlock(isPassive ? "was chased by" : "chased", "(Action)", Colors.green, key: ValueKey(isPassive)))), AnimatedAlign(alignment: isPassive ? Alignment.centerLeft : Alignment.centerRight, duration: const Duration(milliseconds: 800), curve: Curves.easeInOutCubic, child: _buildGrammarBlock("The Cat", "(Receiver)", Colors.orange))])), const SizedBox(height: 40), Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: !isPassive ? Colors.green : Colors.white, foregroundColor: !isPassive ? Colors.white : Colors.green, side: const BorderSide(color: Colors.green, width: 2), padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15)), onPressed: () => setState(() => isPassive = false), child: const Text("Active", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold))), ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: isPassive ? Colors.purple : Colors.white, foregroundColor: isPassive ? Colors.white : Colors.purple, side: const BorderSide(color: Colors.purple, width: 2), padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15)), onPressed: () => setState(() => isPassive = true), child: const Text("Passive", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold))),])]);
  }
  Widget _buildDefinitionCard(String title, String explanation, String example, MaterialColor color) { return Container(padding: const EdgeInsets.all(20), decoration: BoxDecoration(color: color.shade50, borderRadius: BorderRadius.circular(15), border: Border.all(color: color.shade200, width: 2)), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(title, style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: color.shade900)), const SizedBox(height: 10), Text(explanation, style: const TextStyle(fontSize: 16, height: 1.5, color: Colors.black87)), const SizedBox(height: 15), RichText(textAlign: TextAlign.center, text: TextSpan(style: const TextStyle(fontSize: 20, color: Colors.black87), children: [TextSpan(text: "Example: ", style: TextStyle(fontWeight: FontWeight.bold, color: color)), TextSpan(text: example, style: const TextStyle(fontStyle: FontStyle.italic)),],),)])); }
  Widget _buildGrammarBlock(String mainText, String subText, MaterialColor color, {Key? key}) { return Container(key: key, width: 110, padding: const EdgeInsets.all(10), decoration: BoxDecoration(color: color.shade100, borderRadius: BorderRadius.circular(10), border: Border.all(color: color, width: 2)), child: Column(mainAxisSize: MainAxisSize.min, children: [Text(mainText, style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: color.shade900), textAlign: TextAlign.center), const SizedBox(height: 5), Text(subText, style: TextStyle(fontSize: 11, color: color.shade700), textAlign: TextAlign.center)])); }
}

class PartsOfSpeechInteractive extends StatefulWidget {
  final MaterialColor color;
  const PartsOfSpeechInteractive({super.key, required this.color});
  @override State<PartsOfSpeechInteractive> createState() => _PartsOfSpeechInteractiveState();
}
class _PartsOfSpeechInteractiveState extends State<PartsOfSpeechInteractive> {
  int _selectedIndex = 0;
  final List<Map<String, String>> partsData = [{"name": "Noun", "icon": "👤", "desc": "A person, place, thing, or idea.", "example": "The [DOG] chased the [BALL] in the [PARK]."}, {"name": "Pronoun", "icon": "👉", "desc": "Takes the place of a noun so we don't repeat it.", "example": "[HE] gave [IT] to [HER]."}, {"name": "Verb", "icon": "🏃", "desc": "An action or a state of being.", "example": "The kids [JUMPED] and [LAUGHED]."}, {"name": "Adjective", "icon": "🎨", "desc": "Describes or paints a picture of a noun.", "example": "The [FLUFFY] cat slept on the [SOFT] bed."}, {"name": "Adverb", "icon": "⚡", "desc": "Describes how, when, or where an action happens.", "example": "She ran [QUICKLY] and spoke [SOFTLY]."}, {"name": "Preposition", "icon": "📦", "desc": "Shows position, direction, or time.", "example": "The keys are [ON] the table [BY] the door."}, {"name": "Conjunction", "icon": "🔗", "desc": "Connects words, phrases, or clauses together.", "example": "I want pizza [AND] ice cream, [BUT] I am full."}, {"name": "Interjection", "icon": "😲", "desc": "Expresses strong emotion or surprise.", "example": "[WOW]! That was an amazing shot!"}];
  @override Widget build(BuildContext context) { return Column(children: [Container(height: 80, padding: const EdgeInsets.symmetric(vertical: 15), child: ListView.builder(scrollDirection: Axis.horizontal, padding: const EdgeInsets.symmetric(horizontal: 15), itemCount: partsData.length, itemBuilder: (context, index) { bool isSelected = _selectedIndex == index; return Padding(padding: const EdgeInsets.only(right: 10), child: ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: isSelected ? widget.color : Colors.white, foregroundColor: isSelected ? Colors.white : widget.color.shade700, side: BorderSide(color: widget.color, width: 2), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20))), onPressed: () => setState(() => _selectedIndex = index), child: Text("${partsData[index]["icon"]} ${partsData[index]["name"]}", style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)))); }), ), Expanded(child: Padding(padding: const EdgeInsets.all(20), child: AnimatedSwitcher(duration: const Duration(milliseconds: 300), child: SingleChildScrollView(key: ValueKey<int>(_selectedIndex), child: Container(width: double.infinity, padding: const EdgeInsets.all(20), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), border: Border.all(color: widget.color.shade200, width: 3), boxShadow: [BoxShadow(color: widget.color.withOpacity(0.1), blurRadius: 15, offset: const Offset(0, 5))]), child: Column(mainAxisAlignment: MainAxisAlignment.center, crossAxisAlignment: CrossAxisAlignment.center, children: [Text(partsData[_selectedIndex]["icon"]!, style: const TextStyle(fontSize: 60)), const SizedBox(height: 10), Text(partsData[_selectedIndex]["name"]!, style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: widget.color.shade800)), const Divider(height: 30, thickness: 2), Text(partsData[_selectedIndex]["desc"]!, textAlign: TextAlign.center, style: const TextStyle(fontSize: 20, color: Colors.black87)), const SizedBox(height: 20), Container(width: double.infinity, padding: const EdgeInsets.all(15), decoration: BoxDecoration(color: widget.color.shade50, borderRadius: BorderRadius.circular(10)), child: RichText(textAlign: TextAlign.center, text: TextSpan(style: const TextStyle(fontSize: 20, color: Colors.black87), children: [TextSpan(text: "Example: ", style: TextStyle(fontWeight: FontWeight.bold, color: widget.color)), TextSpan(text: partsData[_selectedIndex]["example"]!, style: const TextStyle(fontStyle: FontStyle.italic))],),),)],),),),),),), ],); }
}

// ==========================================
// 5. THE QUIZ SYSTEM
// ==========================================
class QuizScreen extends StatefulWidget {
  final String topicKey;
  final MaterialColor color;
  const QuizScreen({super.key, required this.topicKey, required this.color});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int _currentQuestionIndex = 0;
  int _score = 0;
  bool _hasAnswered = false;
  int _selectedOptionIndex = -1;
  bool _showResults = false;

  final Map<String, List<Map<String, dynamic>>> _quizData = {
    "tenses": [
      {"q": "Which sentence is in the Past Tense?", "options": ["I eat pizza.", "I ate pizza.", "I will eat pizza."], "answer": 1},
      {"q": "If something is happening right now, it is...", "options": ["Past", "Present", "Future"], "answer": 1},
      {"q": "What is the clue word for Future tense?", "options": ["Yesterday", "Every day", "Tomorrow"], "answer": 2},
    ],
    "prepositions": [
      {"q": "The cat is hiding ___ the bed.", "options": ["UNDER", "INTO", "TOWARDS"], "answer": 0},
      {"q": "Which preposition shows TIME?", "options": ["Inside", "On", "Between"], "answer": 1},
      {"q": "He walked ___ the door.", "options": ["Under", "Towards", "On"], "answer": 1},
      {"q": "The book is ___ the table.", "options": ["Between", "On", "Into"], "answer": 1},
    ],
    "parts": [
      {"q": "Which of these words is a Person, Place, Thing, or Idea?", "options": ["Run", "Quickly", "Apple"], "answer": 2},
      {"q": "Which word is used to replace a noun? (Like using 'He' instead of a name)", "options": ["He", "And", "Happy"], "answer": 0},
      {"q": "Which word represents an ACTION?", "options": ["Blue", "Jump", "Slowly"], "answer": 1},
      {"q": "Which word describes a noun? (For example, a '___ dog')", "options": ["Bark", "Big", "Dog"], "answer": 1},
      {"q": "Which word describes HOW an action is done?", "options": ["Quickly", "Cat", "Is"], "answer": 0},
      {"q": "Which word shows position, direction, or time?", "options": ["But", "Under", "Wow"], "answer": 1},
      {"q": "Which word connects two sentences or ideas together?", "options": ["And", "House", "Very"], "answer": 0},
      {"q": "Wow! Ouch! Oh! What kind of words express strong emotion?", "options": ["Interjections", "Conjunctions", "Prepositions"], "answer": 0}, 
    ],
    "voice": [
      {"q": "Which sentence is Active Voice?", "options": ["The chef cooked the meal.", "The meal was cooked by the chef."], "answer": 0},
      {"q": "In Passive Voice, the focus is on...", "options": ["The Doer", "The Receiver"], "answer": 1},
      {"q": "Identify the Voice: 'The ball was chased by the dog.'", "options": ["Active", "Passive"], "answer": 1},
    ]
  };

  void _checkAnswer(int selectedIndex, int correctIndex) {
    if (_hasAnswered) return; 
    setState(() {
      _hasAnswered = true;
      _selectedOptionIndex = selectedIndex;
      if (selectedIndex == correctIndex) _score++;
    });
  }

  void _nextQuestion() {
    final questions = _quizData[widget.topicKey]!;
    if (_currentQuestionIndex < questions.length - 1) {
      setState(() {
        _currentQuestionIndex++;
        _hasAnswered = false;
        _selectedOptionIndex = -1;
      });
    } else {
      setState(() => _showResults = true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final questions = _quizData[widget.topicKey]!;

    return Scaffold(
      appBar: AppBar(title: const Text("Quiz Time!"), backgroundColor: widget.color, foregroundColor: Colors.white),
      body: _showResults 
        ? _buildResultsScreen(questions.length)
        : _buildQuestionScreen(questions[_currentQuestionIndex], questions.length),
    );
  }

  Widget _buildQuestionScreen(Map<String, dynamic> questionData, int totalQuestions) {
    int correctIndex = questionData["answer"];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text("Question ${_currentQuestionIndex + 1} of $totalQuestions", style: TextStyle(fontSize: 18, color: widget.color, fontWeight: FontWeight.bold)),
                const SizedBox(height: 20),
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(15), boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 10)]),
                  child: Text(questionData["q"], style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold), textAlign: TextAlign.center),
                ),
                const SizedBox(height: 30),

                ...List.generate(questionData["options"].length, (index) {
                  bool isSelected = _selectedOptionIndex == index;
                  bool isCorrect = index == correctIndex;
                  Color btnColor = Colors.white; Color borderColor = widget.color.shade200;
                  
                  if (_hasAnswered) {
                    if (isCorrect) { btnColor = Colors.green.shade100; borderColor = Colors.green; } 
                    else if (isSelected && !isCorrect) { btnColor = Colors.red.shade100; borderColor = Colors.red; }
                  }

                  return Padding(
                    padding: const EdgeInsets.only(bottom: 15),
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(backgroundColor: btnColor, foregroundColor: Colors.black87, padding: const EdgeInsets.all(20), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)), side: BorderSide(color: borderColor, width: 2), elevation: 0),
                      onPressed: () => _checkAnswer(index, correctIndex),
                      child: Text(questionData["options"][index], style: const TextStyle(fontSize: 18)),
                    ),
                  );
                }),

                if (_hasAnswered)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 20),
                    child: Text(
                      _selectedOptionIndex == correctIndex 
                          ? "✅ Correct! Great job." 
                          : "❌ Incorrect. The right answer is:\n${questionData["options"][correctIndex]}",
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: _selectedOptionIndex == correctIndex ? Colors.green : Colors.red),
                      textAlign: TextAlign.center,
                    ),
                  ),
              ],
            ),
          ),
        ),

        if (_hasAnswered)
          Padding(
            padding: const EdgeInsets.all(20),
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: widget.color, foregroundColor: Colors.white, padding: const EdgeInsets.all(20)),
              onPressed: _nextQuestion,
              child: Text(_currentQuestionIndex == totalQuestions - 1 ? "Finish Quiz" : "Next Question", style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            ),
          )
      ],
    );
  }

  Widget _buildResultsScreen(int totalQuestions) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.emoji_events, size: 100, color: Colors.amber.shade400),
          const SizedBox(height: 20),
          const Text("Quiz Complete!", style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          Text("You scored $_score out of $totalQuestions", style: TextStyle(fontSize: 24, color: widget.color)),
          const SizedBox(height: 40),
          ElevatedButton.icon(
            icon: const Icon(Icons.arrow_back), label: const Text("Back to Lesson"),
            style: ElevatedButton.styleFrom(backgroundColor: widget.color, foregroundColor: Colors.white, padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15)),
            onPressed: () => Navigator.pop(context),
          )
        ],
      ),
    );
  }
}