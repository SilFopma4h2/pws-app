import '../models/source_model.dart';

// Fase 11.2: institutionele uitlegpagina's en een gepubliceerde herinnering.
// Geraadpleegd door AI op 30 november 2026 is geen leerlinggoedkeuring.
const _reviewNote =
    'Conceptbron — pagina door AI geraadpleegd op 30 november 2026. '
    'Beide leerlingen moeten de relevante passages nog controleren.';

const phase11SourceB001 = HistoricalSource(
  code: 'B001',
  title: 'Operatie Market Garden',
  organization: 'Nederlands Instituut voor Militaire Historie',
  url:
      'https://www.nimh.nl/militaire-geschiedenis-van-nederland/webthemas/'
      'bevrijding-van-nederland-1944-1945/grote-lijnen/operatie-market-garden',
  locator: 'Inleiding, uitleg Market en Garden, Hell\'s highway en de afloop.',
  reviewNote: _reviewNote,
);

const phase11SourceB006 = HistoricalSource(
  code: 'B006',
  title: 'De Slag om Arnhem',
  organization: 'Airborne Museum Hartenstein',
  url: 'https://www.airbornemuseum.nl/ontdek/de-slag-om-arnhem',
  locator: 'Market Garden, De Slag om Arnhem en Arnhem: een spookstad.',
  reviewNote: _reviewNote,
);

const phase11SourceAPP01 = HistoricalSource(
  code: 'APP01',
  title: 'Villa Hartenstein',
  organization: 'Airborne Museum Hartenstein',
  url: 'https://www.airbornemuseum.nl/ontdek/villa-hartenstein',
  locator: 'Inleiding, hoofdkwartier in 1944 en Oprichting museum.',
  reviewNote: _reviewNote,
);

const phase11SourceAPP02 = HistoricalSource(
  code: 'APP02',
  title: 'Architectuur — Oude Kerk Oosterbeek',
  organization: 'Oude Kerk Oosterbeek',
  url: 'https://www.oudekerkoosterbeek.nl/architectuur/',
  locator: 'Een duizendjarige kerk: oorlogsschade en alinea\'s over herstel.',
  reviewNote: _reviewNote,
);

const phase11SourceAPP03 = HistoricalSource(
  code: 'APP03',
  title: 'Geschiedenis — Oude Kerk Oosterbeek',
  organization: 'Oude Kerk Oosterbeek',
  url: 'https://www.oudekerkoosterbeek.nl/geschiedenis/',
  locator: 'Geschiedenis Oude Kerk, alinea\'s over 1944 en naoorlogs herstel.',
  reviewNote: _reviewNote,
);

const phase11SourceB003 = HistoricalSource(
  code: 'B003',
  title: 'Luchtlanding en bevrijding. Renkum, 1944/45',
  organization: 'Gerard van der Schouw; herpublicatie Oud Renkum',
  url: 'https://www.oud-renkum.nl/luchtlanding-en-bevrijding-renkum-1944-45/',
  locator:
      'Persoonlijke herinnering, gepubliceerd in Echo\'s van zes dorpen '
      '(maart 2001, pp. 14–27), online in 2024; schuilen en evacuatie.',
  reviewNote: _reviewNote,
);

const phase11SourceB025 = HistoricalSource(
  code: 'B025',
  title: 'Oosterbeek, oorlogsmonument',
  organization: 'Nationaal Comité 4 en 5 mei',
  url:
      'https://www.4en5mei.nl/oorlogsmonumenten/zoeken/329/'
      'oosterbeek-oorlogsmonument',
  locator: 'De geschiedenis: burgerslachtoffers tijdens de bezettingsjaren.',
  reviewNote: _reviewNote,
);

const phase11SourceB013 = HistoricalSource(
  code: 'B013',
  title: 'Geschiedenis — Airborne Memorial Service',
  organization: 'Airborne Memorial Service',
  url: 'https://airbornememorialservice.nl/geschiedenis/',
  locator:
      'De bloemkinderen: het voorstel uit 1945; de traditie kende '
      'ook een onderbreking en hervatting.',
  reviewNote: _reviewNote,
);

const phase11SourceB060 = HistoricalSource(
  code: 'B060',
  title: 'Arnhem Oosterbeek War Cemetery',
  organization: 'Veterans Affairs Canada',
  url:
      'https://veterans.gc.ca/en/remembrance/memorials/overseas/'
      'arnhem-oosterbeek-war-cemetery',
  locator: 'Inleiding over de begraafplaats en History.',
  reviewNote: _reviewNote,
);

const phase11SourceAPP04 = HistoricalSource(
  code: 'APP04',
  title: 'Veerdiensten',
  organization: 'Gemeente Overbetuwe',
  url: 'https://www.overbetuwe.nl/veerdiensten',
  locator: 'Drielse fiets/voetveer: verbinding over de Nederrijn.',
  reviewNote:
      'Conceptbron — pagina door AI geraadpleegd op 30 november 2026. '
      'Geen bewijs voor een veilige stop, actuele vaartijden of '
      'toegestane toegang. Leerling- en praktijkcontrole staan open.',
);

const phase11SourceB064 = HistoricalSource(
  code: 'B064',
  title: 'Oosterbeek, Memorial Dreyeroord',
  organization: 'Nationaal Comité 4 en 5 mei',
  url:
      'https://www.4en5mei.nl/oorlogsmonumenten/zoeken/4727/'
      'oosterbeek-memorial-dreyeroord',
  locator: 'Het monument en De geschiedenis: herinnering aan Hotel Dreyeroord.',
  reviewNote: _reviewNote,
);

const phase11SourceB073 = HistoricalSource(
  code: 'B073',
  title: 'Het Gastenhuis Oosterbeek',
  organization: 'Van Grunsven Groep',
  url: 'https://www.grunsvengroep.nl/projecten/zorgen/het-gastenhuis/',
  locator:
      'Projectpagina: het voormalige hotel is gesloopt en heeft plaatsgemaakt '
      'voor de nieuwbouw van Het Gastenhuis (woonzorg bij dementie).',
  reviewNote: _reviewNote,
);

const phase11SourceAPP05 = HistoricalSource(
  code: 'APP05',
  title: 'Het Gastenhuis Oosterbeek',
  organization: 'Het Gastenhuis',
  url: 'https://hetgastenhuis.nl/vestiging/oosterbeek/',
  locator:
      'Vestigingspagina: gevestigd op de plek van het voormalige hotel '
      'Dreyeroord; sinds eind 2019 appartementen voor mensen met dementie.',
  reviewNote: _reviewNote,
);

const phase11IntroductionSources = <HistoricalSource>[
  phase11SourceB001,
  phase11SourceB006,
  phase11SourceB003,
];

const phase11SourcesMs02 = <HistoricalSource>[
  phase11SourceAPP02,
  phase11SourceAPP03,
];

const phase11SourcesMs03 = <HistoricalSource>[
  phase11SourceB001,
  phase11SourceAPP04,
];

const phase11SourcesMs04 = <HistoricalSource>[
  phase11SourceB064,
  phase11SourceB073,
  phase11SourceAPP05,
];

const phase11SourcesMs05 = <HistoricalSource>[
  phase11SourceB025,
  phase11SourceB003,
];

const phase11SourcesMs06 = <HistoricalSource>[
  phase11SourceB013,
  phase11SourceB060,
];
