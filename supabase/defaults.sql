-- Simons julekalender — standardtekst til alle 24 låger: et godt citat om dagen.
-- Kør i Supabase: SQL Editor → New query → indsæt → Run.
-- Overskriver overskrift og tekst i alle låger. Billeder og links bliver ikke rørt.

insert into public.doors (day, title, body) values
(1,  'Dagens citat', '"Man kan ikke skide en halv lort."' || chr(10) || '— dansk visdom'),
(2,  'Dagens citat', '"Der findes ikke dårligt vejr, kun dårligt tøj."' || chr(10) || '— skandinavisk ordsprog'),
(3,  'Dagens citat', '"Ingen ko på isen."' || chr(10) || '— dansk talemåde'),
(4,  'Dagens citat', '"Den, der intet vover, intet vinder."' || chr(10) || '— ordsprog'),
(5,  'Dagens citat', '"Livet skal leves forlæns, men kan kun forstås baglæns."' || chr(10) || '— Søren Kierkegaard'),
(6,  'Dagens citat', '"Man skal ikke skue hunden på hårene."' || chr(10) || '— dansk ordsprog'),
(7,  'Dagens citat', '"Den tid, den sorg."' || chr(10) || '— dansk talemåde'),
(8,  'Dagens citat', '"Bedre én fugl i hånden end ti på taget."' || chr(10) || '— ordsprog'),
(9,  'Dagens citat', '"Små tuer vælter store læs."' || chr(10) || '— dansk ordsprog'),
(10, 'Dagens citat', '"Det skal nok gå. Det plejer det."' || chr(10) || '— enhver dansker, altid'),
(11, 'Dagens citat', '"Øvelse gør mester."' || chr(10) || '— ordsprog'),
(12, 'Dagens citat', '"Man skal smede, mens jernet er varmt."' || chr(10) || '— ordsprog'),
(13, 'Dagens citat', '"Delt glæde er dobbelt glæde, delt sorg er halv sorg."' || chr(10) || '— ordsprog'),
(14, 'Dagens citat', '"Når enden er god, er alting godt."' || chr(10) || '— ordsprog'),
(15, 'Dagens citat', '"Man skal ikke sælge skindet, før bjørnen er skudt."' || chr(10) || '— ordsprog'),
(16, 'Dagens citat', '"Bedre sent end aldrig."' || chr(10) || '— ordsprog'),
(17, 'Dagens citat', '"Alle gode gange tre."' || chr(10) || '— dansk talemåde'),
(18, 'Dagens citat', '"Lige børn leger bedst."' || chr(10) || '— dansk ordsprog'),
(19, 'Dagens citat', '"Hvad du kan gøre i dag, skal du ikke udsætte til i morgen."' || chr(10) || '— ordsprog (som ingen følger i december)'),
(20, 'Dagens citat', '"Det er bedre at tænde et lys end at forbande mørket."' || chr(10) || '— ordsprog'),
(21, 'Dagens citat', '"Man lærer, så længe man lever."' || chr(10) || '— dansk ordsprog'),
(22, 'Dagens citat', '"Ude godt, men hjemme bedst."' || chr(10) || '— dansk ordsprog'),
(23, 'Dagens citat', '"Glæden ved at give er større end glæden ved at få."' || chr(10) || '— gammel juleregel'),
(24, 'Glædelig jul! 🎄', '"Hvor der er hjerterum, er der husrum."' || chr(10) || '— dansk ordsprog' || chr(10) || chr(10) || 'Tak fordi du fulgte med i min julekalender. Glædelig jul og godt nytår ✦')
on conflict (day) do update
  set title = excluded.title, body = excluded.body, updated_at = now();
