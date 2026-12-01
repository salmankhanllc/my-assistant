// data.dart — My Assistant ka saara content ek jagah.
//
// Ye data sal ki AI team ke asal records se liya gaya hai
// (records/open-threads.md, video-queue.md, pages-status.md,
// expenses.md, build-status.md, design-queue.md, scout-findings.md —
// pehli team meeting, 1 Dec 2026). App mein koi backend nahi hai:
// jo yahan likha hai, wahi app dikhata hai. Nayi meeting ke baad
// reports yahan update hoti hain aur naya version banta hai.

import 'dart:ui';

// Ek agent ka card data: naam, role, ahem number, kaam, pehli report.
class Agent {
  // Agent ka naam (sal isi naam se bulata hai).
  final String name;
  // Agent ka role — card par naam ke neeche dikhta hai.
  final String role;
  // Agent ka sab se ahem number — card par badge ki tarah dikhta hai.
  final String keyNumber;
  // Agent kya kaam karta hai — tafseel wali sheet mein dikhta hai.
  final String duties;
  // Agent konsa likha record rakhta hai.
  final String recordFile;
  // Agent ki pehli report (1 Dec 2026 ki pehli meeting se).
  final String firstReport;
  // Agent ka apna rang — card, tile aur report bubble isi rang se pehchane jate hain.
  final Color color;
  // Is agent par laagu Demo-First Playbook ke usool (sirf Manager aur
  // Scout ke paas hain; baqi agents ke liye khaali list).
  final List<String> playbook;

  // Const constructor: saare fields lazmi hain taake koi agent adhoora na bane.
  const Agent({
    required this.name,
    required this.role,
    required this.keyNumber,
    required this.duties,
    required this.recordFile,
    required this.firstReport,
    required this.color,
    this.playbook = const [],
  });

  // Naam ka pehla harf — avatar badge ke liye.
  String get initial => name[0];
}

// Saat agents — wahi tartib jo asal team app mein hai.
const List<Agent> agents = [
  Agent(
    name: 'Jarvis',
    role: 'Personal Assistant',
    keyNumber: '16 open threads',
    duties:
        'Research, reminders, daily brief aur follow-ups. Har wo cheez jo sal ke jawab, faislay ya test ki muntazir hai, us ki list Jarvis rakhta hai.',
    recordFile: 'records/open-threads.md',
    firstReport:
        'War Command Files identity verification is most urgent, because only you can do it in Facebook and uploading stays blocked until then.',
    color: Color(0xFF0E7C7B),
  ),
  Agent(
    name: 'Editor',
    role: 'Video Editor',
    keyNumber: '18 pending videos',
    duties:
        'Reels, films, editing pipelines aur video QC. Tayyar videos jo sal ke verdict ke muntazir hain aur commissioned kaam, dono ki list Editor rakhta hai.',
    recordFile: 'records/video-queue.md',
    firstReport:
        'Eighteen videos are pending, and the first needing your decision is the Flak 88 reel, already delivered and waiting for your verdict.',
    color: Color(0xFFD96C2C),
  ),
  Agent(
    name: 'Manager',
    role: 'Pages & Deals',
    keyNumber: '11 Pages tracked',
    duties:
        'Facebook Pages ki halat, FBDash status aur posts/deals ki tracking. Manager live claim sirf live check ke baad karta hai; warna "aakhri maloom halat" tareekh ke saath likhta hai.',
    recordFile: 'records/pages-status.md',
    firstReport:
        'FBDash 2.17 is live, the Post to Page fix is in progress, and the top Pages blocker is War Command Files identity verification.',
    color: Color(0xFF2F5DA8),
    // Demo-First Playbook ke usool 1 aur 3 Manager ke hain (1 Dec 2026 lock).
    playbook: [
      'Demo first, pitch later: kisi Page owner ya client ko pitch se pehle us ke apne Page ka demo tayyar karke dikhana hai.',
      'One monthly number: har offer hamesha ek hi monthly bundle number mein jayegi — alag alag chhoti prices kabhi nahi.',
    ],
  ),
  Agent(
    name: 'Munshi',
    role: 'Finance',
    keyNumber: '1 paid subscription',
    duties:
        'Kharcha register, subscriptions aur payments in/out. Munshi andaze ki rakam kabhi nahi lagata — jo confirm nahi, wo "sal se confirm karna hai" rehta hai.',
    recordFile: 'records/expenses.md',
    firstReport:
        'Every expense amount is still not confirmed, so no proven total can be given, and seven things still need your confirmation.',
    color: Color(0xFF6C4AB0),
  ),
  Agent(
    name: 'Builder',
    role: 'Apps & Tools',
    keyNumber: '11 apps tracked',
    duties:
        'Sal ke apps aur tools ki build halat. Builder feasibility pehle check karta hai, aur kisi fix ka dawa sal ke apne device par saboot se pehle nahi karta.',
    recordFile: 'records/build-status.md',
    firstReport:
        'FBDash 2.17 is live, Editor 2.2 is due December 6, and most apps still await your confirmation on your own devices.',
    color: Color(0xFF3E7C3A),
  ),
  Agent(
    name: 'Designer',
    role: 'Posters & Images',
    keyNumber: '8 styles awaiting pick',
    duties:
        'Posters, thumbnails aur images ki queue. Jo design ek dafa deliver ho gaya, wo dobara nahi diya jata.',
    recordFile: 'records/design-queue.md',
    firstReport:
        'Eight War Record styles still await your pick, the four hero posters await approval, and two more heroes are queued.',
    color: Color(0xFFB03A6B),
  ),
  Agent(
    name: 'Scout',
    role: 'Content Finder',
    keyNumber: '3 active watches',
    duties:
        'Content aur channels dhoondhna — sal ka researcher role (22 Sep 2026 se). Watches chalti rehti hain, lekin briefing sal ke kahe baghair nahi bheji jati.',
    recordFile: 'records/scout-findings.md',
    firstReport:
        'Ten findings are on record: three live watches are running, and two discoveries — the Swedish Gambler audit and the 100-channel list — still wait for your word.',
    color: Color(0xFFA87E14),
    // Demo-First Playbook ka usool 2 Scout ka hai (1 Dec 2026 lock).
    playbook: [
      'No-system filter: research mein jin Pages, creators ya tools ke paas pehle se koi system ya automation nahi hai, wo sab se pehle flag honge — wohi prime target hain.',
    ],
  ),
];

// Playbook ka ek usool: kis agent ka hai, chhota title aur poori baat.
class PlaybookRule {
  // Usool kis agent ke naam se dikhe ga (masalan "Manager").
  final String agentName;
  // Usool ka chhota title (masalan "Demo first, pitch later").
  final String title;
  // Usool ki poori tafseel ek jumlay mein.
  final String text;

  // Const constructor: teeno fields lazmi hain.
  const PlaybookRule({
    required this.agentName,
    required this.title,
    required this.text,
  });
}

// Demo-First Playbook — 1 Dec 2026 ko lock hue teeno usool.
// Source: records/demo-first-playbook.md (Afaq Butt video analysis se,
// sal ki manzoori ke saath team system mein shamil).
const List<PlaybookRule> playbookRules = [
  PlaybookRule(
    agentName: 'Manager',
    title: 'Demo first, pitch later',
    text:
        'Kisi Page owner ya client se baat se pehle us ke APNE Page ka demo tayyar — masalan us ke Page ki sample posting schedule ya report. Pehle dikhana, phir bechna.',
  ),
  PlaybookRule(
    agentName: 'Manager',
    title: 'One monthly number',
    text:
        'Har offer hamesha ek hi monthly bundle number mein jayegi — alag alag chhoti prices kabhi nahi.',
  ),
  PlaybookRule(
    agentName: 'Scout',
    title: 'No-system filter',
    text:
        'Research mein jin Pages, creators ya tools ke paas pehle se koi system ya automation nahi hai, wo sab se pehle flag honge — wohi prime target hain.',
  ),
];

// Playbook ki standing hadd: ye sirf tareeqa hai — koi outreach,
// message ya pitch sal ke kahe baghair nahi jayegi.
const String playbookStandingNote =
    'Ye sirf tareeqa hai — koi outreach, message ya pitch sal ke kahe baghair nahi jayegi.';

// Records screen ka ek hissa: ek heading aur us ki lines.
class RecordSection {
  // Hissay ka title (kis agent ka record hai).
  final String title;
  // Title ke neeche chhoti si wazahat (source + tareekh).
  final String subtitle;
  // Ek ek karke dikhai janay wali lines.
  final List<String> lines;

  // Const constructor: title, subtitle aur lines lazmi hain.
  const RecordSection({
    required this.title,
    required this.subtitle,
    required this.lines,
  });
}

// Records screen ke chaar hisse — asal records ka khulasa (1 Dec 2026).
const List<RecordSection> recordSections = [
  RecordSection(
    title: 'Open Threads — Jarvis',
    subtitle: 'records/open-threads.md · 16 cheezein sal ke jawab ki muntazir',
    lines: [
      'War Command Files identity verification — sirf sal Facebook mein kar sakta hai; is ke baghair us Page ki uploading / Auto RePost band hai (error 368).',
      'FBDash Business Verification — Easypaisa branch se Account Maintenance Certificate (asal CNIC ke saath), phir statement ko Bank Statement ke tor par re-file karna hai.',
      'Editor v2.2.0 — asal app ki nayi UI par sal ka verdict baqi; version 6 Dec 2026 ko due hai.',
      'War Record PRO v2 — 8 styles mein se sal ka pick 20 Nov se baqi; style lock ke baghair naye PRO posts nahi bante.',
      'WhatsApp session 24 Nov ko expire hua — sal ko phone se dobara link karna hai; tab tak WhatsApp watches band hain.',
      'Multi-Browser Platform — LDPlayer sal ke laptop par install/report karna baqi hai.',
      'Tota app — Gemini chat ke liye sal ko apni muft API key Settings mein khud dalni hai.',
    ],
  ),
  RecordSection(
    title: 'Pages Status — Manager',
    subtitle: 'records/pages-status.md · aakhri maloom halat, live check nahi',
    lines: [
      'WWII DESK — 9.9K followers; Flak 88 aur Cologne reels deliver (30 Nov).',
      'History Before Us — 5.5K followers, 32 reels; top Okinawa reel 259K plays.',
      'War Record — 2.2K followers, 55 reels, top reel 1M plays; PRO v2 style pick baqi.',
      'War Command Files — 937 followers; 130 reels ki pipeline complete; Auto RePost identity verification par ruki hai.',
      'Learn With Sal — FBDash Auto RePost ki pehli kamyab post 28 Nov ko lagi.',
      'Wild West Files — Set 2 complete 180/180; 9 reels deliver, 169 stock mein baqi.',
      'Frontier Chronicles — Set 1 complete 180/180; kul pipeline 510 reels mukammal.',
      'Old West Archive — Page abhi bana hi nahi; Set 3 ke 150/180 reels tayyar.',
      'The Trend Hub — 21 Oct ko sal ke order par saari videos delete; sirf 3 photo posts baqi.',
      'The Lava Lens — 15 Oct ko khaali kiya gaya; relaunch ki simt abhi tay nahi.',
      'WWII Chronicles — video sirf sal ke wazeh kahe par bane ga (standing rule).',
    ],
  ),
  RecordSection(
    title: 'Expenses — Munshi',
    subtitle: 'records/expenses.md · tasdeeq-shuda total abhi nahi lag sakta',
    lines: [
      'Paid (tasdeeq hai, rakam confirm karni hai): Surfshark VPN — sal ne asal kitna diya aur renewal kab hai, record mein nahi.',
      'Free / kharcha zero: Higgsfield Free Plan, Oracle Cloud Always Free, WordPress.com free site.',
      'Ye kharcha NAHI hai: TotaTalk Plus Rs 999/month sal ki apni app ki qeemat hai jo users denge.',
      '7 cheezein sal se confirm karni hain: Surfshark rakam/renewal, Claude plan hai ya nahi, ProfileDesk free ya paid, Dola plan, Editor AI Studio top-up (abhi 0), Easypaisa certificate fee, Tota Gemini key usage.',
    ],
  ),
  RecordSection(
    title: 'Build Status — Builder',
    subtitle: 'records/build-status.md · 11 apps track ho rahe hain',
    lines: [
      'FBDash — v2.17.0 live (naya naam + FD logo); v2.17.1 Post-to-Page fix aur v2.18.0 Page Setup line mein.',
      'Editor — v2.2.0 ban raha hai, 6 Dec 2026 due; sal ka design verdict baqi.',
      'TotaTalk — v1.1.0 live (3D parrot, Finch-style); 144 lessons.',
      'Tota — pehli builds deliver; Gemini key sal ko Settings mein dalni hai.',
      'Multi-Browser Platform — v2.2.4 sal ke PC par verified; LDPlayer qadam baqi.',
      'ChannelScout — v2.0 deliver (26 Nov).',
      'CreatorSpy — Windows package deliver (29 Nov); Android APK topic band hai.',
      'SalGuard — Phase 1 prototype, selftest 23/23; live tunnel test server ke baad.',
      'History Studio — local backend deliver; sal ke PC par install baqi.',
      'StoryCut — v1.1.0 deliver hua lekin sal ne reject karke delete kar diya.',
      'My Assistant — ye app, v1.0.1 (isi team ki phone wali app; Demo-First Playbook shamil).',
    ],
  ),
];

// Voice meetings ka log — Meeting Room screen mein dikhta hai.
class VoiceMeeting {
  // Meeting ki tareekh.
  final String date;
  // Meeting ka mauzu.
  final String topic;
  // Meeting kitni lambi thi.
  final String duration;
  // Halat — ab tak sab "Done" hain.
  final String status;

  // Const constructor: chaaron fields lazmi hain.
  const VoiceMeeting({
    required this.date,
    required this.topic,
    required this.duration,
    required this.status,
  });
}

// Ab tak ki voice meetings (asal, chat mein hui theen).
const List<VoiceMeeting> voiceMeetings = [
  VoiceMeeting(
    date: '1 Dec 2026',
    topic: 'Live test — har agent ne apna jawab khud likha aur bola',
    duration: '52 seconds',
    status: 'Done',
  ),
  VoiceMeeting(
    date: '1 Dec 2026',
    topic: 'Pehli voice meeting — team ki pehli reports',
    duration: '49 seconds',
    status: 'Done',
  ),
];
