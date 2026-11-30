import '../models/location_text_model.dart';
import '../models/mission_model.dart';
import '../models/source_model.dart';
import 'phase11_sources.dart';

// AANPASBARE PWS-INHOUD — fase 11.2/11.3.
// Alle nieuwe inhoud is concept. Geen van deze gegevens activeert een route.
// MS03/MS04 en MS05 zijn digitale dossiers zolang fysieke gegevens ontbreken.
// Afronding registreert procesvoortgang, geen aangetoonde beheersing.

class Phase11Dossier {
  const Phase11Dossier({
    required this.teaser,
    required this.shortDescription,
    required this.historyText,
  });

  final String teaser;
  final String shortDescription;
  final String historyText;

  LocationText toText() => LocationText(
    teaser: teaser,
    shortDescription: shortDescription,
    historyText: historyText,
  );
}

const phase11IntroA =
    'In 1944 was Nederland bezet door nazi-Duitsland. De Tweede Wereldoorlog '
    'was nog bezig. De geallieerden wilden bezette gebieden bevrijden en de '
    'oorlog beëindigen. In september begon Operatie Market Garden.\n\n'
    'Market was de luchtlanding: militairen moesten belangrijke bruggen '
    'innemen. Garden was de opmars van het grondleger. Via de bruggen wilden '
    'de geallieerden over de Rijn doorstoten. Beide onderdelen hadden elkaar '
    'nodig. Bij Arnhem kwam het grondleger niet op tijd. De gewenste '
    'doorbraak lukte niet.\n\n'
    'Voor inwoners stopten de gevolgen toen niet. Ook in het dorp Renkum '
    'moesten gezinnen schuilen en hun huis verlaten. Later volgden terugkeer '
    'en herstel. Gebouwen, '
    'verhalen en herdenkingsplaatsen helpen ons die geschiedenis te '
    'onderzoeken en te herinneren.';

const phase11IntroB =
    'Market Garden vond in september 1944 plaats tijdens de Tweede '
    'Wereldoorlog, toen Nederland door nazi-Duitsland was bezet. De operatie '
    'maakte deel uit van de geallieerde opmars in West-Europa. Het doel was '
    'belangrijke rivierovergangen te veroveren en over de Rijn door te stoten, '
    'in de hoop de oorlog sneller te beëindigen.\n\n'
    'Market was het luchtlandingsonderdeel; Garden de opmars over land. '
    'De onderdelen waren afhankelijk van elkaar. Landingen op afstand van '
    'de Arnhemse brug en problemen met aanvoer en versterking bemoeilijkten '
    'de operatie. De gewenste doorbraak over de Rijn lukte niet.\n\n'
    'Ook inwoners van het dorp Renkum kregen te maken met '
    'oorlogsomstandigheden en evacuatie. '
    'Terugkeer en herstel kwamen later. Tijdens de missies verbind je '
    'historische gebeurtenissen met plaatsen, persoonlijke herinneringen '
    'en herdenkingscultuur. Vraag telkens wat een bron wel en niet kan '
    'onderbouwen. Een afgeronde opdracht is geen bewijs dat je alles beheerst.';

const _churchContextA =
    'De Oude Kerk bestond al lang vóór de Tweede Wereldoorlog. Tijdens de '
    'gebeurtenissen van 1944 en de daaropvolgende evacuatietijd raakte de '
    'kerk zwaar beschadigd. Na de oorlog werd het gebouw hersteld.';

const _churchContextB =
    'De huidige Oude Kerk is niet precies hetzelfde als vóór de oorlog. '
    'In 1944 en de evacuatietijd ontstond zware schade; na de oorlog '
    'volgde herstel. Herstel en andere veranderingen maken deel uit van '
    'de langere geschiedenis. Een waarneming in het heden moet daarom '
    'worden gecombineerd met historische informatie.';

const _riverContext =
    'De Nederrijn is een natuurlijke grens in het landschap. Rivieren '
    'beïnvloeden hoe mensen zich kunnen verplaatsen. Bij Operatie Market '
    'Garden in 1944 speelden rivierovergangen een belangrijke rol. '
    'Tegenwoordig verbindt een veer Driel met de omgeving van Oosterbeek.';

const _dreyeroordContext =
    'Op deze plek stond vroeger Hotel Dreyeroord. In september 1944 '
    'speelde het hotel een rol bij de gevechten. Het oorspronkelijke hotel '
    'bestaat niet meer. Volgens het aangeleverde inhoudspakket heeft de '
    'locatie nu een woonzorgfunctie; dit huidige gebruik moet nog worden '
    'gecontroleerd. Een monument houdt de herinnering aan de historische '
    'betekenis van het hotel zichtbaar.';

const _civilianContextA =
    'Het oorlogsmonument in Oosterbeek herinnert aan inwoners die tijdens '
    'de Duitse bezetting door oorlogshandelingen omkwamen. In de gemeente '
    'Renkum moesten gezinnen ook schuilen en later hun huis verlaten. '
    'Evacuatie betekent dat mensen een gevaarlijke omgeving moeten verlaten. '
    'Het monument herdenkt een bredere periode dan alleen Market Garden.';

const _civilianContextB =
    'Gerard van der Schouw beschreef in 2001 zijn herinneringen aan '
    'september 1944 in het dorp Renkum. Hij vertelt dat gezinnen bescherming '
    'zochten en later moesten evacueren. Het oorlogsmonument in Oosterbeek '
    'heeft een bredere herdenkingsfunctie: het betreft burgers die tijdens '
    'de bezettingsjaren omkwamen. Het verhaal uit het dorp Renkum beschrijft '
    'niet dit specifieke monument en vertegenwoordigt niet alle inwoners.';

const _cemeteryContextA =
    'Op de Airborne Begraafplaats worden geallieerde militairen herdacht. '
    'In 1945 ontstond het idee om kinderen bloemen op graven te laten leggen. '
    'Zo kunnen jongeren deelnemen aan het herdenken van de oorlog. '
    'Herdenken kan voor mensen verschillende betekenissen hebben.';

const _cemeteryContextB =
    'De Airborne Begraafplaats heeft een historische en een hedendaagse '
    'betekenis. Het in 1945 ontstane idee van de bloemenlegging door '
    'kinderen is een voorbeeld van het doorgeven van oorlogsherinnering '
    'tussen generaties. Dat betekent niet dat de traditie zonder '
    'onderbreking is uitgevoerd. De betekenis van een herdenking kan '
    'voor verschillende mensen verschillen.';

const phase11DossiersA = <String, Phase11Dossier>{
  'oude_kerk': Phase11Dossier(
    teaser: 'Een ouder gebouw, oorlogsschade en herstel: wat kwam eerst?',
    shortDescription: 'De oorlog veranderde ook het lokale erfgoed.',
    historyText: _churchContextA,
  ),
  'oorlogsmonument_oosterbeek': Phase11Dossier(
    teaser: 'Een digitaal dossier over gevolgen van oorlog voor inwoners.',
    shortDescription:
        'Het monument herdenkt burgers uit de bezettingsjaren; '
        'het verhaal uit Renkum heeft een eigen context.',
    historyText: _civilianContextA,
  ),
  'cemetery': Phase11Dossier(
    teaser: 'Waarom blijven ook nieuwe generaties herdenken?',
    shortDescription: 'Een rustige opdracht over herinnering en respect.',
    historyText: _cemeteryContextA,
  ),
};

const phase11DossiersB = <String, Phase11Dossier>{
  'oude_kerk': Phase11Dossier(
    teaser: 'Wat kun je wel en niet afleiden uit een hersteld gebouw?',
    shortDescription: 'Vergelijk een huidige waarneming met broninformatie.',
    historyText: _churchContextB,
  ),
  'drielse_veer': Phase11Dossier(
    teaser: 'Digitaal en voorwaardelijk: landschap beïnvloedt verbindingen.',
    shortDescription: 'Rivierovergangen verbinden geschiedenis en landschap.',
    historyText: _riverContext,
  ),
  'dreyeroord': Phase11Dossier(
    teaser: 'Digitaal en voorwaardelijk: herinnering aan een verdwenen hotel.',
    shortDescription: 'Een monument en een oud gebouw zijn niet hetzelfde.',
    historyText: _dreyeroordContext,
  ),
  'oorlogsmonument_oosterbeek': Phase11Dossier(
    teaser: 'Vergelijk een persoonlijke herinnering met burgerherdenking.',
    shortDescription: 'Eén ervaring is waardevol, maar niet ieders verhaal.',
    historyText: _civilianContextB,
  ),
  'cemetery': Phase11Dossier(
    teaser: 'Onderzoek hoe herinnering tussen generaties wordt doorgegeven.',
    shortDescription: 'Geschiedenis, herdenken en betekenis in het heden.',
    historyText: _cemeteryContextB,
  ),
};

const phase11MissionsA = <String, Mission>{
  'oude_kerk': Mission(
    id: 'phase11_ms02_a',
    designId: 'MS02',
    clueId: 'clue_perimeter',
    contentStatus: MissionContentStatus.concept,
    title: 'Oude Kerk: een gebouw met een geschiedenis',
    intro: _churchContextA,
    tone: MissionTone.respectful,
    learningGoalIds: ['L04', 'L10'],
    learningGoals: [
      'Ik kan de kerk vóór de oorlog, de oorlogsschade en het herstel '
          'in de juiste volgorde plaatsen.',
      'Ik kan uitleggen hoe de Oude Kerk met 1944 verbonden is.',
    ],
    requirementIds: ['E01', 'E02', 'E03', 'E04', 'E05', 'E07', 'E08', 'E13'],
    sources: phase11SourcesMs02,
    observationInstruction:
        'Bekijk de buitenzijde alleen bij veilige stilstand op een '
        'goedgekeurde plek. Respecteer kerkgebruik. Gebruik een ongeschikte '
        'stop niet; bespreek een alternatief met de begeleider.',
    keyInsight: 'De oorlog veranderde ook het lokale erfgoed.',
    completionText:
        'De volgordeopdracht is afgerond. Bespreek wat vóór, tijdens en '
        'na de oorlog gebeurde.',
    tasks: [
      MissionTask(
        id: 'ms02_a_order',
        type: MissionType.ordering,
        prompt: 'Zet deze drie stappen in de juiste volgorde.',
        items: [
          'De kerk bestaat al.',
          'Oorlogsschade.',
          'Herstel na de oorlog.',
        ],
        hints: ['Wat was er al vóór 1944?'],
        wrongFeedback: 'Lees het dossier nog eens: wat gebeurde eerst?',
        explanation:
            'De kerk is ouder dan Market Garden. De oorlog veranderde '
            'het gebouw; na de oorlog volgde herstel.',
      ),
    ],
  ),
  'oorlogsmonument_oosterbeek': Mission(
    id: 'phase11_ms05_a',
    designId: 'MS05',
    contentStatus: MissionContentStatus.concept,
    title: 'Oorlogsmonument: het leven van inwoners',
    intro: _civilianContextA,
    tone: MissionTone.respectful,
    learningGoalIds: ['L06'],
    learningGoals: [
      'Ik kan uitleggen wat evacuatie voor inwoners betekende.',
      'Ik kan een gevolg van de oorlog voor gezinnen noemen.',
    ],
    requirementIds: ['E01', 'E03', 'E04', 'E05', 'E07', 'E08', 'E13'],
    sources: phase11SourcesMs05,
    observationInstruction:
        'Dit is voorlopig een digitaal dossier. Er zijn geen goedgekeurde '
        'coördinaten of fysieke stop vastgesteld. Maak geen foto\'s van '
        'bezoekers of bewoners.',
    keyInsight: 'Oorlog heeft ook langdurige gevolgen voor burgers.',
    completionText:
        'Het burgerdossier is afgerond. Neem rustig de tijd om het '
        'verschil tussen een herinnering en een monument te bespreken.',
    tasks: [
      MissionTask(
        id: 'ms05_a_evacuation',
        type: MissionType.multipleChoice,
        prompt: 'Wat betekent evacuatie?',
        options: [
          'Je woonplaats verlaten vanwege gevaar.',
          'Een museum openen.',
          'Een feest organiseren.',
        ],
        correctIndices: {0},
        hints: ['Denk aan veiligheid en tijdelijk ergens anders wonen.'],
        wrongFeedback: 'Lees de betekenis van evacuatie nog eens rustig.',
        explanation:
            'Door de oorlog konden mensen niet altijd veilig thuis '
            'blijven. De gevolgen duurden voor inwoners langer dan '
            'de operatie zelf.',
      ),
    ],
  ),
  'cemetery': Mission(
    id: 'phase11_ms06_a',
    designId: 'MS06',
    clueId: 'clue_remembrance',
    contentStatus: MissionContentStatus.concept,
    title: 'Airborne Begraafplaats: waarom herdenken wij?',
    intro: _cemeteryContextA,
    tone: MissionTone.respectful,
    learningGoalIds: ['L11'],
    learningGoals: [
      'Ik kan met een historisch voorbeeld uitleggen waarom mensen '
          'de oorlog blijven herdenken.',
    ],
    requirementIds: ['E01', 'E03', 'E04', 'E05', 'E07', 'E08', 'E13', 'E15'],
    sources: phase11SourcesMs06,
    observationInstruction:
        'Volg de regels van beheerder en begeleider. Gebruik alleen '
        'een goedgekeurde plek en sta veilig stil. Geen zoekrace, '
        'tijdslimiet, foto-opdracht of verplichte gegevens van graven.',
    keyInsight:
        'Ook nieuwe generaties kunnen betrokken zijn bij herinneringscultuur.',
    completionText:
        'Dank je voor de rustige aandacht. De opdracht is afgerond; '
        'jouw antwoord is niet automatisch inhoudelijk beoordeeld.',
    tasks: [
      MissionTask(
        id: 'ms06_a_remember',
        type: MissionType.reflection,
        prompt:
            'Waarom kunnen kinderen bloemen leggen bij een herdenking? '
            'Bespreek of denk rustig na.',
        hints: ['Denk aan herinnering en respect, niet aan een prijs.'],
        explanation:
            'Een mogelijk argument is dat kinderen mensen herinneren '
            'die in de oorlog zijn omgekomen en respect tonen. '
            'Herdenken helpt mensen stil te staan bij het verleden. '
            'Er bestaan verschillende manieren om dat te doen.',
      ),
    ],
  ),
};

const phase11MissionsB = <String, Mission>{
  'oude_kerk': Mission(
    id: 'phase11_ms02_b',
    designId: 'MS02',
    clueId: 'clue_perimeter',
    contentStatus: MissionContentStatus.concept,
    title: 'Oude Kerk: kijken is nog geen verklaring',
    intro: _churchContextB,
    tone: MissionTone.respectful,
    learningGoalIds: ['L07', 'L08', 'L10'],
    learningGoals: [
      'Ik kan informatie uit de beschreven kerkbron gebruiken '
          'om een conclusie over schade en herstel te onderbouwen.',
      'Ik kan een oorzaak en een gevolg onderscheiden en een grens '
          'van alleen waarnemen benoemen.',
    ],
    requirementIds: ['E01', 'E02', 'E03', 'E04', 'E05', 'E07', 'E08', 'E13'],
    sources: phase11SourcesMs02,
    observationInstruction:
        'Alleen veilige stilstand op een goedgekeurde plek buiten. '
        'Respecteer het huidige gebruik van de kerk; toegang is niet nodig.',
    keyInsight: 'Waarneming alleen is onvoldoende bewijs voor een historische verklaring.',
    completionText:
        'De bronopdracht is afgerond. De vrije uitleg vraagt nog om '
        'inhoudelijke bespreking met een ander of de begeleider.',
    tasks: [
      MissionTask(
        id: 'ms02_b_source',
        type: MissionType.multipleChoice,
        infoCards: [
          'Bronparafrase APP02/APP03: de Oude Kerk is veel ouder dan '
              'de oorlog. Tijdens 1944 en de evacuatietijd ontstond '
              'schade. Na de oorlog werd zij hersteld. Dit is een '
              'samenvatting, geen letterlijk broncitaat.',
        ],
        prompt:
            'Welke conclusie wordt het best door deze broninformatie '
            'en het huidige gebouw ondersteund?',
        options: [
          'De kerk is nooit veranderd.',
          'De kerk heeft oorlogsschade en herstel meegemaakt.',
          'Iedere zichtbare verandering komt uit 1944.',
        ],
        correctIndices: {1},
        hints: ['Het gebouw bestaat al eeuwen en is vaker veranderd.'],
        wrongFeedback:
            'Maak onderscheid tussen wat de bron vertelt en wat je '
            'alleen uit het huidige uiterlijk zou gokken.',
        explanation:
            'De bron ondersteunt schade en herstel. Zij geeft geen '
            'reden om iedere huidige verandering aan 1944 toe te schrijven.',
      ),
      MissionTask(
        id: 'ms02_b_explain',
        type: MissionType.reflection,
        prompt:
            'Waarom is de conclusie over iedere zichtbare verandering '
            'niet betrouwbaar? Noem ook één oorzaak en één gevolg uit '
            'het dossier.',
        hints: ['Oorlogshandelingen, schade en herstel zijn niet hetzelfde.'],
        explanation:
            'Een mogelijk argument: de oorlogshandelingen zijn een '
            'oorzaak van schade, en herstel veranderde later opnieuw '
            'het gebouw. Omdat de kerk al langer bestaat, heb je '
            'bronnen nodig om afzonderlijke veranderingen te dateren.',
      ),
    ],
  ),
  'drielse_veer': Mission(
    id: 'phase11_ms03_b',
    designId: 'MS03',
    clueId: 'clue_river',
    contentStatus: MissionContentStatus.concept,
    title: 'Drielse Veer: de invloed van het landschap',
    intro: _riverContext,
    learningGoalIds: ['L07', 'L10'],
    learningGoals: [
      'Ik kan verklaren hoe een rivier verbindingen beïnvloedt en '
          'dat verbinden met het belang van rivierovergangen in 1944.',
    ],
    requirementIds: ['E01', 'E03', 'E04', 'E05', 'E07', 'E08', 'E11', 'E12'],
    sources: phase11SourcesMs03,
    observationInstruction:
        'Voorlopig uitsluitend digitaal. Een latere fysieke stop mag '
        'alleen aan de Oosterbeekse kant na goedkeuring. Geen overtocht '
        'en geen opdracht bij waterkant of aanlegplaats. Bij ongeschikte '
        'omstandigheden blijft de opdracht digitaal op een geschikte plek.',
    keyInsight: 'Landschap en geschiedenis hangen samen.',
    completionText:
        'De landschapopdracht is afgerond. Dit registreert geen '
        'veerbezoek en verklaart geen fysieke stop veilig.',
    tasks: [
      MissionTask(
        id: 'ms03_b_river',
        type: MissionType.multipleChoice,
        prompt: 'Waarom kan een rivier invloed hebben op historische gebeurtenissen?',
        options: [
          'Een rivier heeft nooit invloed op vervoer.',
          'Een rivier kan verplaatsing en verbindingen beperken.',
          'Een rivier verandert de datum van een gebeurtenis.',
        ],
        correctIndices: {1},
        hints: ['Denk aan de verbinding tussen twee oevers.'],
        wrongFeedback:
            'Bekijk welke optie een echt verband tussen landschap '
            'en verplaatsing beschrijft.',
        explanation:
            'Geografische omstandigheden beïnvloeden verbindingen '
            'en bereikbaarheid. Daarom helpen geschiedenis en '
            'aardrijkskunde elkaar bij een verklaring.',
      ),
      MissionTask(
        id: 'ms03_b_cause_effect',
        type: MissionType.reflection,
        prompt:
            'Geef een algemeen voorbeeld van de invloed van landschap '
            'op dagelijks leven. Leg daarna met oorzaak en gevolg uit '
            'waarom rivierovergangen bij Market Garden belangrijk waren.',
        hints: [
          'Denk aan reizen tussen oevers en het doel uit de introductie.',
        ],
        explanation:
            'Bijvoorbeeld: een rivier kan een omweg nodig maken wanneer '
            'een verbinding ontbreekt. Bij Market Garden waren '
            'overgangen nodig voor de voorgenomen opmars. De rivier '
            'beïnvloedde dus welke verbindingen belangrijk waren. '
            'Andere onderbouwde voorbeelden zijn mogelijk.',
      ),
    ],
  ),
  'dreyeroord': Mission(
    id: 'phase11_ms04_b',
    designId: 'MS04',
    clueId: 'clue_white_house',
    contentStatus: MissionContentStatus.concept,
    title: 'Memorial Dreyeroord: veranderd, maar niet vergeten',
    intro: _dreyeroordContext,
    tone: MissionTone.respectful,
    learningGoalIds: ['L08', 'L10', 'L11'],
    learningGoals: [
      'Ik kan het monument onderscheiden van het vroegere hotel en '
          'de verbinding met de gebeurtenissen van 1944 uitleggen.',
      'Ik kan met broninformatie uitleggen hoe herinnering zichtbaar blijft.',
    ],
    requirementIds: ['E01', 'E03', 'E04', 'E05', 'E07', 'E08', 'E12', 'E13'],
    sources: phase11SourcesMs04,
    observationInstruction:
        'Voorlopig digitaal. Een eventuele latere observatie gebeurt '
        'uitsluitend vanuit een toegestane openbare stopplaats. '
        'Geen toegang tot zorgterrein en geen foto\'s van bewoners.',
    transitionNote:
        'De projectpagina B073 was bij de AI-controle niet bereikbaar. '
        'De actuele woonzorgfunctie en de fysieke stop moeten nog worden bevestigd.',
    keyInsight:
        'Herinnering kan blijven bestaan wanneer een locatie verandert.',
    completionText:
        'Het digitale monumentdossier is afgerond. Dit betekent niet '
        'dat de locatie is bezocht of vrij toegankelijk is verklaard.',
    tasks: [
      MissionTask(
        id: 'ms04_b_evidence',
        type: MissionType.multipleChoice,
        infoCards: [
          'Bronparafrase B064: Memorial Dreyeroord herinnert aan de rol '
              'van Hotel Dreyeroord tijdens de Tweede Wereldoorlog. '
              'Het hotel werd in september 1944 door Britse militairen '
              'gebruikt. Dit is een samenvatting, geen letterlijk citaat.',
        ],
        prompt: 'Welke uitspraak is het best onderbouwd?',
        options: [
          'Het huidige gebouw is het oorspronkelijke hotel.',
          'Het monument herinnert aan de historische rol van het vroegere hotel.',
          'Een verdwenen gebouw kan niet meer herdacht worden.',
        ],
        correctIndices: {1},
        hints: [
          'Een monument en het gebouw waaraan het herinnert zijn niet hetzelfde.',
        ],
        wrongFeedback:
            'Onderscheid het huidige monument van het vroegere hotel. '
            'Controleer ook welke huidige informatie nog concept is.',
        explanation:
            'Een monument kan de betekenis van een plek zichtbaar houden, '
            'ook als het vroegere gebouw niet meer bestaat. Het huidige '
            'gebruik van de plek moet worden gerespecteerd.',
      ),
      MissionTask(
        id: 'ms04_b_remembrance',
        type: MissionType.reflection,
        prompt:
            'Hoe helpt een monument om de geschiedenis van 1944 te '
            'bewaren wanneer het oorspronkelijke gebouw verdwenen is? '
            'Gebruik de broninformatie in je redenering.',
        hints: [
          'Denk aan het verschil tussen een spoor en uitleg over dat spoor.',
        ],
        explanation:
            'Een mogelijk argument: het monument verwijst naar het '
            'hotel en zijn historische betekenis. De bron helpt '
            'begrijpen waarnaar die herinnering verwijst. Een nieuw '
            'gebouw mag niet zonder controle als het oude hotel worden gezien.',
      ),
    ],
  ),
  'oorlogsmonument_oosterbeek': Mission(
    id: 'phase11_ms05_b',
    designId: 'MS05',
    contentStatus: MissionContentStatus.concept,
    title: 'Burgerervaringen en bronkritiek',
    intro: _civilianContextB,
    tone: MissionTone.respectful,
    learningGoalIds: ['L06', 'L08', 'L09'],
    learningGoals: [
      'Ik kan informatie uit een persoonlijke herinnering gebruiken '
          'om een burgergevolg te benoemen.',
      'Ik kan uitleggen waarom één persoonlijke ervaring geen '
          'algemene ervaring van alle inwoners bewijst.',
    ],
    requirementIds: ['E01', 'E03', 'E04', 'E05', 'E07', 'E08', 'E13', 'E15'],
    sources: phase11SourcesMs05,
    observationInstruction:
        'Dit is een digitaal dossier zonder nieuwe coördinaten of '
        'fysieke bezoekregistratie. Respecteer bij een later goedgekeurd '
        'bezoek bezoekers en de herdenkingsfunctie.',
    keyInsight:
        'Burgerperspectieven en bronkritiek helpen het verleden begrijpen.',
    completionText:
        'De bronkritiekopdracht is afgerond. Bespreek de grenzen van '
        'de bronnen zonder één ervaring tot ieders verhaal te maken.',
    tasks: [
      MissionTask(
        id: 'ms05_b_memory',
        type: MissionType.multipleChoice,
        infoCards: [
          'Bronparafrase B003: Gerard van der Schouw schreef in 2001 '
              'zijn herinneringen aan 1944 in het dorp Renkum op. '
              'Hij beschrijft onder meer schuilen en evacuatie. '
              'Dit is een samenvatting, geen letterlijk broncitaat.',
          'B025 beschrijft een monument in Oosterbeek voor burgers '
              'die tijdens de bezettingsjaren door oorlogshandelingen '
              'omkwamen. De bronnen hebben dus niet dezelfde reikwijdte.',
        ],
        prompt: 'Welke conclusie is het meest verantwoord?',
        options: [
          'Het verhaal van één inwoner bewijst hoe iedereen de oorlog beleefde.',
          'Het verhaal geeft inzicht in burgerervaringen, maar vertegenwoordigt niet iedereen.',
          'Een herinnering die later is opgeschreven is altijd waardeloos.',
        ],
        correctIndices: {1},
        hints: [
          'Let op wie het verhaal schreef, wanneer en over welke plaats.',
        ],
        wrongFeedback:
            'Een bron kan waardevol zijn en toch grenzen hebben. '
            'Welke optie houdt met beide rekening?',
        explanation:
            'Een persoonlijke herinnering biedt een eigen perspectief. '
            'Tijdsverloop en beperkte ervaring vragen om vergelijking '
            'met andere bronnen. Het monument bewijst niet dat iedere '
            'inwoner precies hetzelfde meemaakte.',
      ),
      MissionTask(
        id: 'ms05_b_compare',
        type: MissionType.reflection,
        prompt:
            'Noem één gevolg voor inwoners uit de herinnering. Leg '
            'daarna uit wat een persoonlijke herinnering en een '
            'algemeen monument elk wel en niet laten zien.',
        hints: [
          'Scheid het dorp Renkum, de gemeente en Oosterbeek van elkaar.',
        ],
        explanation:
            'Schuilen of evacuatie zijn genoemde gevolgen. Een '
            'herinnering geeft inzicht in de ervaring van de schrijver; '
            'een monument heeft een bredere herdenkingsfunctie. '
            'Zonder extra bronnen kun je uit geen van beide alle '
            'ervaringen van alle inwoners afleiden.',
      ),
    ],
  ),
  'cemetery': Mission(
    id: 'phase11_ms06_b',
    designId: 'MS06',
    clueId: 'clue_remembrance',
    contentStatus: MissionContentStatus.concept,
    title: 'Herinnering tussen generaties',
    intro: _cemeteryContextB,
    tone: MissionTone.respectful,
    learningGoalIds: ['L11', 'L12'],
    learningGoals: [
      'Ik kan een historische herdenkingstraditie verbinden met '
          'betekenis voor nieuwe generaties.',
      'Ik kan met een historisch voorbeeld nadenken over oorlog, '
          'vrede en vrijheid zonder een persoonlijke mening te hoeven delen.',
    ],
    requirementIds: ['E01', 'E03', 'E04', 'E05', 'E07', 'E08', 'E13', 'E15'],
    sources: phase11SourcesMs06,
    observationInstruction:
        'Respectvolle modus. Volg beheerder en begeleider. Geen '
        'zoekrace, tijdsdruk, foto-opdracht, verplichte grafgegevens '
        'of toegang tot een ongeschikte plek.',
    keyInsight: 'Herinneringscultuur verbindt verleden en heden.',
    completionText:
        'De rustige reflectie is afgerond. De historische onderbouwing '
        'kan in een begeleid gesprek worden besproken; er is geen automatische score.',
    tasks: [
      MissionTask(
        id: 'ms06_b_generations',
        type: MissionType.reflection,
        prompt:
            'Waarom kan een herdenking betekenis hebben voor jongeren '
            'die de oorlog niet zelf meemaakten? Gebruik de beschreven '
            'bloemenlegging als historisch voorbeeld.',
        hints: ['Denk aan het verschil tussen zelf meemaken en erover leren.'],
        explanation:
            'Mogelijke argumenten zijn geschiedenis leren kennen, '
            'respect tonen, gevolgen van oorlog bespreken en '
            'herinnering doorgeven. Mensen hoeven niet dezelfde '
            'persoonlijke betekenis aan een herdenking te geven.',
      ),
      MissionTask(
        id: 'ms06_b_freedom',
        type: MissionType.reflection,
        prompt:
            'Hoe kan dit historische voorbeeld helpen nadenken over '
            'oorlog, vrede en vrijheid? Onderbouw met informatie '
            'uit het dossier. Een persoonlijke mening is niet verplicht.',
        hints: [
          'Begin bij de oorlogsgevolgen en leg dan de verbinding met herdenken.',
        ],
        explanation:
            'Een mogelijke redenering verbindt de slachtoffers van '
            'de oorlog met de keuze om hun geschiedenis aan jongeren '
            'door te geven. Dat kan aanleiding zijn om gevolgen van '
            'oorlog en de betekenis van vrede en vrijheid te bespreken. '
            'Andere historisch onderbouwde redeneringen zijn mogelijk.',
      ),
    ],
  ),
};

const _finalLocationPairs = <String, MatchPair>{
  'MS01': MatchPair('Hartenstein', 'Brits hoofdkwartier in 1944; nu museum'),
  'MS02': MatchPair('Oude Kerk', 'Oorlogsschade en herstel'),
  'MS03': MatchPair(
    'Drielse Veer-dossier',
    'Rivierovergangen en bereikbaarheid',
  ),
  'MS04': MatchPair(
    'Memorial Dreyeroord',
    'Herinnering aan het vroegere hotel',
  ),
  'MS05': MatchPair('Oorlogsmonument-dossier', 'Burgerherdenking'),
  'MS06': MatchPair('Airborne Begraafplaats', 'Militaire herdenking'),
};

const _finalInsights = <String, String>{
  'MS01': 'Hartenstein laat een andere functie van een historisch gebouw zien.',
  'MS02': 'De Oude Kerk verbindt oorlogsschade met later herstel.',
  'MS03': 'Het rivierlandschap beïnvloedt verbindingen en bereikbaarheid.',
  'MS04': 'Memorial Dreyeroord houdt herinnering aan een veranderde plek zichtbaar.',
  'MS05': 'Het burgerdossier onderscheidt persoonlijke ervaring en bredere herdenking.',
  'MS06': 'De bloemenlegging laat zien hoe herinnering wordt doorgegeven.',
};

/// Bouw uitsluitend vragen over werkelijk afgeronde MS01–MS06-dossiers.
/// Algemene contextvragen verwijzen expliciet naar de introductie.
/// Deze functie kiest geen verplichte fysieke stop en controleert geen GPS.
Mission buildPhase11FinalMission({
  required bool advanced,
  required Set<String> completedDesignIds,
}) {
  final studied = [
    for (final id in _finalLocationPairs.keys)
      if (completedDesignIds.contains(id)) id,
  ];
  final pairs = [for (final id in studied) _finalLocationPairs[id]!];
  final insights = [for (final id in studied) _finalInsights[id]!];
  final goals = <String>{};
  final tasks = <MissionTask>[];

  if (!advanced) {
    goals.add('L04');
    tasks.add(
      const MissionTask(
        id: 'ms07_a_chronology',
        type: MissionType.ordering,
        prompt: 'Zet het verhaal uit de introductie in de juiste volgorde.',
        items: [
          'Duitse bezetting.',
          'Operatie Market Garden.',
          'Bevrijding en herstel.',
          'Hedendaagse herdenkingen.',
        ],
        hints: [
          'Denk aan vóór de operatie, de operatie en de latere gevolgen.',
        ],
        wrongFeedback: 'Gebruik de introductie om vóór en na te onderscheiden.',
        explanation:
            'De gebeurtenissen van 1944 waren onderdeel van een '
            'langere oorlog. Herstel volgde later; herinnering '
            'en herdenkingen bestaan nog steeds.',
      ),
    );
    if (pairs.length >= 2) {
      if (studied.any((id) => ['MS01', 'MS02', 'MS04'].contains(id))) {
        goals.add('L10');
      }
      tasks.add(
        MissionTask(
          id: 'ms07_a_connections',
          type: MissionType.matching,
          prompt:
              'Koppel alleen deze eerder behandelde plaatsen of '
              'dossiers aan hun historische betekenis.',
          pairs: pairs,
          hints: const ['Gebruik de kerninzichten van je afgeronde missies.'],
          wrongFeedback: 'Vergelijk iedere koppeling met de eerdere dossiers.',
          explanation:
              'Iedere behandelde plaats draagt een ander deel van '
              'het verhaal bij. Een digitale dossierafronding '
              'betekent niet dat je de fysieke plek hebt bezocht.',
        ),
      );
    }
    tasks.add(
      MissionTask(
        id: 'ms07_a_reflection',
        type: MissionType.reflection,
        infoCards: insights,
        prompt:
            'Welk historisch inzicht uit de introductie of je '
            'afgeronde missies wil je aan iemand anders vertellen?',
        hints: const [
          'Kies een concreet voorbeeld; je hoeft geen persoonlijke ervaring te delen.',
        ],
        explanation:
            'Je kunt een gebeurtenis, gevolg of manier van herdenken '
            'uitleggen met informatie uit de behandelde dossiers. '
            'Gebruik je eigen woorden en controleer welke bron '
            'jouw voorbeeld ondersteunt.',
      ),
    );
  } else {
    goals.addAll(['L05', 'L06', 'L07', 'L08', 'L12']);
    tasks.add(
      const MissionTask(
        id: 'ms07_b_context',
        type: MissionType.informationCombination,
        infoCards: [
          'Bronparafrase B001/B006 en introductie: de operatie moest '
              'rivierovergangen veiligstellen voor een opmars over de Rijn.',
          'De landingen lagen op afstand van de Arnhemse brug. '
              'Aanvoer en versterking verliepen niet zoals nodig. '
              'De doorbraak lukte niet.',
          'Inwoners kregen ook na de operatie te maken met '
              'evacuatie, terugkeer en herstel.',
        ],
        prompt:
            'Welke TWEE conclusies volgen uit deze informatie? '
            'Kies de onderbouwde verbanden.',
        options: [
          'Problemen met verbindingen en versterking bemoeilijkten de doorbraak.',
          'De gevolgen voor inwoners konden langer duren dan de operatie.',
          'Het einde van de operatie betekende dat de hele oorlog direct voorbij was.',
          'Eén oorzaak verklaart zonder verdere bronnen alles wat er gebeurde.',
        ],
        correctIndices: {0, 1},
        hints: [
          'Scheid het militaire resultaat van de gevolgen voor inwoners.',
        ],
        wrongFeedback:
            'Onderbouw iedere keuze met een dossierkaartje; vermijd '
            'conclusies die verder gaan dan de informatie.',
        explanation:
            'Problemen konden samen het militaire doel bemoeilijken. '
            'Dat doel niet bereiken beëindigde de oorlog en de '
            'gevolgen voor inwoners niet. Historische verklaringen '
            'moeten rekening houden met context en meerdere factoren.',
      ),
    );
    if (studied.isNotEmpty) {
      if (studied.any((id) => ['MS01', 'MS02', 'MS04'].contains(id))) {
        goals.add('L10');
      }
      tasks.add(
        MissionTask(
          id: 'ms07_b_places',
          type: MissionType.reflection,
          infoCards: insights,
          prompt: studied.length >= 2
              ? 'Verbind twee van deze eerder behandelde plaatsen of '
                    'dossiers. Leg uit hoe oorlog de lokale omgeving '
                    'beïnvloedde en hoe die geschiedenis wordt herinnerd.'
              : 'Verbind dit eerder behandelde dossier met de introductie. '
                    'Leg uit hoe oorlog de lokale omgeving beïnvloedde '
                    'of hoe die geschiedenis wordt herinnerd.',
          hints: const [
            'Noem eerst broninformatie en leg daarna het verband uit.',
          ],
          explanation:
              'Mogelijke aanknopingspunten staan in de weergegeven '
              'kerninzichten. Andere combinaties zijn mogelijk '
              'als zij met de werkelijk behandelde informatie '
              'worden onderbouwd. Noem een digitaal behandeld '
              'dossier niet automatisch een fysiek bezoek.',
        ),
      );
    }
    if (studied.contains('MS05')) {
      goals.add('L09');
      tasks.add(
        const MissionTask(
          id: 'ms07_b_perspective',
          type: MissionType.reflection,
          infoCards: [
            'B003 is een later opgeschreven persoonlijke herinnering '
                'aan het dorp Renkum. B025 beschrijft een monument '
                'in Oosterbeek met een bredere burgerherdenkingsfunctie.',
          ],
          prompt:
              'Vergelijk de persoonlijke herinnering met het eerder '
              'behandelde monumentdossier: wat kun je uit elk leren '
              'en wat kun je zonder andere bronnen niet concluderen?',
          hints: ['Let op schrijver, plaats, periode en reikwijdte.'],
          explanation:
              'De herinnering geeft toegang tot een eigen ervaring; '
              'het monument heeft een algemenere herdenkingsfunctie. '
              'Geen van beide bewijst hoe alle inwoners alles '
              'beleefden. Vergelijk bronnen en behoud het verschil '
              'tussen het dorp Renkum en Oosterbeek.',
        ),
      );
    }
    if (studied.contains('MS06') || studied.contains('MS04')) goals.add('L11');
    tasks.add(
      MissionTask(
        id: 'ms07_b_freedom',
        type: MissionType.reflection,
        infoCards: insights,
        prompt:
            'Welke rol kan historische informatie spelen bij het '
            'doorgeven van kennis over oorlog, vrede en vrijheid? '
            'Gebruik de introductie of een behandeld kerninzicht. '
            'Een persoonlijke mening is niet verplicht.',
        hints: const [
          'Verbind een historisch voorbeeld met de betekenis van herinneren.',
        ],
        explanation:
            'Historische plaatsen, bronnen en verhalen kunnen '
            'gebeurtenissen en gevolgen begrijpelijk maken. '
            'Een onderbouwde reflectie gebruikt concrete informatie '
            'en benoemt de grenzen daarvan. Er is geen verplicht '
            'persoonlijk standpunt en geen automatische inhoudelijke score.',
      ),
    );
  }

  final sources = <HistoricalSource>[
    phase11SourceB001,
    phase11SourceB006,
    if (studied.contains('MS01')) phase11SourceAPP01,
    if (studied.contains('MS02')) ...phase11SourcesMs02,
    if (studied.contains('MS03')) phase11SourceAPP04,
    if (studied.contains('MS04')) ...phase11SourcesMs04,
    if (studied.contains('MS05')) ...phase11SourcesMs05,
    if (studied.contains('MS06')) ...phase11SourcesMs06,
  ];
  final uniqueSources = <String, HistoricalSource>{
    for (final source in sources) source.code ?? source.title: source,
  }.values.toList(growable: false);

  return Mission(
    id: advanced ? 'phase11_ms07_b' : 'phase11_ms07_a',
    designId: 'MS07',
    contentStatus: MissionContentStatus.concept,
    title: advanced
        ? 'Eindmissie: verbind de bronnen'
        : 'Eindmissie: verbind het verhaal',
    intro:
        'Gebruik de introductie en de hieronder beschikbare kerninzichten '
        'uit je afgeronde missies. Deze eindmissie is digitaal en '
        'vereist geen bezoek aan een laatste fysieke locatie.',
    tone: MissionTone.respectful,
    learningGoalIds: goals.toList(growable: false),
    learningGoals: [
      if (!advanced)
        'Ik kan de grote stappen uit het verhaal chronologisch ordenen.',
      if (advanced) 'Ik kan historische informatie, oorzaken, gevolgen en bronnen verbinden.',
      'Ik kan alleen werkelijk behandelde informatie gebruiken en '
          'onderscheid maken tussen afronden en kennis beheersen.',
    ],
    requirementIds: const [
      'E03',
      'E04',
      'E07',
      'E08',
      'E09',
      'E10',
      'E13',
      'E15',
      'E17',
      'E19',
    ],
    sources: uniqueSources,
    observationInstruction:
        'Voer de eindmissie thuis of bij veilige stilstand op een '
        'goedgekeurde plek uit. Er is geen tijdsdruk en geen verplichte foto.',
    keyInsight: 'Geschiedenis verbindt gebeurtenissen, gevolgen, bronnen en herinneringen.',
    completionText:
        'De eindmissie is afgerond. Bespreek een nieuw inzicht met '
        'iemand thuis of op school. Afronding is geen automatisch '
        'bewijs dat alle leerdoelen worden beheerst.',
    tasks: tasks,
  );
}
