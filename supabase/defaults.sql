-- Simons julekalender — standardtekst til alle 24 låger.
-- Kør i Supabase: SQL Editor → New query → indsæt → Run.
-- Overskriver overskrift og tekst i alle låger. Billeder og links bliver ikke rørt.

insert into public.doors (day, title, body) values
(1,  'Så er det december!', 'Velkommen til min julekalender 🎄 Hver dag frem til juleaften åbner der en ny låge. Kig forbi i morgen igen!'),
(2,  'Dagens hyggetip', 'Tænd et stearinlys, find et tæppe og lav en kop varm kakao. Det tæller som julestemning.'),
(3,  'Julevittighed', 'Hvad siger nissen, når han går baglæns? Ho … ho … ho … ups, det var bare et hik.'),
(4,  'Dagens udfordring', 'Send en sød besked til én, du ikke har snakket med længe. Det tager ét minut og gør deres dag bedre.'),
(5,  'Gåde', 'Jeg har nåle, men syr aldrig. Jeg står i stuen, men sidder aldrig. Hvad er jeg? (Svar: et juletræ)'),
(6,  'Musik-låge', 'Find din yndlings-julesang frem og skru op. Syng med, også selvom du ikke kan teksten.'),
(7,  'Hygge-søndag', 'Dagens opgave: lav absolut ingenting i mindst en time. Du har fortjent det.'),
(8,  'Julevittighed', 'Hvorfor er snemænd så gode til at holde hemmeligheder? Fordi de altid holder kold kasket.'),
(9,  'Dagens udfordring', 'Bag eller køb noget sødt, og del det med nogen. Småkager smager bedst, når de bliver delt.'),
(10, 'Fun fact', 'Pebernødder og brunkager er ældgamle juletraditioner. Spis et par stykker — for traditionens skyld.'),
(11, 'Gåde', 'Hvad bliver vådere, jo mere det tørrer? (Svar: et viskestykke — perfekt til opvasken efter julefrokosten)'),
(12, 'Halvvejs!', 'Nu er vi halvvejs til juleaften. 12 låger åbnet, 12 tilbage. Godt gået!'),
(13, 'Lucia-dag', 'I dag er det Luciadag. Tænd et ekstra lys og nyd, at dagene snart bliver lysere igen ✦'),
(14, 'Film-låge', 'Find en julefilm frem i aften. Klassiker eller ny — det vigtigste er snacks.'),
(15, 'Julevittighed', 'Hvad får man, hvis man krydser en snemand med en vampyr? Frostbid.'),
(16, 'Dagens udfordring', 'Gå en tur udenfor, selv hvis det er gråt og koldt. Frisk luft gør alt bedre.'),
(17, 'Gåde', 'Jo mere du tager, jo mere efterlader du. Hvad er det? (Svar: fodspor — i sneen, forhåbentlig)'),
(18, 'Hyggetip', 'Lav en playliste med de sange, der minder dig om jul, og del den med en ven.'),
(19, 'Julevittighed', 'Hvorfor tog julemanden en stige med til festen? Fordi han havde hørt, at drinksene var på huset.'),
(20, 'Snart jul', 'Kun fire dage tilbage! Har du styr på gaverne? Hvis ikke — der er stadig tid. Lidt.'),
(21, 'Vintersolhverv', 'I dag er årets korteste dag. Fra i morgen bliver dagene længere igen 🌅'),
(22, 'Dagens udfordring', 'Skriv tre ting ned, du er glad for i år. Store eller små — de tæller alle sammen.'),
(23, 'Lillejuleaften', 'I morgen er det juleaften! Pak de sidste gaver ind og nyd stilheden før stormen.'),
(24, 'Glædelig jul! 🎄', 'Tak fordi du har fulgt med i min julekalender. Jeg ønsker dig en rigtig glædelig jul og et godt nytår ✦')
on conflict (day) do update
  set title = excluded.title, body = excluded.body, updated_at = now();
