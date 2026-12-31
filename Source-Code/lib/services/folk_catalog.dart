import 'package:material_ui/material_ui.dart';

import '../models/folk_models.dart';
import '../theme/app_colors.dart';

abstract final class FolkCatalog {
  static const List<FolkTradition> traditions = [
    FolkTradition(
      id: 'baul',
      name: 'Baul Sangeet',
      subtitle: 'Mystic minstrels of the inner river',
      state: 'West Bengal',
      region: 'East',
      category: 'Music',
      mood: 'Devotional',
      era: '15th Century CE',
      community: 'Wandering Baul Fakirs',
      occasion: 'Poush Mela, Kenduli Fair, Everyday Sadhana',
      description:
          'Born along the red earth roads of Birbhum and the riverbanks of Bengal, Baul music blends Sufi longing, Vaishnava devotion, and Tantric philosophy into luminous poetry.',
      culturalSignificance:
          'Recognized by UNESCO as Intangible Cultural Heritage of Humanity, Baul songs bypass formal temples and celebrate the "Moner Manush" — the beloved living within every heart.',
      signatureRhythm: 'Jhumur & Dadra (6 beats)',
      instrumentIds: ['ektara', 'dotara', 'dholak'],
      accentColor: Color(0xFF7B3E1E),
      icon: Icons.self_improvement,
      isFeatured: true,
    ),
    FolkTradition(
      id: 'manganiyar',
      name: 'Manganiyar',
      subtitle: 'Golden songs of the Thar desert',
      state: 'Rajasthan',
      region: 'West',
      category: 'Music',
      mood: 'Love & Ballads',
      era: '14th Century CE',
      community: 'Manganiyar & Langa Musicians',
      occasion: 'Weddings, Royal Courts, Desert Evenings',
      description:
          'Echoing across amber dunes of Jaisalmer and Barmer, Manganiyar ensembles weave cascading vocal ornamentations around the haunting bow of the kamaicha and crisp clatter of khartals.',
      culturalSignificance:
          'Historically patronized as oral genealogists, they preserve centuries of heroic ballads, monsoon prayers, and sacred Sufi poetry handed down purely by ear.',
      signatureRhythm: 'Keherwa (8 beats) & Rupak (7 beats)',
      instrumentIds: ['kamaicha', 'dholak', 'algoza'],
      accentColor: Color(0xFF9C3D54),
      icon: Icons.music_note,
      isFeatured: true,
    ),
    FolkTradition(
      id: 'bhangra',
      name: 'Bhangra & Giddha',
      subtitle: 'Thunderous joy of the wheat harvest',
      state: 'Punjab',
      region: 'North',
      category: 'Dance',
      mood: 'Harvest',
      era: '17th Century CE',
      community: 'Agrarian Communities of Majha & Doaba',
      occasion: 'Vaisakhi, Lohri, Weddings',
      description:
          'High-energy shoulders, soaring boliyan couplets, and the earth-shaking pulse of the double-headed dhol transform golden fields into ecstatic circles of celebration.',
      culturalSignificance:
          'While Bhangra celebrates exuberant strength, Giddha showcases women’s sharp wit and rhythmic storytelling through synchronized claps and graceful spins.',
      signatureRhythm: 'Chaal (8-beat swing)',
      instrumentIds: ['dholak', 'algoza'],
      accentColor: AppColors.marigold,
      icon: Icons.celebration,
      isFeatured: true,
    ),
    FolkTradition(
      id: 'lavani',
      name: 'Lavani',
      subtitle: 'Poetic fire & silver ankle bells',
      state: 'Maharashtra',
      region: 'West',
      category: 'Dance',
      mood: 'Storytelling',
      era: '18th Century CE',
      community: 'Shahir Poets & Tamasha Artists',
      occasion: 'Gudi Padwa, Rural Jatra Festivals',
      description:
          'Set to brisk dholki patterns and shimmering ghungroo cascades, Lavani pairs razor-sharp social commentary and romantic abhinaya with breathtaking rhythmic footwork.',
      culturalSignificance:
          'Historically sung to lift the spirits of soldiers and travelers across the Deccan plateau, Lavani remains one of India’s most expressive women-led narrative arts.',
      signatureRhythm: 'Dholki Theka (8 beats)',
      instrumentIds: ['dholak', 'bansuri'],
      accentColor: AppColors.rosePlum,
      icon: Icons.auto_awesome,
    ),
    FolkTradition(
      id: 'garba',
      name: 'Garba & Dandiya',
      subtitle: 'Sacred circles around the glowing lamp',
      state: 'Gujarat',
      region: 'West',
      category: 'Dance',
      mood: 'Celebration',
      era: 'Ancient / Medieval',
      community: 'Communities across Gujarat & Saurashtra',
      occasion: 'Sharad Purnima, Nine Nights of Navratri',
      description:
          'Thousands move clockwise in concentric orbits around a perforated earthen pot holding a single flame — the Garbo — symbolizing the cosmic cycle of time and creation.',
      culturalSignificance:
          'Inscribed on UNESCO’s Intangible Heritage list, Garba unites every generation through escalating three-clap rhythms, mirrored textiles, and devotional goddess songs.',
      signatureRhythm: 'Hinch & Teen Taali (6 / 8 beats)',
      instrumentIds: ['dholak', 'bansuri'],
      accentColor: Color(0xFF6B2A7B),
      icon: Icons.brightness_7,
      isFeatured: true,
    ),
    FolkTradition(
      id: 'bihu',
      name: 'Bihu Geet',
      subtitle: 'Springtime songs of the Brahmaputra',
      state: 'Assam',
      region: 'Northeast',
      category: 'Music',
      mood: 'Harvest',
      era: 'Ancient Tai-Ahom & Assamese Roots',
      community: 'Youth Ensembles across Assam',
      occasion: 'Bohag (Rongali) Bihu, Assamese New Year',
      description:
          'When orchids bloom and rivers swell in April, Bihu dancers move like swaying paddy while bamboo flutes, buffalo-horn pepas, and crisp gogonas spark playful love songs.',
      culturalSignificance:
          'Three seasonal Bihus anchor the entire agricultural calendar, blending indigenous Northeast sensibilities with lyrical odes to rain, silk weaving, and youth.',
      signatureRhythm: 'Bihu Dhol Pattern (8 beats)',
      instrumentIds: ['pung', 'bansuri'],
      accentColor: AppColors.peacockTeal,
      icon: Icons.eco,
    ),
    FolkTradition(
      id: 'yakshagana',
      name: 'Yakshagana',
      subtitle: 'Moonlit theatre of crowns & thunder drums',
      state: 'Karnataka',
      region: 'South',
      category: 'Dance',
      mood: 'Storytelling',
      era: '16th Century CE',
      community: 'Karavali & Malnad Troupes',
      occasion: 'Post-Harvest Temple Nights (Nov–May)',
      description:
          'Performed from dusk till dawn under open skies, Yakshagana fuses improvised witty dialogues, ornate winged headgear, vigorous leaps, and resonant maddale-chande percussion.',
      culturalSignificance:
          'Known as the "song of celestial spirits," it reinterprets epic myths with lively contemporary humor that engages coastal farming communities all night.',
      signatureRhythm: 'Eka & Triputa Taala',
      instrumentIds: ['chenda', 'bansuri'],
      accentColor: AppColors.terracotta,
      icon: Icons.theater_comedy,
    ),
    FolkTradition(
      id: 'sopana',
      name: 'Sopana Sangeetham',
      subtitle: 'Dawn hymns along temple stone steps',
      state: 'Kerala',
      region: 'South',
      category: 'Music',
      mood: 'Devotional',
      era: '9th–12th Century CE',
      community: 'Marar & Poduval Temple Musicians',
      occasion: 'Daily Sanctuary Rituals, Temple Festivals',
      description:
          'Sung beside the sacred inner steps ("sopana") of Kerala temples, delicate undulating notes are shaped solely by the curved hourglass drum called the idakka.',
      culturalSignificance:
          'It bridges Kerala’s folk pulse and classical heritage, guiding devotees gracefully from twilight stillness into radiant morning prayer.',
      signatureRhythm: 'Chempada & Adantha',
      instrumentIds: ['idakka', 'chenda'],
      accentColor: Color(0xFF4F2B6E),
      icon: Icons.temple_hindu,
    ),
    FolkTradition(
      id: 'pandavani',
      name: 'Pandavani',
      subtitle: 'One voice, one tambura, an entire epic',
      state: 'Chhattisgarh',
      region: 'Central',
      category: 'Music',
      mood: 'Storytelling',
      era: 'Medieval Oral Epic',
      community: 'Central Indian Folk Storytellers',
      occasion: 'Village Squares, Monsoon Gatherings',
      description:
          'Wielding a ribbon-draped tambura as a sword, bow, or royal scepter, a single Pandavani narrator acts, sings, and roars through episodes of the Mahabharata with electrifying presence.',
      culturalSignificance:
          'Global icon Teejan Bai brought this grassroots narrative tradition to world stages, showcasing how rural women command epic theatrical space.',
      signatureRhythm: 'Brisk Narrative 4/4 & 8/8',
      instrumentIds: ['ektara', 'dholak'],
      accentColor: Color(0xFF5D3A82),
      icon: Icons.record_voice_over,
    ),
    FolkTradition(
      id: 'karagattam',
      name: 'Karagattam',
      subtitle: 'Balancing bloom & brass above temple beats',
      state: 'Tamil Nadu',
      region: 'South',
      category: 'Dance',
      mood: 'Celebration',
      era: 'Sangam Era Roots',
      community: 'Rural Temple Artists of Madurai & Thanjavur',
      occasion: 'Mariamman Festivals, Pongal',
      description:
          'Dancers leap, spin, and glide gracefully while balancing tall flower-crowned brass pots on their heads, propelled by fiery nadaswaram melodies and thavil drums.',
      culturalSignificance:
          'Originally an invocation to the rain goddess Mariamman for fertile soil, it symbolizes effortless poise under joyful spiritual weight.',
      signatureRhythm: 'Aadi & Fast 6/8 Folk Pulse',
      instrumentIds: ['nagara', 'chenda'],
      accentColor: Color(0xFF9C6615),
      icon: Icons.local_florist,
    ),
    FolkTradition(
      id: 'chhau',
      name: 'Chhau',
      subtitle: 'Masked warriors dancing between earth & myth',
      state: 'Odisha & Jharkhand',
      region: 'East',
      category: 'Dance',
      mood: 'Martial',
      era: '18th Century CE',
      community: 'Seraikela, Purulia & Mayurbhanj Guilds',
      occasion: 'Chaitra Parva (Spring Festival)',
      description:
          'Combining martial agility, sculpted clay masks, and soaring acrobatic leaps, Chhau evokes tigers, rivers, gods, and celestial battles to rolling dhol and mahuri pipes.',
      culturalSignificance:
          'Also honored by UNESCO, Chhau preserves centuries-old regional mask craft, tribal cosmology, and kinetic storytelling without spoken words.',
      signatureRhythm: 'Dhumsa & Nagara War-Pulse',
      instrumentIds: ['nagara', 'bansuri'],
      accentColor: AppColors.indigo,
      icon: Icons.shield,
    ),
    FolkTradition(
      id: 'jagar',
      name: 'Pahadi Jagar',
      subtitle: 'Sacred mountain echoes at midnight',
      state: 'Uttarakhand',
      region: 'North',
      category: 'Music',
      mood: 'Devotional',
      era: 'Ancient Himalayan Oral Tradition',
      community: 'Kumaoni & Garhwali Jagarias',
      occasion: 'Autumn Nights, Family Blessings',
      description:
          'In cedar-scented Himalayan courtyards, the Jagar singer invokes ancestral guardians using the waisted hurka drum and ringing brass thali plate.',
      culturalSignificance:
          'Part chant, part oral archive, Jagar connects remote mountain villages with living folklore, ecology, and community memory.',
      signatureRhythm: 'Hurka Cycle (7 & 8 beats)',
      instrumentIds: ['dholak', 'bansuri'],
      accentColor: Color(0xFF395B7A),
      icon: Icons.terrain,
    ),
  ];

  static const List<FolkTrack> tracks = [
    FolkTrack(
      id: 'tr_kesariya',
      title: 'Kesariya Balam Padharo',
      artist: 'Jaisalmer Desert Ensemble',
      traditionId: 'manganiyar',
      traditionName: 'Manganiyar',
      state: 'Rajasthan',
      region: 'West',
      mood: 'Love & Ballads',
      language: 'Marwari / Rajasthani',
      durationSeconds: 268,
      bpm: 84,
      ragaOrScale: 'Maand Folk Mode',
      lyricsOriginal:
          'Kesariya balam, aao ni, padharo mhare des...\nSajan aaye aangan, chamke tara re aakash.',
      lyricsTranslation:
          'O saffron-turbaned beloved, come grace our homeland...\nWhen the cherished guest arrives, even the desert stars shine brighter.',
      storyNote:
          'A timeless Rajasthani Maand ballad symbolizing royal hospitality and longing across vast golden dunes during monsoon twilight.',
      accentColor: Color(0xFF9C3D54),
      icon: Icons.music_note,
      isTrending: true,
    ),
    FolkTrack(
      id: 'tr_moner',
      title: 'Moner Manush',
      artist: 'Lalon Pathik Collective',
      traditionId: 'baul',
      traditionName: 'Baul Sangeet',
      state: 'West Bengal',
      region: 'East',
      mood: 'Devotional',
      language: 'Bengali',
      durationSeconds: 242,
      bpm: 92,
      ragaOrScale: 'Bhairavi-inflected Folk',
      lyricsOriginal:
          'Khachar bhitor ochin pakhi, kemne ashe jay...\nDhorte parle mon beri ditam, pakhir paaye.',
      lyricsTranslation:
          'How does this unknown bird flutter in and out of the cage?\nIf I could catch it, I would tie the fetters of my heart gently to its feet.',
      storyNote:
          'Inspired by mystic poet Lalon Fakir, played with a single plucked ektara and rhythmic foot ghungroos on open village paths.',
      accentColor: Color(0xFF7B3E1E),
      icon: Icons.self_improvement,
      isTrending: true,
    ),
    FolkTrack(
      id: 'tr_vaisakhi',
      title: 'Vaisakhi Dhol Pulse',
      artist: 'Doaba Harvest Circle',
      traditionId: 'bhangra',
      traditionName: 'Bhangra & Giddha',
      state: 'Punjab',
      region: 'North',
      mood: 'Harvest',
      language: 'Punjabi',
      durationSeconds: 215,
      bpm: 128,
      ragaOrScale: 'Bilawal / Major Folk',
      lyricsOriginal:
          'Pakekan kanakan, khid gayi dharti...\nBalle balle, nachda saara pind sohniye.',
      lyricsTranslation:
          'The golden wheat has ripened and the earth smiles wide...\nRise and dance, for the entire village is alive with spring.',
      storyNote:
          'Built around the hypnotic "chaal" groove where bass and treble heads of the dhol answer twin algoza flutes.',
      accentColor: AppColors.marigold,
      icon: Icons.celebration,
      isTrending: true,
    ),
    FolkTrack(
      id: 'tr_rangilo',
      title: 'Rangilo Navratri Garbo',
      artist: 'Saurashtra Circle Singers',
      traditionId: 'garba',
      traditionName: 'Garba & Dandiya',
      state: 'Gujarat',
      region: 'West',
      mood: 'Celebration',
      language: 'Gujarati',
      durationSeconds: 254,
      bpm: 118,
      ragaOrScale: 'Khamaj Folk Scale',
      lyricsOriginal:
          'Pankhida re udi jaaje Pawagadh re...\nGarbo ghume raat bhar, deep jale man ma.',
      lyricsTranslation:
          'Little bird, soar across to the hilltop of Pawagadh...\nThe Garba spins through the night while the sacred lamp glows within.',
      storyNote:
          'A celebratory midnight tempo gradually accelerating from graceful claps into joyful circular whirls.',
      accentColor: Color(0xFF6B2A7B),
      icon: Icons.brightness_7,
      isTrending: true,
    ),
    FolkTrack(
      id: 'tr_bihu_breeze',
      title: 'Kopou Phulor Bihu',
      artist: 'Jorhat Spring Ensemble',
      traditionId: 'bihu',
      traditionName: 'Bihu Geet',
      state: 'Assam',
      region: 'Northeast',
      mood: 'Harvest',
      language: 'Assamese',
      durationSeconds: 229,
      bpm: 112,
      ragaOrScale: 'Pentatonic Mohana',
      lyricsOriginal:
          'Kopou phul phulile, Bohagor botah...\nPepar sur bajile, mon mur uchala.',
      lyricsTranslation:
          'When the foxtail orchid blooms in the breeze of Bohag...\nAnd the horn-pipe calls out, my heart leaps with wonder.',
      storyNote:
          'Playful call-and-response couplets celebrating spring rain, muga silk looms, and youthful romance along the Brahmaputra.',
      accentColor: AppColors.peacockTeal,
      icon: Icons.eco,
    ),
    FolkTrack(
      id: 'tr_lavani_spark',
      title: 'Dholki Chya Talavar',
      artist: 'Deccan Shahir Troupe',
      traditionId: 'lavani',
      traditionName: 'Lavani',
      state: 'Maharashtra',
      region: 'West',
      mood: 'Storytelling',
      language: 'Marathi',
      durationSeconds: 236,
      bpm: 124,
      ragaOrScale: 'Kafi / Pilu Folk',
      lyricsOriginal:
          'Vajati ghungroo, chamakati taare...\nDholkichya thapyavar gaate he shahar saare.',
      lyricsTranslation:
          'Ankle bells chime like falling stars in the dusk...\nTo the spark of the dholki, every lane answers in song.',
      storyNote:
          'Crisp percussive turns highlight classic Maharashtrian poetic wit and expressive theatrical cadence.',
      accentColor: AppColors.rosePlum,
      icon: Icons.auto_awesome,
    ),
    FolkTrack(
      id: 'tr_sopana_dawn',
      title: 'Dawn at the Stone Steps',
      artist: 'Thrissur Temple Marars',
      traditionId: 'sopana',
      traditionName: 'Sopana Sangeetham',
      state: 'Kerala',
      region: 'South',
      mood: 'Devotional',
      language: 'Sanskrit & Malayalam',
      durationSeconds: 298,
      bpm: 66,
      ragaOrScale: 'Bhoopalam Morning Raga',
      lyricsOriginal:
          'Udaya velicham, deepam thilangi...\nSopana padikalil geetham ozhuki.',
      lyricsTranslation:
          'First light touches the granite oil lamps...\nAlong the sanctum steps, quiet melodies drift like incense.',
      storyNote:
          'Centered on the expressive pitch bends of the idakka drum during serene sunrise temple rituals.',
      accentColor: Color(0xFF4F2B6E),
      icon: Icons.temple_hindu,
    ),
    FolkTrack(
      id: 'tr_pandavani_epic',
      title: 'Echoes of Kurukshetra',
      artist: 'Bastar Epic Voices',
      traditionId: 'pandavani',
      traditionName: 'Pandavani',
      state: 'Chhattisgarh',
      region: 'Central',
      mood: 'Storytelling',
      language: 'Chhattisgarhi / Hindi',
      durationSeconds: 284,
      bpm: 104,
      ragaOrScale: 'Narrative Folk Mode',
      lyricsOriginal:
          'Suno re bhai, katha purani...\nEk tambura ma saato sagar samaye.',
      lyricsTranslation:
          'Listen close, friends, to this timeless tale...\nWithin one wooden tambura live seven roaring oceans.',
      storyNote:
          'Dramatic vocal crescendos weave dialogue, humor, and ancient heroism into an unforgettable village performance.',
      accentColor: Color(0xFF5D3A82),
      icon: Icons.record_voice_over,
    ),
    FolkTrack(
      id: 'tr_karaga_bloom',
      title: 'Mariamman Flower Crown',
      artist: 'Madurai Folk Collective',
      traditionId: 'karagattam',
      traditionName: 'Karagattam',
      state: 'Tamil Nadu',
      region: 'South',
      mood: 'Celebration',
      language: 'Tamil',
      durationSeconds: 218,
      bpm: 126,
      ragaOrScale: 'Shankarabharanam Folk',
      lyricsOriginal:
          'Malli poo manakkudhu, karagam aadudhu...\nMazhai thuli vendi, koil manigal oliyudhu.',
      lyricsTranslation:
          'Jasmine petals breathe perfume as the flower pot dances...\nPraying for sweet rain, every temple bell rings out.',
      storyNote:
          'High-spirited festival march balancing soaring reeds with joyous communal percussion.',
      accentColor: Color(0xFF9C6615),
      icon: Icons.local_florist,
    ),
    FolkTrack(
      id: 'tr_chhau_thunder',
      title: 'Drums of Mayurbhanj',
      artist: 'Kalinga Mask Guild',
      traditionId: 'chhau',
      traditionName: 'Chhau',
      state: 'Odisha & Jharkhand',
      region: 'East',
      mood: 'Martial',
      language: 'Instrumental / Odia Chant',
      durationSeconds: 246,
      bpm: 132,
      ragaOrScale: 'Dynamic Percussive Suite',
      lyricsOriginal:
          'Dhumsa bajey, dharti kampey...\nBan devi katha naach ke dikhaye.',
      lyricsTranslation:
          'The great kettledrum roars and the forest floor trembles...\nMasked dancers paint myths across the night air.',
      storyNote:
          'Thunderous nagara and dhumsa rolls drive athletic leaps inspired by deer, eagles, and ancient warriors.',
      accentColor: AppColors.indigo,
      icon: Icons.shield,
    ),
    FolkTrack(
      id: 'tr_jagar_valley',
      title: 'Misty Cedar Invocation',
      artist: 'Almora Mountain Singers',
      traditionId: 'jagar',
      traditionName: 'Pahadi Jagar',
      state: 'Uttarakhand',
      region: 'North',
      mood: 'Devotional',
      language: 'Kumaoni',
      durationSeconds: 262,
      bpm: 78,
      ragaOrScale: 'Pahadi Scale',
      lyricsOriginal:
          'O pahadon ke raja, suraj ugayo...\nThali ki jhankar ma devta jagayo.',
      lyricsTranslation:
          'O guardians of the high peaks, bring the golden morning...\nThrough the ring of the brass plate, awaken the quiet valley.',
      storyNote:
          'Intimate late-night invocation featuring shimmering overtones from a hand-beaten bronze plate and hurka.',
      accentColor: Color(0xFF395B7A),
      icon: Icons.terrain,
    ),
    FolkTrack(
      id: 'tr_thar_moon',
      title: 'Moon Over Sam Dunes',
      artist: 'Barmer Acoustic Guild',
      traditionId: 'manganiyar',
      traditionName: 'Manganiyar',
      state: 'Rajasthan',
      region: 'West',
      mood: 'Love & Ballads',
      language: 'Rajasthani',
      durationSeconds: 274,
      bpm: 80,
      ragaOrScale: 'Yaman-tinged Folk',
      lyricsOriginal:
          'Chandni raat ma gungunaye ret...\nKamaicha bole dil ki baat.',
      lyricsTranslation:
          'Beneath the moonlight, even the sand hums softly...\nAnd the bowed kamaicha whispers what the heart cannot say.',
      storyNote:
          'Slow twilight instrumental opening blossoms into cascading vocal taans accompanied by desert clappers.',
      accentColor: Color(0xFF7D2E4F),
      icon: Icons.nightlight_round,
    ),
  ];

  static const List<FolkInstrument> instruments = [
    FolkInstrument(
      id: 'ektara',
      name: 'Ektara',
      family: 'String (Chordophone)',
      region: 'East',
      states: 'West Bengal, Odisha, Bihar',
      materials: 'Dried gourd, split bamboo, steel string',
      description:
          'A humble yet deeply spiritual one-string instrument whose pulsing drone forms the sonic heart of wandering Baul minstrels.',
      playingTechnique:
          'Held upright in one hand, gently squeezing the twin bamboo necks bends the pitch while the index finger plucks in steady rhythm.',
      traditionIds: ['baul', 'pandavani'],
      pitchProfile: 0.62,
      resonanceProfile: 0.68,
      tempoRole: 0.58,
      portability: 0.96,
      accentColor: Color(0xFF7B3E1E),
      icon: Icons.linear_scale,
    ),
    FolkInstrument(
      id: 'kamaicha',
      name: 'Kamaicha',
      family: 'Bowed String',
      region: 'West',
      states: 'Rajasthan (Jaisalmer & Barmer)',
      materials: 'Mango wood, goat-skin belly, horsehair bow',
      description:
          'Often called the voice of the Thar desert, this broad rounded fiddle produces a velvety, deeply human timbre unmatched by modern violins.',
      playingTechnique:
          'Three gut melody strings and fourteen sympathetic steel strings vibrate simultaneously under short, expressive sweeping bow strokes.',
      traditionIds: ['manganiyar'],
      pitchProfile: 0.54,
      resonanceProfile: 0.92,
      tempoRole: 0.45,
      portability: 0.64,
      accentColor: Color(0xFF9C3D54),
      icon: Icons.music_note,
    ),
    FolkInstrument(
      id: 'dholak',
      name: 'Dholak',
      family: 'Percussion (Membranophone)',
      region: 'North',
      states: 'Punjab, Rajasthan, Maharashtra, UP',
      materials: 'Sheesham or mango wood shell, leather heads, rope tension',
      description:
          'India’s beloved two-headed hand drum uniting weddings, harvest fairs, devotional bhajans, and high-octane folk dances across the subcontinent.',
      playingTechnique:
          'The larger bass head creates warm pitch slides while the smaller treble head delivers crisp rhythmic phrasing using fingertips and palm edges.',
      traditionIds: ['bhangra', 'lavani', 'garba', 'baul', 'manganiyar'],
      pitchProfile: 0.42,
      resonanceProfile: 0.85,
      tempoRole: 0.98,
      portability: 0.78,
      accentColor: AppColors.marigold,
      icon: Icons.graphic_eq,
    ),
    FolkInstrument(
      id: 'dotara',
      name: 'Dotara',
      family: 'Plucked String',
      region: 'East',
      states: 'West Bengal, Assam, Tripura',
      materials: 'Jackfruit wood body, skin soundboard, four strings',
      description:
          'Despite its name meaning "two-stringed," the Dotara typically carries four strings carved with a peacock or swan head along its finial.',
      playingTechnique:
          'Strummed briskly with a horn or wooden plectrum to interlock lyrical melodies with rustic boatman and Baul songs.',
      traditionIds: ['baul', 'bihu'],
      pitchProfile: 0.68,
      resonanceProfile: 0.74,
      tempoRole: 0.70,
      portability: 0.86,
      accentColor: Color(0xFF6A4A2E),
      icon: Icons.queue_music,
    ),
    FolkInstrument(
      id: 'algoza',
      name: 'Algoza',
      family: 'Wind (Aerophone)',
      region: 'North',
      states: 'Punjab, Rajasthan, Sindh border',
      materials: 'Seasoned bamboo twin flutes, beeswax',
      description:
          'Paired wooden flutes blown together — one sustains a hypnotic golden drone while the second dances through agile folk ornamentation.',
      playingTechnique:
          'Master players use circular breathing so the melody never pauses, letting vibrant harvest tunes float endlessly across open fields.',
      traditionIds: ['bhangra', 'manganiyar'],
      pitchProfile: 0.88,
      resonanceProfile: 0.65,
      tempoRole: 0.62,
      portability: 0.98,
      accentColor: Color(0xFF34736B),
      icon: Icons.air,
    ),
    FolkInstrument(
      id: 'bansuri',
      name: 'Folk Bansuri',
      family: 'Wind (Aerophone)',
      region: 'Central',
      states: 'Pan-Indian (Assam to Gujarat)',
      materials: 'Hand-cured Assam bamboo',
      description:
          'An ancient keyless transverse flute steeped in pastoral mythology, capable of evoking monsoon breezes, longing ballads, and festival mirth.',
      playingTechnique:
          'Smooth lip-angle shifts and gliding finger rolls produce expressive microtones ("meend") characteristic of Indian regional scales.',
      traditionIds: ['bihu', 'garba', 'yakshagana', 'jagar'],
      pitchProfile: 0.90,
      resonanceProfile: 0.76,
      tempoRole: 0.48,
      portability: 0.97,
      accentColor: AppColors.peacockTeal,
      icon: Icons.waves,
    ),
    FolkInstrument(
      id: 'chenda',
      name: 'Chenda',
      family: 'Cylindrical Drum',
      region: 'South',
      states: 'Kerala, Coastal Karnataka',
      materials: 'Jackfruit wood cylinder, cowhide heads, bamboo sticks',
      description:
          'Famous for its commanding, thunderous call that cuts across temple courtyards and dusk-to-dawn Yakshagana dramas.',
      playingTechnique:
          'Suspended vertically across the shoulder and struck with slender curved sticks to build astonishing geometric rhythmic crescendos.',
      traditionIds: ['yakshagana', 'sopana', 'karagattam'],
      pitchProfile: 0.56,
      resonanceProfile: 0.96,
      tempoRole: 0.94,
      portability: 0.52,
      accentColor: AppColors.terracotta,
      icon: Icons.surround_sound,
    ),
    FolkInstrument(
      id: 'idakka',
      name: 'Idakka',
      family: 'Hourglass Drum',
      region: 'South',
      states: 'Kerala',
      materials: 'Sandalwood or jackfruit body, laced cords, woven tassels',
      description:
          'Regarded as a sacred melodic drum, the Idakka can actually trace full vocal ragas by varying cord tension while playing.',
      playingTechnique:
          'One hand squeezes the braided strap over the shoulder while the other taps delicately with a slim curved stick.',
      traditionIds: ['sopana'],
      pitchProfile: 0.74,
      resonanceProfile: 0.80,
      tempoRole: 0.66,
      portability: 0.84,
      accentColor: Color(0xFF5D2D7A),
      icon: Icons.hourglass_bottom,
    ),
    FolkInstrument(
      id: 'pung',
      name: 'Pung & Bihu Dhol',
      family: 'Barrel Drum',
      region: 'Northeast',
      states: 'Manipur & Assam',
      materials: 'Carved hollow wood, double leather heads',
      description:
          'Acrobatic barrel drums whose dancers leap and spin mid-beat, forming the rhythmic heartbeat of Northeast Indian celebrations.',
      playingTechnique:
          'Played horizontally with expressive hand slaps (Pung) or paired stick-and-palm patterns (Bihu Dhol) synchronized to dance footwork.',
      traditionIds: ['bihu'],
      pitchProfile: 0.50,
      resonanceProfile: 0.88,
      tempoRole: 0.95,
      portability: 0.66,
      accentColor: Color(0xFF28666E),
      icon: Icons.album,
    ),
    FolkInstrument(
      id: 'nagara',
      name: 'Nagara',
      family: 'Kettledrum Pair',
      region: 'East',
      states: 'Odisha, Jharkhand, Rajasthan',
      materials: 'Clay or riveted copper bowl, thick stretched hide',
      description:
          'A commanding open-air kettledrum historically sounded from hilltop forts and village squares to announce royal processions and spring dances.',
      playingTechnique:
          'Struck with sturdy curved wooden sticks in sweeping alternating rolls that resonate for miles across cool night air.',
      traditionIds: ['chhau', 'karagattam'],
      pitchProfile: 0.28,
      resonanceProfile: 0.99,
      tempoRole: 0.92,
      portability: 0.34,
      accentColor: AppColors.indigo,
      icon: Icons.radio_button_checked,
    ),
  ];

  static const List<FolkFestival> festivals = [
    FolkFestival(
      id: 'fest_navratri',
      name: 'Navratri Garba Nights',
      month: 'October',
      season: 'Autumn',
      state: 'Gujarat',
      region: 'West',
      theme: 'Devotion, Rhythm & Community',
      description:
          'Nine luminous nights celebrating feminine energy through spiraling circles of folk dance, mirror-work attire, and live percussion ensembles.',
      musicForms: ['Garba', 'Dandiya Raas', 'Sanedo'],
      rituals: ['Lighting the clay Garbo lamp', 'Concentric midnight circle dances', 'Aarti offerings at dawn'],
      accentColor: Color(0xFF6B2A7B),
      icon: Icons.brightness_7,
    ),
    FolkFestival(
      id: 'fest_bihu',
      name: 'Bohag (Rongali) Bihu',
      month: 'April',
      season: 'Spring',
      state: 'Assam',
      region: 'Northeast',
      theme: 'New Year & Spring Harvest',
      description:
          'Assam erupts in emerald silk, orchid garlands, and joyful Bihu songs welcoming rain, renewal, and shared village feasts.',
      musicForms: ['Bihu Geet', 'Husori Carols'],
      rituals: ['Weaving traditional Gamosa cloths', 'Husori courtyard blessings', 'Bamboo & horn-pipe recitals'],
      accentColor: AppColors.peacockTeal,
      icon: Icons.eco,
    ),
    FolkFestival(
      id: 'fest_hornbill',
      name: 'Hornbill Festival',
      month: 'December',
      season: 'Winter',
      state: 'Nagaland',
      region: 'Northeast',
      theme: 'Festival of Festivals',
      description:
          'Sixteen Naga tribes gather at Kisama Heritage Village to share ancestral polyphonic songs, log-drum thunder, weaving, and warrior dances.',
      musicForms: ['Naga Folk Choirs', 'Log Drum Ensembles'],
      rituals: ['Morung architectural exhibitions', 'Traditional spear dances', 'Evening bonfire ballads'],
      accentColor: Color(0xFF8B3A2F),
      icon: Icons.local_fire_department,
    ),
    FolkFestival(
      id: 'fest_pushkar',
      name: 'Pushkar & Desert Fair',
      month: 'November',
      season: 'Autumn',
      state: 'Rajasthan',
      region: 'West',
      theme: 'Trade, Twilight & Desert Music',
      description:
          'Beside sacred lakeside ghats and glowing dunes, Manganiyar and Kalbeliya performers fill lantern-lit camps with hypnotic ballads.',
      musicForms: ['Manganiyar', 'Maand', 'Kalbeliya'],
      rituals: ['Evening deepdan lake lamps', 'Open-air desert concerts', 'Turban & craft bazaars'],
      accentColor: Color(0xFF9C3D54),
      icon: Icons.nightlight_round,
    ),
    FolkFestival(
      id: 'fest_lohri',
      name: 'Lohri & Vaisakhi',
      month: 'January / April',
      season: 'Winter & Spring',
      state: 'Punjab',
      region: 'North',
      theme: 'Bonfires & Golden Harvest',
      description:
          'Communities circle roaring winter bonfires tossing sesame seeds and jaggery while singing joyful folk ballads celebrating warmth and abundance.',
      musicForms: ['Bhangra', 'Giddha', 'Boliyan'],
      rituals: ['Bonfire folk songs', 'Sharing revdi & peanuts', 'Harvest dhol processions'],
      accentColor: AppColors.marigold,
      icon: Icons.celebration,
    ),
    FolkFestival(
      id: 'fest_pongal',
      name: 'Pongal Folk Utsav',
      month: 'January',
      season: 'Winter',
      state: 'Tamil Nadu',
      region: 'South',
      theme: 'Gratitude to Sun & Earth',
      description:
          'Rice-flour kolams adorn every threshold as sweet pongal overflows in brass pots, accompanied by joyful Karagattam and Oyilattam dances.',
      musicForms: ['Karagattam', 'Kummi', 'Parai'],
      rituals: ['Morning kolam artwork', 'Boiling fresh harvest rice', 'Village folk dance processions'],
      accentColor: Color(0xFF9C6615),
      icon: Icons.wb_sunny,
    ),
    FolkFestival(
      id: 'fest_pooram',
      name: 'Thrissur Pooram',
      month: 'April / May',
      season: 'Summer',
      state: 'Kerala',
      region: 'South',
      theme: 'Percussion Symphonies',
      description:
          'Over 250 master percussionists unite in Panchavadyam and Chenda Melam symphonies, swaying silk parasols to hypnotic rising tempos.',
      musicForms: ['Chenda Melam', 'Panchavadyam', 'Sopana'],
      rituals: ['Ilanjithara Melam percussion circle', 'Kudamattam parasol exchange', 'Sacred dawn chants'],
      accentColor: Color(0xFF4F2B6E),
      icon: Icons.temple_hindu,
    ),
    FolkFestival(
      id: 'fest_chaitra',
      name: 'Chaitra Parva (Chhau)',
      month: 'April',
      season: 'Spring',
      state: 'Odisha & Jharkhand',
      region: 'East',
      theme: 'Masks, Spring & Renewal',
      description:
          'Celebrating the turn of the solar year, artisans unveil gleaming painted masks while dancers leap across torchlit village arenas.',
      musicForms: ['Chhau', 'Dhumsa & Nagara Suites'],
      rituals: ['Clay mask sculpting', 'Night-long Chhau performances', 'Spring river blessings'],
      accentColor: AppColors.indigo,
      icon: Icons.shield,
    ),
  ];

  static const List<CulturalStory> stories = [
    CulturalStory(
      id: 'story_baul',
      title: 'The Song That Needs No Temple',
      subtitle: 'How Bengal’s wandering Bauls turned dusty roads into philosophy',
      readMinutes: 4,
      region: 'East',
      era: '19th Century • Lalon Fakir Era',
      pullQuote: '“If the whole cosmos dwells inside this fragile clay vessel, why wander to distant stone walls?”',
      verseOriginal: 'Aami kothay pabo tare, amar moner manush je re...',
      verseTranslation: 'Where shall I find that one — the beloved living quietly inside my own heart?',
      paragraphs: [
        'For centuries, traveling Baul singers in saffron or patchwork robes walked between village fairs carrying only a gourd ektara and an iron ankle bell. Without books or rigid doctrines, they sang radical ideas of human equality long before modern slogans.',
        'At the heart of every Baul verse lies the idea of the "Moner Manush" — the inner spirit shared by everyone regardless of caste or creed. Their songs gently tease pride and celebrate curiosity, compassion, and humor.',
        'Today, gatherings such as the Kenduli Mela draw listeners from around the world who sit on straw mats under winter stars, absorbing melodies that feel simultaneously ancient and startlingly fresh.',
      ],
      relatedTraditionId: 'baul',
      accentColor: Color(0xFF7B3E1E),
      icon: Icons.auto_stories,
    ),
    CulturalStory(
      id: 'story_thar',
      title: 'Keepers of the Singing Desert',
      subtitle: 'Memory, genealogy, and the velvet voice of the kamaicha',
      readMinutes: 5,
      region: 'West',
      era: '14th–21st Century • Thar Heritage',
      pullQuote: '“In a land where water is scarce, melody becomes the river that carries memory forward.”',
      verseOriginal: 'Mhari ghoomar che nakhrali e maa...',
      verseTranslation: 'Oh mother, our spinning desert dance carries grace stitched in every fold of silk.',
      paragraphs: [
        'Before printed archives reached western Rajasthan, Manganiyar and Langa musicians served as living libraries. Through crisp verse and improvised melodic ragas, they remembered rains, heroic journeys, marriages, and generations of families.',
        'Central to their sound is the kamaicha, carved from a single block of mango wood. Its fourteen sympathetic strings shimmer like desert heat, giving even a quiet midnight ballad breathtaking warmth.',
        'Passing tunes through pure listening ("guru-shishya"), young children absorb subtle microtones as naturally as learning their first spoken words.',
      ],
      relatedTraditionId: 'manganiyar',
      accentColor: Color(0xFF9C3D54),
      icon: Icons.wb_twilight,
    ),
    CulturalStory(
      id: 'story_garba',
      title: 'Why the Garba Turns in a Circle',
      subtitle: 'A single glowing lamp and nine nights of cosmic geometry',
      readMinutes: 3,
      region: 'West',
      era: 'Living Tradition • Gujarat',
      pullQuote: '“Every clap marks a heartbeat; every orbit returns us to the light at the center.”',
      verseOriginal: 'Aavo mari behno, garbo ramva jaaiye...',
      verseTranslation: 'Come, my sisters, let us join the luminous circle tonight.',
      paragraphs: [
        'The word Garba comes from "garbha deep" — a lamp glowing inside a perforated earthen pot. As dancers glide around it in concentric rings, rays of light speckle the courtyard like rotating constellations.',
        'Unlike stage performances meant for passive viewing, Garba dissolves the boundary between artist and audience. Beginners step into the outer ring beside elders, discovering the shared rhythm through laughter and repetition.',
        'From hand-embroidered chaniya cholis to shimmering glass mirrors, visual craft and living rhythm become inseparable during Navratri.',
      ],
      relatedTraditionId: 'garba',
      accentColor: Color(0xFF6B2A7B),
      icon: Icons.brightness_7,
    ),
    CulturalStory(
      id: 'story_pandavani',
      title: 'One Tambura, A Thousand Voices',
      subtitle: 'How grassroots storytellers command an entire epic arena',
      readMinutes: 4,
      region: 'Central',
      era: 'Oral Tradition • Chhattisgarh',
      pullQuote: '“When the storyteller lifts her tambura, the village square becomes a golden palace.”',
      verseOriginal: 'Katha sunat jag jaage, ras barse re...',
      verseTranslation: 'When the story wakes the night, delight falls like gentle rain.',
      paragraphs: [
        'Sitting cross-legged or rising suddenly to her feet, a Pandavani narrator needs no backdrop or costume changes. A single wooden tambura transforms seamlessly into a chariot, a sword, a flute, or a proud royal crown.',
        'Supported softly by backing musicians who echo refrains with timely "Haan ji!" responses, the performance feels like a joyful dialogue with the audience rather than a lecture.',
        'Women artists have carried this once-exclusive storytelling space across India and international festivals, proving that folk heritage thrives when voices remain fearless.',
      ],
      relatedTraditionId: 'pandavani',
      accentColor: Color(0xFF5D3A82),
      icon: Icons.record_voice_over,
    ),
  ];

  static const List<TalaCycle> talas = [
    TalaCycle(
      id: 'keherwa',
      name: 'Keherwa',
      beatsCount: 8,
      division: '4 + 4',
      defaultBpm: 108,
      usage: 'Bhangra, Qawwali, Manganiyar, Garba',
      description:
          'India’s most exuberant 8-beat folk groove — instantly danceable, swinging gently between resonant bass ("Dha") and airy open claps ("Na").',
      beats: [
        TalaBeat(number: 1, bol: 'Dha', isSam: true, isTali: true),
        TalaBeat(number: 2, bol: 'Ge'),
        TalaBeat(number: 3, bol: 'Na'),
        TalaBeat(number: 4, bol: 'Ti'),
        TalaBeat(number: 5, bol: 'Na', isKhali: true),
        TalaBeat(number: 6, bol: 'Ka'),
        TalaBeat(number: 7, bol: 'Dhi'),
        TalaBeat(number: 8, bol: 'Na'),
      ],
    ),
    TalaCycle(
      id: 'dadra',
      name: 'Dadra',
      beatsCount: 6,
      division: '3 + 3',
      defaultBpm: 96,
      usage: 'Baul Sangeet, Pahadi Songs, Thumri',
      description:
          'A lilting 6-beat waltz-like pulse ideal for boatman melodies, wistful ballads, and devotional evening songs.',
      beats: [
        TalaBeat(number: 1, bol: 'Dha', isSam: true, isTali: true),
        TalaBeat(number: 2, bol: 'Dhi'),
        TalaBeat(number: 3, bol: 'Na'),
        TalaBeat(number: 4, bol: 'Dha', isKhali: true),
        TalaBeat(number: 5, bol: 'Tu'),
        TalaBeat(number: 6, bol: 'Na'),
      ],
    ),
    TalaCycle(
      id: 'rupak',
      name: 'Rupak',
      beatsCount: 7,
      division: '3 + 2 + 2',
      defaultBpm: 88,
      usage: 'Rajasthani Ballads, Ghazal, Devotional Folk',
      description:
          'A graceful asymmetric 7-beat cycle famous for beginning uniquely on the wave ("Khali") rather than a heavy bass strike.',
      beats: [
        TalaBeat(number: 1, bol: 'Tin', isSam: true, isKhali: true),
        TalaBeat(number: 2, bol: 'Tin'),
        TalaBeat(number: 3, bol: 'Na'),
        TalaBeat(number: 4, bol: 'Dhin', isTali: true),
        TalaBeat(number: 5, bol: 'Na'),
        TalaBeat(number: 6, bol: 'Dhin', isTali: true),
        TalaBeat(number: 7, bol: 'Na'),
      ],
    ),
    TalaCycle(
      id: 'teentaal',
      name: 'Teentaal',
      beatsCount: 16,
      division: '4 + 4 + 4 + 4',
      defaultBpm: 112,
      usage: 'Classical-Folk Fusion, Semi-classical Dance',
      description:
          'The regal 16-beat framework uniting symmetry, improvisation, and dramatic returns to beat 1 ("Sam").',
      beats: [
        TalaBeat(number: 1, bol: 'Dha', isSam: true, isTali: true),
        TalaBeat(number: 2, bol: 'Dhin'),
        TalaBeat(number: 3, bol: 'Dhin'),
        TalaBeat(number: 4, bol: 'Dha'),
        TalaBeat(number: 5, bol: 'Dha', isTali: true),
        TalaBeat(number: 6, bol: 'Dhin'),
        TalaBeat(number: 7, bol: 'Dhin'),
        TalaBeat(number: 8, bol: 'Dha'),
        TalaBeat(number: 9, bol: 'Dha', isKhali: true),
        TalaBeat(number: 10, bol: 'Tin'),
        TalaBeat(number: 11, bol: 'Tin'),
        TalaBeat(number: 12, bol: 'Ta'),
        TalaBeat(number: 13, bol: 'Ta', isTali: true),
        TalaBeat(number: 14, bol: 'Dhin'),
        TalaBeat(number: 15, bol: 'Dhin'),
        TalaBeat(number: 16, bol: 'Dha'),
      ],
    ),
  ];

  static const List<QuizQuestion> quizQuestions = [
    QuizQuestion(
      id: 'q1',
      question: 'Which single-string gourd instrument is iconic to Bengal’s wandering Baul minstrels?',
      options: ['Sarod', 'Ektara', 'Mridangam', 'Santoor'],
      correctIndex: 1,
      explanation:
          'The Ektara ("one string") provides the resonant drone and rhythmic pulse of Baul mystic songs.',
      regionTag: 'East',
    ),
    QuizQuestion(
      id: 'q2',
      question: 'What does the earthen "Garbo" pot with a glowing lamp represent in Gujarati Garba?',
      options: ['Harvest grain', 'Cosmic life & light', 'Royal crown', 'Ocean waves'],
      correctIndex: 1,
      explanation:
          'Garba derives from "garbha deep," symbolizing creative energy and light at the center of the universe.',
      regionTag: 'West',
    ),
    QuizQuestion(
      id: 'q3',
      question: 'Which Rajasthani bowed fiddle is celebrated for its velvety voice among Manganiyar musicians?',
      options: ['Kamaicha', 'Nadaswaram', 'Pung', 'Chenda'],
      correctIndex: 0,
      explanation:
          'Carved from mango wood with 14 sympathetic strings, the Kamaicha is the signature voice of the Thar desert.',
      regionTag: 'West',
    ),
    QuizQuestion(
      id: 'q4',
      question: 'Which rhythmic cycle uniquely comprises 7 beats divided as 3 + 2 + 2?',
      options: ['Keherwa', 'Dadra', 'Rupak', 'Teentaal'],
      correctIndex: 2,
      explanation:
          'Rupak Tala flows in an asymmetric 7-beat pattern (Tin Tin Na | Dhin Na | Dhin Na).',
      regionTag: 'Pan-India',
    ),
    QuizQuestion(
      id: 'q5',
      question: 'In which state is the springtime festival Bohag (Rongali) Bihu celebrated?',
      options: ['Kerala', 'Assam', 'Gujarat', 'Uttarakhand'],
      correctIndex: 1,
      explanation:
          'Bohag Bihu marks the Assamese New Year in April with orchids, pepa horns, and exuberant Bihu dance.',
      regionTag: 'Northeast',
    ),
    QuizQuestion(
      id: 'q6',
      question: 'Which storytelling tradition from Chhattisgarh brings the Mahabharata to life using a single tambura?',
      options: ['Lavani', 'Pandavani', 'Yakshagana', 'Chhau'],
      correctIndex: 1,
      explanation:
          'Pandavani narrators use a ribboned tambura as a theatrical prop while singing and acting epic scenes.',
      regionTag: 'Central',
    ),
    QuizQuestion(
      id: 'q7',
      question: 'Which sacred hourglass drum from Kerala can trace melodic ragas through cord tension?',
      options: ['Idakka', 'Nagara', 'Dholak', 'Algoza'],
      correctIndex: 0,
      explanation:
          'The Idakka accompanies Sopana Sangeetham beside temple steps and produces lyrical pitch bends.',
      regionTag: 'South',
    ),
    QuizQuestion(
      id: 'q8',
      question: 'How many beats make up the lively folk groove known as Keherwa Tala?',
      options: ['6 beats', '7 beats', '8 beats', '12 beats'],
      correctIndex: 2,
      explanation:
          'Keherwa spans 8 beats (4 + 4), driving Bhangra, Garba, Qawwali, and countless regional songs.',
      regionTag: 'North',
    ),
    QuizQuestion(
      id: 'q9',
      question: 'Which dance tradition uses elaborate clay masks and martial leaps across Eastern India?',
      options: ['Giddha', 'Chhau', 'Bihu', 'Sopana'],
      correctIndex: 1,
      explanation:
          'Chhau (Purulia, Seraikela, and Mayurbhanj) blends acrobatics, myth, and mask craftsmanship.',
      regionTag: 'East',
    ),
    QuizQuestion(
      id: 'q10',
      question: 'What is the twin-flute folk wind instrument blown with circular breathing in Punjab & Rajasthan?',
      options: ['Algoza', 'Dotara', 'Ektara', 'Khartal'],
      correctIndex: 0,
      explanation:
          'The Algoza pairs two bamboo flutes — one holds a continuous drone while the other plays nimble melodies.',
      regionTag: 'North',
    ),
  ];

  static const List<FolkCategory> categories = [
    FolkCategory(
      id: 'cat_devotional',
      label: 'Devotional',
      subtitle: 'Baul, Sopana & Jagar',
      moodKey: 'Devotional',
      accentColor: Color(0xFF4A1E6B),
      icon: Icons.self_improvement,
      imagePath: 'assets/images/sopana_kerala.jpg',
    ),
    FolkCategory(
      id: 'cat_harvest',
      label: 'Harvest & Joy',
      subtitle: 'Bhangra, Bihu & Giddha',
      moodKey: 'Harvest',
      accentColor: Color(0xFFD97D2E),
      icon: Icons.eco,
      imagePath: 'assets/images/bhangra_punjab.jpg',
    ),
    FolkCategory(
      id: 'cat_celebration',
      label: 'Celebration',
      subtitle: 'Garba, Dandiya & Karaga',
      moodKey: 'Celebration',
      accentColor: Color(0xFF6B2A7B),
      icon: Icons.celebration,
      imagePath: 'assets/images/garba_gujarat.jpg',
    ),
    FolkCategory(
      id: 'cat_ballads',
      label: 'Love & Ballads',
      subtitle: 'Manganiyar & Maand',
      moodKey: 'Love & Ballads',
      accentColor: Color(0xFF9C3D54),
      icon: Icons.music_note_rounded,
      imagePath: 'assets/images/rajasthani_folk.jpg',
    ),
    FolkCategory(
      id: 'cat_storytelling',
      label: 'Storytelling',
      subtitle: 'Pandavani & Lavani',
      moodKey: 'Storytelling',
      accentColor: Color(0xFF7B3E1E),
      icon: Icons.record_voice_over,
      imagePath: 'assets/images/baul_bengal.jpg',
    ),
    FolkCategory(
      id: 'cat_martial',
      label: 'Martial & Dance',
      subtitle: 'Chhau & Yakshagana',
      moodKey: 'Martial',
      accentColor: Color(0xFF313572),
      icon: Icons.shield_outlined,
      imagePath: 'assets/images/bihu_assam.jpg',
    ),
  ];

  static const List<PopularState> popularStates = [
    PopularState(
      name: 'Rajasthan',
      region: 'West',
      tagline: 'Desert twilight ballads',
      signatureForms: 'Manganiyar • Maand • Kamaicha',
      imagePath: 'assets/images/rajasthani_folk.jpg',
      accentColor: Color(0xFF9C3D54),
    ),
    PopularState(
      name: 'Punjab',
      region: 'North',
      tagline: 'Golden harvest rhythm',
      signatureForms: 'Bhangra • Giddha • Dhol',
      imagePath: 'assets/images/bhangra_punjab.jpg',
      accentColor: Color(0xFFD97D2E),
    ),
    PopularState(
      name: 'Gujarat',
      region: 'West',
      tagline: 'Nine luminous nights',
      signatureForms: 'Garba • Dandiya • Raas',
      imagePath: 'assets/images/garba_gujarat.jpg',
      accentColor: Color(0xFF6B2A7B),
    ),
    PopularState(
      name: 'West Bengal',
      region: 'East',
      tagline: 'Mystic river minstrels',
      signatureForms: 'Baul • Bhatiali • Ektara',
      imagePath: 'assets/images/baul_bengal.jpg',
      accentColor: Color(0xFF7B3E1E),
    ),
    PopularState(
      name: 'Assam',
      region: 'Northeast',
      tagline: 'Spring songs of the valley',
      signatureForms: 'Bihu Geet • Pepa • Dhol',
      imagePath: 'assets/images/bihu_assam.jpg',
      accentColor: Color(0xFF236E73),
    ),
    PopularState(
      name: 'Kerala',
      region: 'South',
      tagline: 'Dawn temple hymns',
      signatureForms: 'Sopana • Idakka • Chenda',
      imagePath: 'assets/images/sopana_kerala.jpg',
      accentColor: Color(0xFF4F2B6E),
    ),
  ];

  static const List<FeaturedArtist> featuredArtists = [
    FeaturedArtist(
      id: 'art_manganiyar',
      name: 'Jaisalmer Ensemble',
      role: 'Desert Vocal & Kamaicha',
      state: 'Rajasthan',
      traditionName: 'Manganiyar',
      bio:
          'Third-generation desert storytellers keeping centuries of Marwari Maand ballads, Sufi verse, and soaring kamaicha improvisations alive beneath Thar stars.',
      signatureInstrument: 'Kamaicha & Khartal',
      featuredTrackId: 'tr_kesariya',
      imagePath: 'assets/images/rajasthani_folk.jpg',
      accentColor: Color(0xFF9C3D54),
      icon: Icons.music_note,
    ),
    FeaturedArtist(
      id: 'art_baul',
      name: 'Lalon Pathik Collective',
      role: 'Baul Mystic & Ektara',
      state: 'West Bengal',
      traditionName: 'Baul Sangeet',
      bio:
          'Wandering singers inspired by the philosophy of Lalon Fakir, weaving luminous Bengali poetry around the pulsing single-string gourd ektara.',
      signatureInstrument: 'Ektara & Dotara',
      featuredTrackId: 'tr_moner',
      imagePath: 'assets/images/baul_bengal.jpg',
      accentColor: Color(0xFF7B3E1E),
      icon: Icons.self_improvement,
    ),
    FeaturedArtist(
      id: 'art_punjab',
      name: 'Doaba Harvest Circle',
      role: 'Master Dhol & Bhangra',
      state: 'Punjab',
      traditionName: 'Bhangra & Giddha',
      bio:
          'Vibrant agrarian percussionists uniting double-headed dhol swings, energetic boliyan couplets, and circular harvest choreography from Majha and Doaba.',
      signatureInstrument: 'Dhol & Algoza',
      featuredTrackId: 'tr_vaisakhi',
      imagePath: 'assets/images/bhangra_punjab.jpg',
      accentColor: Color(0xFFD97D2E),
      icon: Icons.celebration,
    ),
    FeaturedArtist(
      id: 'art_gujarat',
      name: 'Saurashtra Circle',
      role: 'Navratri Garba Chorus',
      state: 'Gujarat',
      traditionName: 'Garba & Dandiya',
      bio:
          'Renowned festival vocalists guiding thousands of dancers in spiraling concentric orbits around the glowing earthen Garbo lamp across Gujarat.',
      signatureInstrument: 'Dholak & Manjira',
      featuredTrackId: 'tr_rangilo',
      imagePath: 'assets/images/garba_gujarat.jpg',
      accentColor: Color(0xFF6B2A7B),
      icon: Icons.brightness_7,
    ),
    FeaturedArtist(
      id: 'art_assam',
      name: 'Jorhat Spring Troupe',
      role: 'Bihu Dhol & Flute',
      state: 'Assam',
      traditionName: 'Bihu Geet',
      bio:
          'Youth ensembles celebrating the flowering orchids of Bohag with brisk barrel-drum syncopations, bamboo flutes, and lilting Assamese duets.',
      signatureInstrument: 'Bihu Dhol & Bansuri',
      featuredTrackId: 'tr_bihu_breeze',
      imagePath: 'assets/images/bihu_assam.jpg',
      accentColor: Color(0xFF236E73),
      icon: Icons.eco,
    ),
    FeaturedArtist(
      id: 'art_kerala',
      name: 'Thrissur Marar Guild',
      role: 'Sopana & Idakka Master',
      state: 'Kerala',
      traditionName: 'Sopana Sangeetham',
      bio:
          'Temple musicians carrying an unbroken lineage of dawn sanctuary melodies shaped by the lyrical pitch bends of the curved hourglass idakka.',
      signatureInstrument: 'Idakka & Chenda',
      featuredTrackId: 'tr_sopana_dawn',
      imagePath: 'assets/images/sopana_kerala.jpg',
      accentColor: Color(0xFF4F2B6E),
      icon: Icons.temple_hindu,
    ),
  ];

  static const List<PerformanceMoment> performanceMoments = [
    PerformanceMoment(
      id: 'pm_desert',
      title: 'Twilight Recital on the Dunes',
      location: 'Jaisalmer, Rajasthan',
      tag: 'LIVE • MANGANIYAR',
      caption: 'Lantern-lit desert strings echoing across golden sand as evening settles into royal indigo.',
      imagePath: 'assets/images/rajasthani_folk.jpg',
      accentColor: Color(0xFF9C3D54),
    ),
    PerformanceMoment(
      id: 'pm_garba',
      title: 'Orbiting the Sacred Lamp',
      location: 'Ahmedabad, Gujarat',
      tag: 'FESTIVAL • NAVRATRI',
      caption: 'Hundreds whirl in synchronized three-clap rhythms beneath glowing sandstone arches.',
      imagePath: 'assets/images/garba_gujarat.jpg',
      accentColor: Color(0xFF6B2A7B),
    ),
    PerformanceMoment(
      id: 'pm_bhangra',
      title: 'Golden Hour Dhol Circle',
      location: 'Amritsar, Punjab',
      tag: 'HARVEST • VAISAKHI',
      caption: 'Thunderous wooden dhols and jubilant leaps herald the ripening wheat fields.',
      imagePath: 'assets/images/bhangra_punjab.jpg',
      accentColor: Color(0xFFD97D2E),
    ),
    PerformanceMoment(
      id: 'pm_sopana',
      title: 'Dawn Hymns on Stone Steps',
      location: 'Thrissur, Kerala',
      tag: 'SANCTUARY • SOPANA',
      caption: 'Brass oil lamps shimmer as gentle idakka tones open the quiet temple morning.',
      imagePath: 'assets/images/sopana_kerala.jpg',
      accentColor: Color(0xFF4F2B6E),
    ),
    PerformanceMoment(
      id: 'pm_baul',
      title: 'Song of the Red Earth Road',
      location: 'Birbhum, West Bengal',
      tag: 'ACOUSTIC • BAUL',
      caption: 'A solitary gourd ektara carries timeless verses of inner joy beneath warm banyan shade.',
      imagePath: 'assets/images/baul_bengal.jpg',
      accentColor: Color(0xFF7B3E1E),
    ),
    PerformanceMoment(
      id: 'pm_bihu',
      title: 'Spring Rhythm of Brahmaputra',
      location: 'Jorhat, Assam',
      tag: 'SPRING • BOHAG BIHU',
      caption: 'Ivory Muga silk and joyful bamboo melodies greet the new Assamese year.',
      imagePath: 'assets/images/bihu_assam.jpg',
      accentColor: Color(0xFF236E73),
    ),
  ];

  // Lookup helpers
  static FolkTradition? traditionById(String id) {
    for (final item in traditions) {
      if (item.id == id) return item;
    }
    return null;
  }

  static FolkTrack? trackById(String id) {
    for (final item in tracks) {
      if (item.id == id) return item;
    }
    return null;
  }

  static FolkInstrument? instrumentById(String id) {
    for (final item in instruments) {
      if (item.id == id) return item;
    }
    return null;
  }

  static List<FolkTrack> tracksForTradition(String traditionId) {
    return tracks.where((t) => t.traditionId == traditionId).toList();
  }

  static List<FolkInstrument> instrumentsForTradition(FolkTradition tradition) {
    return tradition.instrumentIds
        .map(instrumentById)
        .whereType<FolkInstrument>()
        .toList();
  }

  static List<FolkTradition> traditionsForInstrument(FolkInstrument instrument) {
    return instrument.traditionIds
        .map(traditionById)
        .whereType<FolkTradition>()
        .toList();
  }
}
