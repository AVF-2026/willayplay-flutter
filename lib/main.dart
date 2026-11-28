import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';

void main() => runApp(const WillayPlayApp());

const purple = Color(0xFF7836B5);
const yellow = Color(0xFFFFD95A);
const ink = Color(0xFF34224A);
const cream = Color(0xFFFFF9EC);

class WillayPlayApp extends StatefulWidget {
  const WillayPlayApp({super.key});
  @override
  State<WillayPlayApp> createState() => _WillayPlayAppState();
}

class _WillayPlayAppState extends State<WillayPlayApp> {
  String language = 'es';
  int tab = 0;
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    title: 'WillayPlay',
    theme: ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: cream,
      colorScheme: ColorScheme.fromSeed(seedColor: purple),
      fontFamily: 'Roboto',
    ),
    home: HomeShell(
      language: language,
      onLanguageChanged: (v) => setState(() => language = v),
      tab: tab,
      onTabChanged: (v) => setState(() => tab = v),
    ),
  );
}

class Copy {
  static const data = {
    'es': {
      'tagline': 'Donde los cuentos cobran vida juntos',
      'hello': '¡Hola, explorador de historias!',
      'choose': 'Elige tu idioma',
      'library': 'Biblioteca de cuentos',
      'comprehension': 'Actividades de comprensión',
      'sequence': 'Juegos de secuencia',
      'families': 'Guía para familias',
      'teachers': 'Guía para docentes',
      'favorites': 'Favoritos',
      'downloads': 'Descargas',
      'settings': 'Ajustes',
      'home': 'Inicio',
      'story1': 'Josefa, la llamita aventurera',
      'story2': 'El cóndor y el río',
      'story3': 'La semilla mágica',
      'listen': 'Escuchar narración',
      'audioMissing': 'Esta narración todavía está en preparación. Pronto podrás escuchar las voces grabadas.',
      'audioReady': 'Escuchando el cuento',
      'adult': 'Puedes compartir esta historia con tu familia o docente.',
      'next': 'Continuar',
      'previous': 'Anterior',
      'question': 'Pensemos juntos',
      'correct': '¡Muy bien! Has escuchado con atención.',
      'tryAgain': '¡Buen intento! Escuchemos y pensemos otra vez.',
      'restart': 'Volver a escuchar',
      'storyIntro': 'Una mañana, Josefa salió a pasear por el campo. Quería descubrir qué había más allá de las flores y los cerros.',
    },
    'qu': {
      'tagline': 'Versión en quechua de Cajamarca en preparación',
      'hello': 'Contenido en quechua pendiente de validación',
      'choose': 'Selecciona el idioma',
      'library': 'Biblioteca de cuentos',
      'comprehension': 'Actividades de comprensión',
      'sequence': 'Juegos de secuencia',
      'families': 'Guía para familias',
      'teachers': 'Guía para docentes',
      'favorites': 'Favoritos',
      'downloads': 'Descargas',
      'settings': 'Ajustes',
      'home': 'Inicio',
      'story1': 'Josefa, la llamita aventurera',
      'story2': 'El cóndor y el río',
      'story3': 'La semilla mágica',
      'listen': 'Escuchar narración',
      'audioMissing': 'La grabación en quechua de Cajamarca se incorporará después de validar el guion con hablantes competentes.',
      'audioReady': 'Reproduciendo audio',
      'adult': 'La adaptación al quechua está pendiente de validación local.',
      'next': 'Continuar',
      'previous': 'Anterior',
      'question': 'Pensemos juntos',
      'correct': '¡Muy bien! Has escuchado con atención.',
      'tryAgain': '¡Buen intento! Escuchemos y pensemos otra vez.',
      'restart': 'Volver a escuchar',
      'storyIntro': 'La versión quechua de Cajamarca todavía no está disponible. El texto se adaptará y validará con hablantes competentes antes de grabar.',
    },
  };
  static String t(String lang, String key) => data[lang]?[key] ?? data['es']![key] ?? key;
}

class HomeShell extends StatelessWidget {
  final String language;
  final ValueChanged<String> onLanguageChanged;
  final int tab;
  final ValueChanged<int> onTabChanged;
  const HomeShell({super.key, required this.language, required this.onLanguageChanged, required this.tab, required this.onTabChanged});

  @override
  Widget build(BuildContext context) {
    final pages = [
      HomePage(language: language, onLanguageChanged: onLanguageChanged),
      LibraryPage(language: language),
      const SimpleInfoPage(title: 'Favoritos', icon: Icons.star_rounded),
      const SimpleInfoPage(title: 'Descargas', icon: Icons.download_rounded),
      const SimpleInfoPage(title: 'Ajustes', icon: Icons.settings_rounded),
    ];
    return Scaffold(
      body: SafeArea(child: IndexedStack(index: tab, children: pages)),
      bottomNavigationBar: NavigationBar(
        selectedIndex: tab, onDestinationSelected: onTabChanged,
        destinations: [
          NavigationDestination(icon: const Icon(Icons.home_rounded), label: Copy.t(language, 'home')),
          NavigationDestination(icon: const Icon(Icons.menu_book_rounded), label: 'Cuentos'),
          NavigationDestination(icon: const Icon(Icons.star_rounded), label: Copy.t(language, 'favorites')),
          NavigationDestination(icon: const Icon(Icons.download_rounded), label: Copy.t(language, 'downloads')),
          NavigationDestination(icon: const Icon(Icons.settings_rounded), label: Copy.t(language, 'settings')),
        ],
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  final String language;
  final ValueChanged<String> onLanguageChanged;
  const HomePage({super.key, required this.language, required this.onLanguageChanged});

  @override
  Widget build(BuildContext context) => ListView(
    padding: const EdgeInsets.fromLTRB(18, 14, 18, 24),
    children: [
      Row(children: [
        const CircleAvatar(backgroundColor: yellow, child: Icon(Icons.menu_book_rounded, color: purple)),
        const Spacer(),
        IconButton(onPressed: () {}, icon: const Icon(Icons.volume_up_rounded, color: purple, size: 30)),
      ]),
      const SizedBox(height: 8),
      Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(gradient: const LinearGradient(colors: [Color(0xFF8B4BC5), Color(0xFFB66CE0)]), borderRadius: BorderRadius.circular(28)),
        child: Column(children: [
          const Text('WillayPlay', style: TextStyle(fontSize: 36, fontWeight: FontWeight.w900, color: Colors.white)),
          Text('"${Copy.t(language, 'tagline')}"', textAlign: TextAlign.center, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
          const SizedBox(height: 14),
          const Text('👧🏽   🦙   👦🏽', style: TextStyle(fontSize: 48)),
          Text(Copy.t(language, 'hello'), style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
        ]),
      ),
      const SizedBox(height: 18),
      Text(Copy.t(language, 'choose'), style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: ink)),
      const SizedBox(height: 9),
      Row(children: [
        Expanded(child: LanguageButton(label: '🇵🇪  Español', selected: language == 'es', onTap: () => onLanguageChanged('es'))),
        const SizedBox(width: 10),
        Expanded(child: LanguageButton(label: '🌈  Quechua', selected: language == 'qu', onTap: () => onLanguageChanged('qu'))),
      ]),
      const SizedBox(height: 18),
      HomeTile(icon: Icons.menu_book_rounded, label: Copy.t(language, 'library'), color: const Color(0xFFFFE58A),
        onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => LibraryPage(language: language)))),
      const SizedBox(height: 10),
      HomeTile(icon: Icons.headphones_rounded, label: Copy.t(language, 'comprehension'), color: const Color(0xFFC8F0B9),
        onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => ComprehensionPage(language: language)))),
      const SizedBox(height: 10),
      HomeTile(icon: Icons.extension_rounded, label: Copy.t(language, 'sequence'), color: const Color(0xFFE6D1FF),
        onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => SequencePage(language: language)))),
      const SizedBox(height: 10),
      Row(children: [
        Expanded(child: SmallTile(icon: Icons.family_restroom, label: Copy.t(language, 'families'))),
        const SizedBox(width: 10),
        Expanded(child: SmallTile(icon: Icons.school_rounded, label: Copy.t(language, 'teachers'))),
      ]),
    ],
  );
}

class LanguageButton extends StatelessWidget {
  final String label; final bool selected; final VoidCallback onTap;
  const LanguageButton({super.key, required this.label, required this.selected, required this.onTap});
  @override
  Widget build(BuildContext context) => OutlinedButton(
    onPressed: onTap,
    style: OutlinedButton.styleFrom(backgroundColor: selected ? const Color(0xFFE9D8FF) : Colors.white,
      side: BorderSide(color: selected ? purple : Colors.black12, width: selected ? 2 : 1),
      padding: const EdgeInsets.symmetric(vertical: 15), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18))),
    child: Text(label, style: const TextStyle(color: ink, fontWeight: FontWeight.bold)),
  );
}

class HomeTile extends StatelessWidget {
  final IconData icon; final String label; final Color color; final VoidCallback onTap;
  const HomeTile({super.key, required this.icon, required this.label, required this.color, required this.onTap});
  @override
  Widget build(BuildContext context) => Material(
    color: color, borderRadius: BorderRadius.circular(22),
    child: InkWell(borderRadius: BorderRadius.circular(22), onTap: onTap,
      child: Padding(padding: const EdgeInsets.all(18), child: Row(children: [
        Icon(icon, size: 34, color: purple), const SizedBox(width: 14),
        Expanded(child: Text(label, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w800, color: ink))),
        const Icon(Icons.arrow_forward_ios_rounded, size: 18, color: ink),
      ]))),
  );
}
class SmallTile extends StatelessWidget {
  final IconData icon; final String label;
  const SmallTile({super.key, required this.icon, required this.label});
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(14),
    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18), border: Border.all(color: purple.withOpacity(.15))),
    child: Column(children: [Icon(icon, color: purple, size: 30), const SizedBox(height: 6), Text(label, textAlign: TextAlign.center, style: const TextStyle(fontWeight: FontWeight.bold, color: ink))]),
  );
}

class Story {
  final String titleKey; final String emoji; final String theme; final String id;
  const Story(this.id, this.titleKey, this.emoji, this.theme);
}
const stories = [
  Story('josefa', 'story1', '🦙', 'Amistad, solidaridad, empatía y cuidado de la naturaleza'),
  Story('condor', 'story2', '🦅', 'Respeto por los animales y el agua'),
  Story('seed', 'story3', '🌱', 'Paciencia, cuidado y responsabilidad'),
];

class LibraryPage extends StatelessWidget {
  final String language;
  const LibraryPage({super.key, required this.language});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(Copy.t(language, 'library'))),
    body: ListView(padding: const EdgeInsets.all(18), children: [
      for (final s in stories)
        Card(color: Colors.white, child: ListTile(
          contentPadding: const EdgeInsets.all(14),
          leading: CircleAvatar(radius: 28, backgroundColor: const Color(0xFFFFE9A8), child: Text(s.emoji, style: const TextStyle(fontSize: 30))),
          title: Text(Copy.t(language, s.titleKey), style: const TextStyle(fontWeight: FontWeight.bold, color: ink)),
          subtitle: Text(s.theme),
          trailing: const Icon(Icons.play_circle_fill_rounded, color: purple, size: 34),
          onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => StoryExperiencePage(language: language))),
        )),
    ]),
  );
}

class StoryScene {
  final String title; final String narration; final String dialogue; final String emoji;
  final String audioFile; final String prompt;
  const StoryScene({required this.title, required this.narration, required this.dialogue, required this.emoji, required this.audioFile, required this.prompt});
}
const josefaScenes = [
  StoryScene(title: 'Una mañana de aventura',
    narration: 'Una mañana, Josefa salió a pasear por el campo. Quería descubrir qué había más allá de las flores y los cerros.',
    dialogue: 'Josefa: ¡Qué bonito está el día! Hoy quiero conocer algo nuevo.',
    emoji: '🦙🌼🏔️', audioFile: 'josefa_01.mp3',
    prompt: '¿A dónde salió Josefa?'),
  StoryScene(title: 'Un sonido entre las flores',
    narration: 'De pronto, Josefa escuchó un sonido suave. Era un pajarito que no podía alcanzar su nido.',
    dialogue: 'Pajarito: ¡Pío, pío! Estoy preocupado. No puedo llegar a mi nido.',
    emoji: '🌼🐦🦙', audioFile: 'josefa_02.mp3',
    prompt: '¿Cómo se sentía el pajarito?'),
  StoryScene(title: 'Josefa escucha con atención',
    narration: 'Josefa se acercó despacito y escuchó al pajarito. No se burló de él. Quiso comprender cómo se sentía.',
    dialogue: 'Josefa: No te preocupes. Te escucho. ¿Cómo puedo ayudarte?',
    emoji: '🦙💛🐦', audioFile: 'josefa_03.mp3',
    prompt: '¿Qué hizo Josefa cuando escuchó al pajarito?'),
  StoryScene(title: 'Una ayuda entre amigos',
    narration: 'Josefa llamó a Rorro. Juntos buscaron una rama segura y pidieron ayuda a un animalito adulto para acercar el nido a un lugar protegido.',
    dialogue: 'Rorro: ¡Trabajando juntos podemos ayudar! Pajarito: ¡Gracias por escucharme!',
    emoji: '🦙🐰🐦', audioFile: 'josefa_04.mp3',
    prompt: '¿Quiénes ayudaron al pajarito?'),
  StoryScene(title: 'Decimos la verdad y cuidamos',
    narration: 'Al terminar, Josefa contó con sinceridad lo que había pasado. Todos acordaron cuidar los árboles y no tocar los nidos.',
    dialogue: 'Josefa: Debemos cuidar a los animalitos y respetar su hogar.',
    emoji: '🌳🦙🐦', audioFile: 'josefa_05.mp3',
    prompt: '¿Qué acordaron cuidar?'),
  StoryScene(title: 'La alegría de compartir',
    narration: 'El pajarito volvió a su nido protegido. Josefa y Rorro se despidieron felices. Habían aprendido que escuchar, ayudar y agradecer hace crecer la amistad.',
    dialogue: 'Pajarito: ¡Gracias, amigos! Josefa: ¡La próxima aventura será juntos!',
    emoji: '🐦🏡🦙🐰', audioFile: 'josefa_06.mp3',
    prompt: '¿Qué aprendieron los amigos?'),
];

class StoryExperiencePage extends StatefulWidget {
  final String language;
  const StoryExperiencePage({super.key, required this.language});
  @override
  State<StoryExperiencePage> createState() => _StoryExperiencePageState();
}
class _StoryExperiencePageState extends State<StoryExperiencePage> {
  final AudioPlayer player = AudioPlayer();
  int index = 0;
  bool audioPlaying = false;
  bool audioUnavailable = false;

  @override
  void dispose() { player.dispose(); super.dispose(); }

  Future<void> playScene() async {
    if (widget.language == 'qu') {
      if (mounted) setState(() { audioPlaying = false; audioUnavailable = true; });
      return;
    }
    final file = josefaScenes[index].audioFile;
    final asset = widget.language == 'es' ? 'audio/es/$file' : 'audio/qu/${file.replaceAll('josefa_', 'josefa_qu_')}';
    try {
      await player.stop();
      await player.play(AssetSource(asset));
      if (mounted) setState(() { audioPlaying = true; audioUnavailable = false; });
    } catch (_) {
      if (mounted) setState(() { audioPlaying = false; audioUnavailable = true; });
    }
  }

  Future<void> stopAudio() async {
    await player.stop();
    if (mounted) setState(() => audioPlaying = false);
  }

  void next() {
    stopAudio();
    if (index < josefaScenes.length - 1) setState(() => index++);
    else showReflection();
  }
  void previous() {
    stopAudio();
    if (index > 0) setState(() => index--);
  }

  void showReflection() {
    showDialog(context: context, builder: (context) => AlertDialog(
      title: const Text('¡Terminaste el cuento! 🌟'),
      content: const Text('¿Cómo podemos ayudar a un amigo que necesita apoyo? Conversa con tu familia o docente.'),
      actions: [TextButton(onPressed: () { Navigator.pop(context); setState(() => index = 0); }, child: const Text('Volver a empezar'))],
    ));
  }

  @override
  Widget build(BuildContext context) {
    final s = josefaScenes[index];
    return Scaffold(
      appBar: AppBar(title: Text(Copy.t(widget.language, 'story1'))),
      body: Padding(padding: const EdgeInsets.all(18), child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(mainAxisAlignment: MainAxisAlignment.center, children: List.generate(josefaScenes.length, (i) => Container(
            margin: const EdgeInsets.symmetric(horizontal: 3), width: i == index ? 24 : 9, height: 9,
            decoration: BoxDecoration(color: i <= index ? purple : purple.withOpacity(.2), borderRadius: BorderRadius.circular(8)),
          ))),
          if (widget.language == 'qu')
            Container(
              padding: const EdgeInsets.all(10),
              margin: const EdgeInsets.only(bottom: 10),
              decoration: BoxDecoration(color: const Color(0xFFFFF0C2), borderRadius: BorderRadius.circular(14)),
              child: const Text(
                'Versión quechua de Cajamarca en preparación: este contenido aún requiere adaptación y validación por hablantes locales.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 12, color: ink, fontWeight: FontWeight.w600),
              ),
            ),
          const SizedBox(height: 14),
          Expanded(child: Container(
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(28),
              gradient: const LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Color(0xFFB9E6FF), Color(0xFFB9E8A6)])),
            child: Center(child: Text(s.emoji, textAlign: TextAlign.center, style: const TextStyle(fontSize: 76))),
          )),
          const SizedBox(height: 14),
          Text(s.title, textAlign: TextAlign.center, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: ink)),
          const SizedBox(height: 8),
          Text(s.narration, style: const TextStyle(fontSize: 17, height: 1.4, color: ink)),
          const SizedBox(height: 8),
          Container(padding: const EdgeInsets.all(12), decoration: BoxDecoration(color: const Color(0xFFEFE2FF), borderRadius: BorderRadius.circular(16)),
            child: Text(s.dialogue, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: ink))),
          const SizedBox(height: 10),
          FilledButton.icon(
            onPressed: audioPlaying ? stopAudio : playScene,
            icon: Icon(audioPlaying ? Icons.stop_circle_rounded : Icons.volume_up_rounded),
            label: Text(audioPlaying ? 'Detener audio' : Copy.t(widget.language, 'listen')),
            style: FilledButton.styleFrom(backgroundColor: purple, padding: const EdgeInsets.all(14)),
          ),
          if (audioUnavailable) Padding(padding: const EdgeInsets.only(top: 6), child: Text(Copy.t(widget.language, 'audioMissing'), textAlign: TextAlign.center, style: const TextStyle(color: Colors.deepOrange, fontSize: 12))),
          const SizedBox(height: 6),
          Text('${Copy.t(widget.language, 'question')}: ${s.prompt}', style: const TextStyle(fontWeight: FontWeight.bold, color: ink)),
          const SizedBox(height: 8),
          Row(children: [
            if (index > 0) Expanded(child: OutlinedButton(onPressed: previous, child: Text(Copy.t(widget.language, 'previous')))),
            if (index > 0) const SizedBox(width: 8),
            Expanded(child: FilledButton(onPressed: next, child: Text(index == josefaScenes.length - 1 ? 'Finalizar' : Copy.t(widget.language, 'next')))),
          ]),
          const SizedBox(height: 4),
          Text(Copy.t(widget.language, 'adult'), textAlign: TextAlign.center, style: const TextStyle(color: Colors.black54, fontSize: 12)),
        ],
      )),
    );
  }
}

class ComprehensionPage extends StatelessWidget {
  final String language;
  const ComprehensionPage({super.key, required this.language});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(Copy.t(language, 'comprehension'))),
    body: Padding(padding: const EdgeInsets.all(20), child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      const Text('🦙   👧🏽   🐦', textAlign: TextAlign.center, style: TextStyle(fontSize: 66)),
      const SizedBox(height: 24),
      Text(Copy.t(language, 'question'), textAlign: TextAlign.center, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: ink)),
      const SizedBox(height: 18),
      for (final option in ['🦙  Josefa, la llamita', '🌳  El árbol', '🌞  El sol'])
        Padding(padding: const EdgeInsets.only(bottom: 12), child: OutlinedButton(
          onPressed: () => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(option.startsWith('🦙') ? Copy.t(language, 'correct') : Copy.t(language, 'tryAgain')))),
          style: OutlinedButton.styleFrom(padding: const EdgeInsets.all(16), backgroundColor: Colors.white),
          child: Text(option, style: const TextStyle(fontSize: 18, color: ink)),
        )),
    ])),
  );
}

class SequencePage extends StatefulWidget {
  final String language;
  const SequencePage({super.key, required this.language});
  @override
  State<SequencePage> createState() => _SequencePageState();
}
class _SequencePageState extends State<SequencePage> {
  final List<String> choices = ['🌱', '🌿', '🌼'];
  List<String> placed = [];
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(Copy.t(widget.language, 'sequence'))),
    body: Padding(padding: const EdgeInsets.all(20), child: Column(children: [
      const Text('Ordena cómo crece una semilla', style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold, color: ink)),
      const SizedBox(height: 20),
      Row(children: List.generate(3, (i) => Expanded(child: Container(
        margin: const EdgeInsets.all(4), height: 90,
        decoration: BoxDecoration(color: Colors.white, border: Border.all(color: purple.withOpacity(.4)), borderRadius: BorderRadius.circular(16)),
        child: Center(child: Text(i < placed.length ? placed[i] : '${i + 1}', style: const TextStyle(fontSize: 34))),
      )))),
      const SizedBox(height: 28),
      const Text('Toca las imágenes en orden:', style: TextStyle(fontSize: 17)),
      const SizedBox(height: 12),
      Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: choices.map((c) => InkWell(
        onTap: () => setState(() { if (placed.length < 3) placed.add(c); }),
        child: Container(padding: const EdgeInsets.all(18), decoration: BoxDecoration(color: const Color(0xFFE9F7DF), borderRadius: BorderRadius.circular(18)), child: Text(c, style: const TextStyle(fontSize: 38))),
      )).toList()),
      const Spacer(),
      FilledButton(onPressed: () => setState(() => placed = []), child: const Text('Volver a intentar')),
    ])),
  );
}

class SimpleInfoPage extends StatelessWidget {
  final String title; final IconData icon;
  const SimpleInfoPage({super.key, required this.title, required this.icon});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(title)),
    body: Center(child: Column(mainAxisSize: MainAxisSize.min, children: [
      Icon(icon, size: 70, color: purple), const SizedBox(height: 12),
      Text(title, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
      const SizedBox(height: 8),
      const Text('Este módulo se implementará en la siguiente etapa.'),
    ])),
  );
}
