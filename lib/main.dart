// main.dart — My Assistant app ka UI.
//
// Chaar screens: Home (team dashboard), Meeting Room, Meeting
// (pehli reports) aur Records. Koi backend, koi account, koi chat
// box nahi — team ko kaam dena aur live baat Muse chat mein hoti
// hai, kyunke agents wahi chalte hain; ye baat Home par saaf likhi
// hai. Saara content lib/data.dart se aata hai.

import 'package:material_ui/material_ui.dart';

import 'data.dart';

// App ka entry point: MyAssistantApp chalata hai.
void main() {
  runApp(const MyAssistantApp());
}

// Poori app ka shell: title, rang aur pehli screen.
class MyAssistantApp extends StatelessWidget {
  // Const constructor — shell kabhi badalta nahi.
  const MyAssistantApp({super.key});

  @override
  Widget build(BuildContext context) {
    // MaterialApp: app ka naam "My Assistant" aur garam rangon wala theme.
    return MaterialApp(
      title: 'My Assistant',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFFB4551F)),
        useMaterial3: true,
      ),
      home: const HomeShell(),
    );
  }
}

// Neeche wali navigation ke saath chaar screens ka frame.
class HomeShell extends StatefulWidget {
  // Const constructor.
  const HomeShell({super.key});

  @override
  State<HomeShell> createState() => _HomeShellState();
}

// HomeShell ki halat: konsi screen chuni hui hai.
class _HomeShellState extends State<HomeShell> {
  // Chuni hui screen ka number (0 = Home).
  int _index = 0;

  // Chaaron screens ki list — tartib navigation jaisi hai.
  static const List<Widget> _screens = [
    TeamHomeScreen(),
    MeetingRoomScreen(),
    MeetingScreen(),
    RecordsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    // Scaffold: upar title bar, beech mein screen, neeche navigation.
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Assistant'),
        backgroundColor: Theme.of(context).colorScheme.primaryContainer,
      ),
      body: _screens[_index],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (int i) => setState(() => _index = i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.groups), label: 'Team'),
          NavigationDestination(
              icon: Icon(Icons.video_call), label: 'Meeting Room'),
          NavigationDestination(icon: Icon(Icons.forum), label: 'Meeting'),
          NavigationDestination(icon: Icon(Icons.folder_open), label: 'Records'),
        ],
      ),
    );
  }
}

// ---------- HOME: team dashboard ----------

// Home screen: imandari wala note + saat agents ke cards.
class TeamHomeScreen extends StatelessWidget {
  // Const constructor.
  const TeamHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Scroll hone wali list: note sab se upar, phir har agent ka card.
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        // Headline: team ka taaruf.
        Text(
          'Sal ki AI team — 7 agents',
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        const SizedBox(height: 4),
        // Subtitle: ye app kya hai.
        Text(
          'Har agent ka apna kaam, apna record aur apni report.',
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        const SizedBox(height: 12),
        // Honest note card: kaam aur live baat chat mein hoti hai.
        Card(
          color: Theme.of(context).colorScheme.secondaryContainer,
          child: const Padding(
            padding: EdgeInsets.all(12),
            child: Text(
              'Note: Ye app phone par aap ki team ka HQ hai. Team ko kaam '
              'dena aur live baat Muse chat mein hoti hai, kyunke agents '
              'wahi chalte hain.',
            ),
          ),
        ),
        const SizedBox(height: 8),
        // Playbook card: 1 Dec 2026 ko lock hue teeno usool.
        const PlaybookCard(),
        const SizedBox(height: 8),
        // Har agent ke liye ek card.
        for (final Agent agent in agents) AgentCard(agent: agent),
      ],
    );
  }
}

// Playbook card: Demo-First Playbook ke teeno usool + standing note.
// Home par note ke foran baad dikhta hai taake tareeqa hamesha samne rahe.
class PlaybookCard extends StatelessWidget {
  // Const constructor.
  const PlaybookCard({super.key});

  @override
  Widget build(BuildContext context) {
    // Card ke andar: heading, har usool ki do lines, phir standing note.
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Playbook ki heading + tareekh.
            Text('Demo-First Playbook',
                style: Theme.of(context).textTheme.titleMedium),
            Text('Manager + Scout ke usool · lock 1 Dec 2026',
                style: Theme.of(context).textTheme.bodySmall),
            const SizedBox(height: 8),
            // Har usool: agent ka naam + title bold, tafseel neeche.
            for (final PlaybookRule rule in playbookRules)
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('${rule.agentName} — ${rule.title}',
                        style: const TextStyle(fontWeight: FontWeight.bold)),
                    Text(rule.text),
                  ],
                ),
              ),
            // Standing hadd: outreach sal ke kahe baghair nahi.
            const Text(playbookStandingNote,
                style: TextStyle(fontStyle: FontStyle.italic)),
          ],
        ),
      ),
    );
  }
}

// Ek agent ka card: avatar, naam, role aur key number badge.
class AgentCard extends StatelessWidget {
  // Card kis agent ka hai.
  final Agent agent;

  // Const constructor: agent lazmi hai.
  const AgentCard({super.key, required this.agent});

  @override
  Widget build(BuildContext context) {
    // Card par tap karne se agent ki tafseel wali sheet khulti hai.
    return Card(
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: agent.color,
          child: Text(
            agent.initial,
            style: const TextStyle(color: Colors.white),
          ),
        ),
        title: Text(agent.name),
        subtitle: Text(agent.role),
        trailing: Chip(label: Text(agent.keyNumber)),
        onTap: () => _showAgentSheet(context, agent),
      ),
    );
  }
}

// Agent ki tafseel: duties, record file aur pehli report (bottom sheet).
void _showAgentSheet(BuildContext context, Agent agent) {
  // Modal bottom sheet — neeche se khulti hai, bahar tap se band.
  showModalBottomSheet<void>(
    context: context,
    showDragHandle: true,
    builder: (BuildContext context) {
      // Andar scroll-safe padding ke saath tafseel.
      return Padding(
        padding: const EdgeInsets.fromLTRB(20, 4, 20, 28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Naam + role heading.
            Row(
              children: [
                CircleAvatar(
                  backgroundColor: agent.color,
                  child: Text(
                    agent.initial,
                    style: const TextStyle(color: Colors.white),
                  ),
                ),
                const SizedBox(width: 12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(agent.name,
                        style: Theme.of(context).textTheme.titleLarge),
                    Text(agent.role),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 14),
            // Kaam ki tafseel.
            const Text('Kaam',
                style: TextStyle(fontWeight: FontWeight.bold)),
            Text(agent.duties),
            const SizedBox(height: 10),
            // Record file.
            const Text('Record',
                style: TextStyle(fontWeight: FontWeight.bold)),
            Text(agent.recordFile),
            const SizedBox(height: 10),
            // Pehli report.
            const Text('Pehli report — 1 Dec 2026',
                style: TextStyle(fontWeight: FontWeight.bold)),
            Text(agent.firstReport),
            // Playbook usool — sirf un agents ke liye jin par laagu hain
            // (Manager aur Scout); baqi ke liye ye hissa nahi dikhta.
            if (agent.playbook.isNotEmpty) ...[
              const SizedBox(height: 10),
              const Text('Playbook usool',
                  style: TextStyle(fontWeight: FontWeight.bold)),
              for (final String rule in agent.playbook)
                Padding(
                  padding: const EdgeInsets.only(bottom: 4),
                  child: Text('• $rule'),
                ),
            ],
          ],
        ),
      );
    },
  );
}

// ---------- MEETING ROOM ----------

// Meeting Room: Sal (host) ki bari tile + saat agents ki tiles,
// har tile par "Ready" pill (kabhi "Live" nahi — app khud baat
// nahi karti, live baat chat ke phone button se hoti hai).
class MeetingRoomScreen extends StatelessWidget {
  // Const constructor.
  const MeetingRoomScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Scroll wali list: host tile, grid, steps, voice meetings log.
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        // Host tile: Sal sab se bari tile mein.
        Card(
          color: Theme.of(context).colorScheme.primaryContainer,
          child: const ListTile(
            leading: CircleAvatar(child: Text('S')),
            title: Text('Sal — Host'),
            subtitle: Text('Meeting aap chalate hain'),
            trailing: Chip(label: Text('Host · Ready')),
          ),
        ),
        const SizedBox(height: 8),
        // Agents ki grid: har tile mein avatar, naam, role, Ready pill.
        GridView.count(
          crossAxisCount: 2,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          mainAxisSpacing: 8,
          crossAxisSpacing: 8,
          childAspectRatio: 1.35,
          children: [
            for (final Agent agent in agents)
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(10),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CircleAvatar(
                        backgroundColor: agent.color,
                        child: Text(
                          agent.initial,
                          style: const TextStyle(color: Colors.white),
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(agent.name,
                          style: const TextStyle(fontWeight: FontWeight.bold)),
                      Text(agent.role,
                          style: Theme.of(context).textTheme.bodySmall),
                      const SizedBox(height: 4),
                      const Chip(label: Text('Ready')),
                    ],
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(height: 16),
        // Live voice ke steps — asal rasta, saaf likha hua.
        Text('Live voice meeting — asal rasta',
            style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 6),
        const Text(
          '1. Muse chat mein phone button dabayein — live call Rio se hoti hai.\n'
          '2. Kahein: "team meeting start karo".\n'
          '3. Jis agent ka naam lein ge, Rio usi ki awaz aur role mein jawab de ga.\n'
          '4. "Rio" kehne se wapas host ki awaz aa jati hai.\n'
          'Is app ke andar call nahi hoti — tiles par is liye "Ready" likha hai, "Live" nahi.',
        ),
        const SizedBox(height: 16),
        // Voice meetings ka log.
        Text('Voice Meetings',
            style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 6),
        for (final VoiceMeeting m in voiceMeetings)
          Card(
            child: ListTile(
              leading: const Icon(Icons.graphic_eq),
              title: Text(m.topic),
              subtitle: Text('${m.date} · ${m.duration}'),
              trailing: Chip(label: Text(m.status)),
            ),
          ),
      ],
    );
  }
}

// ---------- MEETING: pehli reports ----------

// Meeting screen: saaton agents ki pehli reports, chat ki shakal mein.
class MeetingScreen extends StatelessWidget {
  // Const constructor.
  const MeetingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Scroll wali list: heading + har agent ki report bubble.
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text('Pehli meeting — 1 Dec 2026',
            style: Theme.of(context).textTheme.headlineSmall),
        const SizedBox(height: 4),
        const Text(
            'Har agent ne apne record se apni report di. Ye asal reports hain, script nahi.'),
        const SizedBox(height: 12),
        for (final Agent agent in agents)
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CircleAvatar(
                  backgroundColor: agent.color,
                  child: Text(
                    agent.initial,
                    style: const TextStyle(color: Colors.white),
                  ),
                ),
                const SizedBox(width: 10),
                // Bubble: naam + role chhota, report bara.
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.surfaceContainerHighest,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('${agent.name} · ${agent.role}',
                            style:
                                const TextStyle(fontWeight: FontWeight.bold)),
                        const SizedBox(height: 4),
                        Text(agent.firstReport),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}

// ---------- RECORDS ----------

// Records screen: chaar records ka khulasa (open threads, pages,
// expenses, build status).
class RecordsScreen extends StatelessWidget {
  // Const constructor.
  const RecordsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Scroll wali list: har record section ek card ki tarah.
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text('Team ke records',
            style: Theme.of(context).textTheme.headlineSmall),
        const SizedBox(height: 4),
        const Text(
            'Aakhri maloom halat — 1 Dec 2026. Nayi meeting ke baad ye khulasa naye version mein update hota hai.'),
        const SizedBox(height: 12),
        for (final RecordSection section in recordSections)
          Card(
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(section.title,
                      style: Theme.of(context).textTheme.titleMedium),
                  Text(section.subtitle,
                      style: Theme.of(context).textTheme.bodySmall),
                  const SizedBox(height: 8),
                  for (final String line in section.lines)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 6),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('• '),
                          Expanded(child: Text(line)),
                        ],
                      ),
                    ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}
