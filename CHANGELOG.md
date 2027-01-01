# Changelog

All notable changes to this site. Dates are `YYYY-MM-DD`.

## 2027-01-01 (Documentatie van Wordsworth)

- Link naar de documentatie van Wordsworth op de homepage (NL + EN) en op /projecten/ en /en/projects/.

## 2027-01-01 (Afspraken eraf)

- Betaal- en contractvoorwaarden ("vaste prijs per pakket", 50% vooraf en 50% bij oplevering) staan niet meer op /werkwijze/, /en/approach/, de homepage en /apps/ (Mark, mail, 1 januari 2027: "Pagina live, afspraken nog niet noemen"). Prijsranges, "excl. btw" en "de code is altijd van jou" blijven. De smoke test bewaakt dit.

## 2027-01-01 (Werkwijze en pakketten)

- **Nieuwe pagina /werkwijze/ en /en/approach/**: vijf pakketten, de werkwijze en veelgestelde vragen. Alleen wat de site al zegt; prijsranges per pakket, vaste prijs per pakket met 50% vooraf en 50% bij oplevering, SRE per uur, alles excl. btw (Mark, chat, 1 januari 2027). Home en /apps/ zeggen niet langer "geen vaste prijs".
- Gelinkt onder "De afspraken" op de homepage en bovenaan /diensten/ en /en/services/; geen nieuw menu-item. De smoke test kent de twee pagina's.

## 2026-12-30 (Nines op /code/)

Op Marks mail van 29 december, 23:56 ("Ja live"): Nines neemt een Bazibo-code (`BZB1.`) op worldofnines.com (MWest2020/nines, release flag `baziboCode`).

- **/code/ en /en/code/** noemen Nines als derde app, met alleen de link naar worldofnines.com: de store-apps van Nines nemen de code pas vanaf versie 1.1.0; de storelinks komen erbij zodra 1.1.0 in Google Play en de App Store staat. De smoke test eist nu de Nines-kaart en weigert een Nines-storelink tot dan.
- **/apps/ en /en/apps/**: "Eén code voor meerdere apps" in plaats van "Nines heeft een eigen aankoop".

## 2026-12-29 (Mooiere Bazibo-screenshots)

Op Marks mail van 29 december, 20:27 ("We hebben mooiere screens van de Bazibo app (of maak ze). Mijn voorkeur bijvoorbeeld de laatste stories die we maakten, woordzoekers of zoek de verschillen, schuif de puzzel.").

- **De Bazibo-kaart** op de homepage, /apps/ en /en/apps/ toont nu Verhaalreis (een bladzijde uit het prentenboek De wolf en de zeven geitjes), Woordzoeker en Zoek de verschillen in plaats van het beginscherm, Planeten en Kleurenkermis. Gemaakt op de live bazibo.nl (een telefoon van 390x844 op 2x, de volledige versie), Nederlands op de Nederlandse pagina en Engels op /en/; alt-teksten noemen het spel. Het beginscherm in de hero blijft (de store-screenshot).

## 2026-12-29 (Voor wie, prijs, code; Nines; de oude tekst bewaard; live)

Op Marks mails van 29 december ("Ik bouw apps voor de maatschappij, particulier of b2b, zolang het binnen onze filosofie past. Fixed fee niet, maar kan erbij zeggen dat een appstore app al mogelijk is vanaf 2000 euro? […] Code is altijd van de klant. Over beheer en ci/cd, security zijn afspraken te maken. Site mag live."; "Voor we het live brengen houden we de oude content wel ergens?"; "Nines ook op website en tussen bazibo unlock").

- **Voor wie, prijs, code, daarna**: in de hero onder de hoofdknop (voor wie; geen vaste prijs, een eenvoudige app in de App Store en Google Play vanaf €2.000; de code is altijd van jou) en als "De afspraken" onder "Hoe het werkt", ook op /apps/ bij "Een app laten bouwen". De vierde stap heet nu "Beheer": over beheer, updates en beveiliging maken we samen afspraken.
- **Nines** als derde app op de homepage, /apps/, /projecten/ en Over: icoon en drie screenshots uit de eigen store-assets (`MWest2020/nines`, `store/`), feiten uit de README, de storeteksten, de privacyverklaring en de storepagina's (Google Play, App Store). **Niet** op /code/: Nines weigert een Bazibo-code (`src/core/unlock.ts`, eigen `NINES1.`-codes met een eigen sleutel). /apps/ zegt dat nu ook: één code voor Bazibo en Cortibo, Nines heeft een eigen aankoop. De smoke test houdt Nines van /code/ af tot het een Bazibo-code accepteert.
- **De oude tekst bewaard** op [/eerder/](/eerder/) en [/en/earlier/](/en/earlier/), gelinkt vanaf Over en vanaf "Eerder werk" op /diensten/: de oude homepage-intro, de volledige oude pagina Diensten, de oude inleiding en Bazibo-sectie van /projecten/, de oude regel op Over, de oude onderwerpen en bio op /spreker/ en het oude menu, letterlijk uit `main` van vóór de merge. Elk adres uit de sitemap van de live site werkte op de preview (alle 92 gaven 200); geen redirects nodig.

## 2026-12-29 (Eerste samenwerking: Milo, van Smart Display)

Op het ja van Léon Nijkamp (medeoprichter en CTO, Smart Display B.V.) in zijn mail van 29 december, met de logobestanden en de quote; Mark stuurde die door met "Dit mag dus op onze site".

- **Samenwerkingen** toont nu één regel: Milo, van Smart Display (EN: by Smart Display), met het logo, een link naar smartdisplay.nl, "Bazibo op de Milo-schermen van Smart Display" en Léons zin letterlijk: "Bazibo & Milo kijken naar de essentie van educatie, bewegen mee en vooral niet tegen." Op de Engelse pagina staat een getrouwe vertaling, gemarkeerd als "(translated)".
- **Logo** in `assets/partners/milo.svg`: de kleuren zoals geleverd, op een licht afgerond tegeltje zodat het op de donkere grond leesbaar is. Het `<style>`-blok van het origineel is omgezet naar `fill`-attributen met dezelfde kleuren, zodat de CSP er niets van tegenhoudt.
- **`data/partners.yml`**: een naam mag per taal, en een regel kan een quote hebben (`nl`, `en`, `by`, `original`); de taal die niet het origineel is, krijgt "(vertaald)" of "(translated)".
- **Smoke test**: precies één goedgekeurde samenwerking, getoond op NL en EN met logo, link, quote en vermelding; de vertaling gemarkeerd en het origineel niet; het logo zonder inline stijl; en de proefbouw toont precies de ene goedgekeurde regel en geen enkele naam van een niet-goedgekeurde, ook niet op de Engelse pagina.

## 2026-12-29 (Westerweel Works als studio, met calls to action)

Op Marks mail van 28 december na de eerste preview ("Is het duidelijk? Call to actions? Wat doet Westerweel Works. Straks een carrousel met samenwerkingen. […] een professionele uitstraling en klanten binnen harken. Mobiele apps en straks voor Lantri."). Dit vervangt de homepage van de ronde hieronder; de rest daarvan blijft gelden.

- **Positionering**: Westerweel Works is de studio die mobiele apps en spellen bouwt, voor mezelf en voor klanten. De homepage opent met "Ik bouw mobiele apps en spellen. Ook die van jou.", twee screenshots van de eigen apps en één hoofdknop. De drie gelijke lijnen zijn weg: site reliability en workshops staan lager, onder "Naast de studio".
- **Calls to action**: "Laat je app bouwen" (bovenaan en na de apps) en "Mail me over je app" (na de werkwijze), een knop voor een workshop en "Houd me op de hoogte" bij Lantri. Allemaal mailto-links met een ingevuld onderwerp en, voor de app, drie vragen in de mail. Het adres staat leesbaar bij de eerste knop. Geen formulier, geen planner, niets van anderen. Dezelfde knoppen op /apps/, /workshops/ en bij Lantri op /projecten/.
- **Wat je krijgt**: vier punten (Android, iPhone, iPad en web; geen tracking; toegankelijk; meertalig en offline), elk met de plek waar je het in een eigen app kunt nakijken. Geen klanten, prijzen of aantallen: die zijn er niet om na te gaan.
- **Hoe het werkt**: gesprek, prototype, stores, onderhoud. Beschreven zoals ik aan de eigen apps werk; terugdraaien zonder verlies staat er alleen voor het web, want alleen daar is het vastgelegd.
- **Samenwerkingen**: een strook op de homepage die alleen toont wat in `data/partners.yml` op `approved: true` staat. Er staat nog niets in, dus er wordt niets getoond, ook geen kop. Een naam komt pas in dat bestand na een schriftelijk ja van de partner: de repository is openbaar.
- **Lantri** staat als "Binnenkort · nu een demo" onder "Voor organisaties", vóór Wordsworth.
- **Smoke test**: de eerste knop is de hoofdknop, die drie keer terugkomt; het adres staat erbij; geen formulier of planner; de volgorde van de secties; vier punten met elk een bewijs; vier stappen; en de strook samenwerkingen toont precies wat is goedgekeurd (ook met een proefbouw met één goedgekeurde en één niet-goedgekeurde regel).

## 2026-12-28 (Site herzien: apps, site reliability, workshops)

Op Marks bericht van 28 december ("mijn westerweel.work site herzien en aanpassen aan mijn activiteiten. voornamelijk dus app bouwer nu en site reliability. ook beschikbaar voor workshops"; later: "lantri zeker wel alvast noemen").

- **Homepage** met een eigen verhaal (`layouts/index.html`, tekst in `data/home.yml`): wie, de drie lijnen in deze volgorde (apps en spellen, site reliability, workshops en talks), app-tegels voor Bazibo en Cortibo met icoon en drie store-screenshots, daarna site reliability, workshops en talks, software (Wordsworth, Lantri), de laatste drie stukken en contact. De oude intro ("infrastructuur voor organisaties die soevereiniteit serieus nemen") is weg.
- **Nieuwe pagina /apps/ en /en/apps/**: de afspraak (geen reclame, geen tracking, geen account, één euro eenmalig, één code voor alles, wat er wel geteld wordt) en dezelfde tegels. Alleen wat openbaar is; verder "meer in de maak", zonder namen.
- **/diensten/ en /en/services/** blijven op hun adres en heten nu "Site reliability": waar ik op let, mijn eigen platform als bewijs, workshops en talks. De oude lijnen (soevereine platforms, ISO 27001, AI-agents in operations, subsidies) staan ingekort onder "Eerder werk", met hun bewijslinks.
- **/projecten/ en /en/projects/**: eerst de apps (kort, met verwijzing naar /apps/), dan Wordsworth, nieuw Lantri (in ontwikkeling; alleen wat in de repository is bewezen, geen link naar de eigen site, geen normtekst), dan het platform (Ratatoskr, Homelab, netnl). Bestaande ankers blijven werken.
- **Over, spreker, workshops**: Westerweel Works en de apps erbij; de werkgever en de overige feiten zijn ongewijzigd. Workshops noemt beschikbaarheid, contact en de boekenclub.
- **Menu**: apps, sre, workshops, projecten, blog, nu, over. Spreker en boekenclub staan niet meer in het menu; ze zijn bereikbaar via de homepage en /workshops/.
- **Vormgeving**: de kleuren van het logo (inkt als grond, papier als tekst, zeegroen als accent, koraal alleen als kleine markering), koppen in Fraunces, menu en labels in IBM Plex Mono (beide vanaf de site zelf, `static/fonts/`), lopende tekst in het systeemlettertype in plaats van monospace. Het groene terminal-uiterlijk is weg. /nu/ krijgt alleen de gedeelde kleuren en kop mee; `now.html` en de data zijn niet aangeraakt.
- **Hersteld**: de achtergrondkleur van de site werd sinds de themabump niet meer toegepast (de selector `.dark` was zwakker dan die van het thema); de site stond daardoor op het grijs van PaperMod.
- **Hersteld**: het screenshotraster op de perspagina van Bazibo stond in inline stijlen, die de CSP van de site blokkeert (de plaatjes stonden daardoor groot onder elkaar). Nu een klasse in de stylesheet.
- **Smoke test**: de homepage (drie lijnen in volgorde, tegels, afbeeldingen aanwezig en met alt, niets van elders, geen inline stijl), /apps/, de lettertypes, het menu, en een controle dat er geen niet-openbaar project in de inhoud staat (de namen staan in een bestand buiten deze repository, `~/.config/westerweel-work/private-names.txt`; zonder dat bestand wordt de controle overgeslagen) en dat de Lantri-tekst binnen zijn regel blijft.

## 2026-12-28 (Logo Westerweel Works)

- Logo op Marks mail van 28 december ("Agy 3 voor logo, woordmerk voor de typografie"): het tegel-W (vier tegels, de vijfde koraalrode wordt nog gelegd) met `westerweel` in Fraunces en `works` in IBM Plex Mono. Nieuwe map `brand/` met de SVG-masters (alleen beeldmerk, woordmerk, horizontaal en gestapeld; kleur licht en donker, mono, zwart, wit), PNG's, favicons en een gebruiksnotitie (`brand/README.md`).
- Kop van de site: het logo in plaats van "$ westerweel.work" met de knipperende cursor; onder 350 px breed alleen het beeldmerk. De "$" voor de taalwissel is daarmee ook weg. Dit geldt voor alle pagina's, ook /nu/ (daar is alleen de kop geraakt).
- Favicon, apple-touch-icon en mask-icon: de site had er geen (404 op /favicon.ico). Nu `favicon.ico`, `favicon.svg`, 16 en 32 px PNG, `apple-touch-icon.png` en `safari-pinned-tab.svg` in `static/`.
- Smoke test: het logo staat in de kop van beide talen en van /nu/, de faviconbestanden bestaan en de kopieën in `static/` zijn gelijk aan de masters.

## 2026-12-26 (/code/: alleen welke apps)

- /code/ en /en/code/ op Marks mail van 25 december ("Op de /code moet enkel staan welke apps beschikbaar zijn met een bestaande code. Geen nummers noemen."): de pagina noemt nu alleen de apps waarin een bestaande code werkt (Bazibo en Cortibo, elk met een korte regel en de links naar website, Google Play en App Store) en een regel voor vragen (hallo@bazibo.nl). Weg: de prijs, de vorm van de code, de menupaden met versienummers, de apparatenregel, "In een app gekocht?", "Werkt je code niet?" en "Wat we bijhouden". Nieuwe titel "Waar je code werkt" / "Where your code works". Smoke test controleert dat geen prijs, aantal apparaten of koopwoord terugkomt.

## 2026-12-24 (/code/: cortibo.nl telt een code)

- /code/ en /en/code/, "Wat we bijhouden": de website cortibo.nl telt een code nu één keer per apparaat bij onze server, net als Bazibo (Cortibo #98, live 24 december). De Cortibo-apps voor Android, iPhone en iPad tellen nog niet mee: die controleren de code alleen op het toestel. Smoke test controleert beide zinnen.

## 2026-12-23 (Eén code voor al onze apps)

- Nieuwe pagina /code/ en /en/code/ (Mark, 23 december: "als mensen hun code opzoeken dan ook vermelden dat het bij andere apps te gebruiken is? En daar een page voor maken op westerweel.work?"): wat de Bazibo-code is, een kaart per app die de code echt neemt (Bazibo en Cortibo, met website, Google Play en App Store), waar je de code invult (letterlijke menupaden per platform), de apparatenregel (10 in Bazibo, 3 per andere app), wat te doen als hij niet werkt (hallo@bazibo.nl) en wat we bijhouden. Niet in het menu: de websites van Bazibo en Cortibo linken ernaar. Geen plaatjes, geen scripts, niets van anderen.
- Geen enkele app als voorbeeld in de lopende tekst (Mark, 24 december: "Niet 1 app noemen"): de intro zegt "Deze code werkt in meerdere apps van ons: hieronder zie je welke." (EN "This code works in several of our apps: you can see which ones below."), de apparatenregel zonder "zoals Cortibo". De kaarten per app blijven: dit is de pagina die laat zien welke apps.
- Stijl in `custom.css` (`.code-*`), zoals de kaarten op /nu/. Smoke test: beide pagina's, hreflang, geen inline stijl, niets van elders, alleen apps die de code nemen.

## 2026-12-22 (Bazibo: perspagina, App Store en vijf talen)

- Perspagina (NL + EN): meer dan 50 spelletjes, vanaf 3 jaar, vijf talen, link naar de App Store en de nieuwe spelletjes van december. Bij privacy staat dat een ingevulde code één keer wordt geteld, met een link naar de privacyverklaring van Bazibo. De regel over de grootte is weg: die klopt niet meer.
- Projectenpagina (NL + EN): de Bazibo-alinea noemt dezelfde aantallen, talen en de App Store. "Geen server" is vervangen door de code die één keer wordt geteld.

## 2026-12-09 (Bazibo: perspagina bijgewerkt)

- Perspagina (NL + EN) op Marks mail van 8 december ("Pers-pagina aub up to date houden met info en screenshots. ik zie oude plaatjes en de bubbleshooter is al lang niet meer een trekpleister"): 44 spelletjes, een blok "Nieuw in december" (Planeten, Gevoelens, Kaartpuzzel met de provincies, Kleurenkermis met z'n tweeën, Duits), talen NL/EN/DE, offline, ongeveer 5 MB, Android 1.17 op Google Play (de nieuwste spelletjes eerst op bazibo.nl), en eerlijk over iOS: nog niet in de Nederlandse App Store, Apple controleert eerst de aanbieder (DSA).
- Nieuwe screenshots van bazibo.nl (december 2026, 1170 × 2532) in static/press/bazibo/nl/, en/ en de/; Planeten, Gevoelens en Kleurenkermis vooraan. De oude vier (Bubbels schieten, Tijgers en geitjes, kleurplaten, startscherm, november) zijn weg.
- Projectenpagina (NL + EN): de Bazibo-alinea noemt de nieuwe spelletjes en Duits in plaats van Bubbels schieten voorop.

## 2026-12-03 (Bazibo: perspagina)

- Perspagina voor Bazibo (NL + EN) op /bazibo-pers/ en /en/bazibo-press/: verhaal, feiten, vier screenshots (static/press/bazibo/, gemaakt van bazibo.nl), eerdere media en contact. Voor journalisten in binnen- en buitenland; bazibo.nl zelf krijgt geen perspagina (Mark).
- Projectenpagina (NL + EN): Bazibo linkt naar Google Play en de perspagina.

## 2026-11-28 (/nu: top 5, korter)

- /nu/ en /en/now/: alleen de vijf projecten met de meeste activiteit in de laatste 7 dagen, in de volgorde die ratatoskr schrijft (ratatoskr #278); de rest staat onderaan op één regel ("Minder actief in de laatste 7 dagen: …"), gewone namen zonder links (Mark, 2026-11-28).
- Per project korter: de huidige fase met voortgangsbalk, hoogstens drie open punten (elk op twee regels afgekapt, met een "bezig"-tag als eraan gewerkt wordt, en "+N open punten meer" gelinkt naar de hele roadmap), één regel "Laatst: gemerged/commit · titel · datum" en de regel "In de maak". Doel en fasestrook zitten achter een native `<details>` ("doel en roadmap"), zonder JS.
- Review PR #43: de titel bij "Laatst" alleen als de generator er een geeft (alleen gemergde PR's in publieke repo's); "laatste dag" in enkelvoud; de projectnaam als verborgen tekst in "doel en roadmap" en "de hele roadmap" voor schermlezers; decoratieve tekens (▸ ▾ ▶ ○ ◐) worden niet voorgelezen; de uitklapknop is minstens 24px hoog; geen `title` meer op open punten, en alleen punten met een link worden op twee regels afgekapt; balk en telling blijven samen op smalle schermen.
- Intro (NL + EN): één zin over de top 5. Nieuwe i18n-strings `now_doing`, `now_gap_more`, `now_recent`, `now_recent_merged`, `now_recent_commit`, `now_more`, `now_roadmap_full`, `now_also`.

## 2026-11-17 (freelance en spreker)

- Home (NL + EN): "Site Reliability Engineer" in plaats van "SRE engineer" (ook in de site-beschrijving en de Person JSON-LD). Onder de intro een regel "Beschikbaar voor afgebakende opdrachten en talks." met knoppen naar diensten en spreker. "Geen LinkedIn cross-posts" is weg (Marks opdracht van 2026-11-17).
- Diensten / Services (NL + EN): drie kernaanbiedingen (soevereine platforms, ISO 27001 zonder papierwinkel, AI-agents in operations), elk met voor wie, wat je krijgt en een bewijsregel naar een bestaande post of project. Subsidies, SRE en spreken onder "Ook". De beschikbaarheid staat als TODO tot Mark kiest.
- Nieuwe pagina Spreker / Speaker (`/spreker/`, `/en/speaker/`, `translationKey: speaker`) in het menu: pitch, de vijf decks van /workshops/ als talks, onderwerpen, korte en lange bio, contact. Headshot, eerder gesproken, lengte en niveau staan als TODO (`class="todo"`). Workshops en spreker linken naar elkaar.
- Over / About (NL + EN): regel bovenaan over freelance werk en talks; "Site Reliability Engineer" in plaats van "SRE-engineer".
- Smoke test: spreker/speaker bestaan, zijn gepaard, staan in het menu en de home linkt ernaar.

## 2026-11-16 (Agents, skills & tools)

- Slides: *Agents, skills & tools* (EN) op /slides/agents-skills-tools/, gebouwd in tree-presentations; concept voor de talk van 3 december. Vermeld op de workshops-pagina (NL + EN).

## 2026-11-14 (Boekenclub: Platform Engineering en Observability Engineering)

- Boekenclub (NL + EN): twee nieuwe boeken, elk met slides en PDF: *Platform Engineering* (Fournier, Nowland) en *Observability Engineering* (Majors, Fong-Jones, Miranda). Inhoud uit Marks briefs van 2026-11-14, scores van Mark (mail, zelfde dag).
- "Nu aan het lezen": Seeking SRE en Building Secure and Reliable Systems (met link naar de online versie); de boekenclub-pagina kan nu meerdere boeken tonen. Een deck kan "Verder lezen" een eigen kop geven (Observability: "Zelf lezen").

## 2026-11-09 (Bazibo)

- Nieuwe post (NL + EN): "Jouw kind is geen datakoe" / "Your kid is not a data cow". Het verhaal achter Bazibo: reclame om de dertig seconden, zelf bouwen, geen tracking, een euro voor alles (Mark).
- Projectenpagina (NL + EN): Bazibo toegevoegd.

## 2026-11-04 (SRE engineer)

- Home en site-beschrijving (NL + EN): "Mark Westerweel — SRE engineer" in plaats van "Platform & DevOps consultant". Diensten / Services: nieuwe secties SRE en Spreker (Mark).

## 2026-11-04 (over mij)

- Over / About (NL + EN): huidige rol als SRE-engineer bij Schiphol; het Common Ground-werk staat nu als "daarvoor" (Mark).

## 2026-11-04 (deck: PDF voor LinkedIn)

- `scripts/slides_pdf.py`: PDF van een deck onder `static/slides/`, één pagina per slide (1920×1080, ~2 MB). Voor "Context is alles" in NL en EN, gelinkt op de workshops-pagina. De beschrijving daar volgt de correctie: van een MCP die agents naar de kennisbank stuurt (Mark).

## 2026-11-04 (post en deck: context is alles, MCP)

- Post en deck "Context is alles" (NL + EN): met de MCP ingeladen maakt het niet uit waar je een sessie start of waarvoor je het patroon gebruikt; de hub staat niet meer in die passage. De tekening in de deck heeft de MCP in het midden (Mark).

## 2026-11-04 (deck "Context is alles")

- **Deck** `static/slides/context-is-alles/` (NL en EN, 17 slides), gebouwd in tree-presentations (`python3 build.py context-is-alles`, daarna `rsync -a --delete dist/context-is-alles/ static/slides/context-is-alles/`). Tien eigen pentekeningen; LinkedIn-cover `cover.jpg`. Staat bovenaan de workshops-pagina, met een link naar de blogpost (PR #25).
- Dia 4 en 5 en de hub-tekening volgen de correctie van de blogpost: het antwoord is een MCP die de agent naar de kennisbank stuurt; de hub is de coördinator waar een sessie start.

## 2026-11-04 (post: context is alles, correctie)

- "Context is alles" (NL + EN): het antwoord is een MCP die je inlaadt en die de agent naar de kennisbank stuurt; de hub is de coördinator waar een sessie start. De P.S. zegt nu dat er thuis geen grote lokale modellen draaien (de hardware is er nog niet), wel hele kleine, gespecialiseerde modellen (Mark).

## 2026-11-04 (post "Context is alles")

- **Nieuwe post** "Context is alles" / "Context is everything" (`content/{nl,en}/posts/2026-11-04-*`, `translationKey: context-is-alles`). Van de docs-hub met stap 0 via een hook, via het eigen ecosysteem (handbook, habitat, ratatoskr), naar SREna als lokale SRE-agent in de evaluatiefase. Sluit aan op de post over levende documentatie van 2026-07-14.
- Bewust generiek: geen werkgever, applicaties, modelnamen of meetcijfers (Mark). De alinea over goud/zilver/brons-annotatie is letterlijk van Mark.

## 2026-11-02 (boekenclub, Engels en download)

- **Engelse versie** op `/en/bookclub/` (Mark: "ik mis de engelse parity"), met dezelfde `translationKey`s en een menu-item "book club". De vaste teksten van de decks staan nu in `i18n/`. De uitzondering in de smoke test voor de boekenclub is weg: NL en EN moeten beide bestaan.
- **Downloadknop voor de PDF** op de boekenclub-pagina en op elk deck ("PDF ↓", niet zichtbaar in de PDF zelf), voor LinkedIn. `scripts/boekenclub_pdf.py --publish` zet de PDF in `static/boekenclub/pdf/`.
- Becoming SRE, slide 3: "Wat ik ermee doe" is "SLO's baseren we op de eindgebruiker." Slide 4: "niet alleen wie verantwoordelijk is, maar wie dat ook voelt" (Mark).

## 2026-11-01 (boekenclub, kleinere PDF)

- De PDF was 13,7 MB: een CSS-filter en -masker op de bomen lieten Chromium elke slide als grote PNG insluiten. Sepia en de vervaagde randen zitten nu in de JPEG's zelf; de PDF is ~1,5 MB.
- "Verder lezen" bij Becoming SRE: ook *Seeking SRE*, *SRE with AIOps*, *Building Secure and Reliable Systems* en *Platform Engineering* (Mark).

## 2026-11-01 (boekenclub, juiste boek)

- Het eerste boek is *Becoming SRE* (David N. Blank-Edelman, O'Reilly, 2024), niet *Seeking SRE*: Mark corrigeerde dat. Bestand en URL heten nu `becoming-sre`; `/boekenclub/seeking-sre/` stuurt door (301, `static/_redirects`). Becoming SRE staat niet meer onder "verder lezen". De vier voorbeelden ("Uit het boek") komen van Mark; een hoofdstuk staat er alleen bij waar de inhoudsopgave van Becoming SRE het onderwerp noemt (hfst. 2, hfst. 12).

## 2026-11-01 (boekenclub, feedback)

- `/boekenclub/` is a normal site page now (header, menu, one entry per book with its score, for whom and a link to the slides) instead of a deck (Mark: "dat mag site zijn, met link naar de slides"). The book decks are unchanged.
- An insight slide can carry a concrete example from the book (`nugget`, optional `chapter`), shown as "Uit het boek"; with an example the slide's text is set slightly smaller. `scripts/boekenclub_pdf.py` now fails when text runs into the footer or off the slide.

## 2026-11-01 (boekenclub)

- **Boekenclub** op `/boekenclub/` (alleen NL, bewust): de sectie is zelf een staand deck (1080×1350). Elk boek is één bestand in `content/nl/boekenclub/` met een eigen deck. Eerste boek: *Seeking SRE*. Stijl uit tree-presentations, met negen nieuwe boomstudies (public domain/CC0, nagekeken op Commons, zie `CREDITS.md`). PDF-export via `scripts/boekenclub_pdf.py` (Playwright). Menu-item "boekenclub". De smoke test slaat `content/nl/boekenclub/` over bij de NL/EN-pariteit en controleert de decks zelf (7–9 slides, geen TODO, geen inline style).

## 2026-10-30 (licence)

- Projects page (NL + EN): wordsworth and habitat are MIT-licensed (their LICENSE files say so), not EUPL-1.2 as the page said.

## 2026-10-30 (stale names)

- `data/renames.yml`: names that changed (Boomhuis → Ratatoskr, coordinator → odin) and parked projects. `scripts/test-site.sh` fails when an old name comes back on a standing page (blog posts keep the name of their day; a mention after "eerder"/"formerly" is allowed). ratatoskr's weekly `site_freshness.py` reads the same file.

## 2026-10-30

- **`/nu/` en `/en/now/` herzien** (Mark: "de fase en de roadmap, high-level, en wat de gap is tot het klaar is"): per project het doel, een fasestrook (gedaan, huidig, volgend), de voortgang naar "klaar" voor de huidige fase en de gap (de open punten), uit de `docs/reference/roadmap.yml` van elk project. De wijzigingen in de maak staan nog op één regel. "Wacht op Mark" en "vast" staan niet meer op de pagina; die gaan dagelijks per mail. Voortgang is een native `<progress>` (geen inline styles, CSP). Smoke test aangepast.
- Projects page (NL + EN): "Boomhuis" is now called Ratatoskr, with the old name in brackets; the repository is public, so the "private repo" sentence goes and a code link comes in, plus one line on the agent factory odin runs from it.

## 2026-10-28 (overzicht /nu/)

### Added
- **`/nu/` en `/en/now/`**: een gegenereerd overzicht van waar ik aan werk:
  wacht op Mark (met wat er gebeurt zonder antwoord), wat vastzit, en per
  project wat er in de maak is en wat er deze week is opgeleverd. Rendert
  `data/status.json`, dat ratatoskr elke twee uur uit feiten bouwt
  (`orchestrator/status_site.py`). Layout `layouts/_default/now.html`, stijl in
  `custom.css` (geen inline styles, i.v.m. de CSP), menu-item "nu" / "now".
- Smoke test dekt beide pagina's, het hreflang-paar, de generatietijd en
  het ontbreken van inline styles.

## 2026-10-20 (zestiende pass — NL/EN rechtgezet, NLnet eruit)

### Fixed
- **RSS-links per taal.** Footer en social-icoon wezen op de Engelse site
  naar de Nederlandse feed (`/posts/index.xml`); footer en `socialIcons`
  staan nu per taal onder `[languages.<lang>.params]`.
- **Feedtitels.** PaperMods `rss.xml` had hardcoded Engels ("Home on …",
  "Recent content in …"), ook in de NL-feeds. Kopie in `layouts/rss.xml`
  met site-titel voor de home-feed en vertaalde beschrijving via `i18n/`.
  Re-sync bij een theme-bump, net als `header.html`.
- **Taalknop** toont "English" / "Nederlands" in plaats van "En" / "Nl"
  (`displayFullLangName`).
- **404** toonde alleen "404"; nu per taal een korte tekst met links naar
  home en blog (`layouts/404.html`, stijl in `custom.css`, geen inline styles
  i.v.m. de CSP).
- **Slidedeck ai-zijn-net-mensen**: achtergronden via CSS-klassen in plaats
  van inline `style` (de site-brede CSP geldt ook op `/slides/*`, naast de
  slides-CSP) en versie-hash op css/js tegen een gecachete oude stylesheet.

- **CSP op `/slides/*`**: de site-brede CSP wordt daar nu losgekoppeld
  (`! Content-Security-Policy` in `_headers`), zodat alleen de slides-CSP
  geldt. Voorheen golden beide en braken inline styles/scripts van de
  bestaande decks (docker-101, claude-shift-left).

### Changed
- **NLnet eruit.** Over-pagina: "NLnet-aanvragen" → "subsidieaanvragen (MIT,
  WBSO, innovatiebudgetten)". Diensten: de NLnet NGI Zero-regel vervangen
  door MIT-aanvragen; WBSO en Innovatiebudget stonden er al. Beide talen.
  De eerste blogpost (mei) noemt NLnet nog; die blijft als historisch stuk.

## 2026-10-20 (vijftiende pass — deck "AI zijn net mensen")

### Added
- Slidedeck **"AI zijn net mensen *(maar dan anders)*"** onder
  `/slides/ai-zijn-net-mensen/`, NL en EN in één pagina met taalwissel
  (`?lang=en` opent de Engelse versie). Gebouwd met de eigen
  presentatiebouwer (repo `tree-presentations`); dit is de build-output.
  Geen requests naar derden (font zelf gehost), dus het past binnen de
  bestaande `/slides/*`-CSP. Met og-tags en `cover.jpg` voor de
  LinkedIn-preview. Achtergronden zijn public domain/CC-tekeningen van
  Wikimedia Commons, met bronvermelding op de laatste slide.
- Vermeld op de workshopspagina in beide talen.

## 2026-09-08 (veertiende pass — huisregel herzien)

### Changed
- **Huisregel over meten** herzien op vier plekken: de slotzin van beide
  netnl-posts en de projectensectie in beide talen. Oud: "meet alleen hosts
  die je zelf beheert of waarvoor je expliciet toestemming hebt". Die
  formulering was te absoluut om waar te zijn — Internet.nl is een publieke
  dienst waar iedereen elk domein mag testen, en Forum Standaardisatie meet
  zelf elk half jaar circa 12.000 overheidsdomeinen en publiceert de uitkomst
  per domein. De oude zin verbood dus iets dat de dienst zelf uitnodigt.
  Nieuw: eigen hosts vrij, die van een ander alleen waar de meting er een is
  die de beheerder al uitnodigt, én expliciet "één run, geen lus" plus "een
  uitslag over andermans domein is geen auditbevinding" — de twee dingen die
  de oude zin impliceerde zonder ze te zeggen. Zelfde wijziging in de repo
  internetnl-cli (commit ee1bf98), waar de volledige onderbouwing staat.

## 2026-09-05 (dertiende pass — netnl-post en projectenpagina bijgewerkt)

### Added
- Nieuwe post **"De handleiding volgen was precies het probleem"** (NL) /
  **"Following the manual was exactly the problem"** (EN),
  `translationKey: internetnl-selfhosting-traps`, gepubliceerd
  (`draft: false`). De vier valkuilen bij het zelf draaien van een
  Internet.nl batch-instance, elk met de exacte foutmelding erbij: de
  `IPV4_IP_PUBLIC`-variabele die tegelijk de SNAT-bron van het
  Docker-netwerk is en zo al het uitgaand verkeer sloopt, de certbot in
  webserver-image 1.11.3 die niet opstart (josepy/pyOpenSSL, `X509Req`)
  waardoor certificaten stil verlopen, de `-ti` in `compose.sh` die
  `ssh -tt` vereist, en de gestrande netwerk-ID na hercreatie. Opent met
  de audit-invalshoek (pas-toe-of-leg-uit, NIS2/ENISA: aantonen kan niet
  met een screenshot) en sluit met wat het zegt over documentatie die
  technisch klopt maar de code-ontwerpfout erft. Kruislinkt naar de
  living-documentation-post. Bewust niet-klagerig van toon: Internet.nl
  is een goed en goed-gedocumenteerd project, en dat staat er ook.

### Changed
- **Projectenpagina** (NL en EN): de `internetnl-cli`-sectie heet nu
  **netnl** en beschrijft de hele keten in plaats van alleen de CLI —
  eigen batch-instance op een VPS over een tailnet, facade met tenants,
  limieten en auditspoor, GitHub Action als CI-gate, automatische
  sleutel-uitgifte via de koffie-webhook, en de dagelijkse zelfmeting. Die
  meting verwijst naar de demopagina in plaats van vaste percentages te
  noemen — cijfers in een post verouderen, de demo niet. Het punt dat één
  domein er met opzet slechter af komt blijft staan, mét uitleg. Links naar
  de demo, de valkuilen-pagina en de donatielink toegevoegd; licentie (MIT)
  vermeld.

## 2026-07-14 (twelfth pass — living-documentation post)

### Added
- Nieuwe post **"Documentatie die liegt is erger dan geen documentatie"** (NL)
  / **"Documentation that lies is worse than no documentation"** (EN),
  `translationKey: living-docs-gates`, gepubliceerd (`draft: false`). Essay over levende
  documentatie: docs-contract (owner + last_reviewed, docs in dezelfde PR),
  pre-push/CI-gates (contract-check, uitvoerbare doc-claims, freshness-gate,
  linkcheck, automatische drift-issues) en een read-only MCP-server die agents
  grondwaarheid mét herkomst geeft. Bewust geanonimiseerd: geen werkgever-,
  klant- of platformnamen. Gaat live bij de eerstvolgende push naar main.

## 2026-06-18 (eleventh pass — workshops / slidedecks)

### Added
- Nieuwe sectie **workshops** (NL + EN), `translationKey: workshops`.
  Tweetalige overzichtspagina (`/workshops/`, `/en/workshops/`) met
  menu-entries in beide talen (`hugo.toml`, `weight = 25`, tussen
  blog/diensten en about). (In dezelfde sessie eerst kort "presentaties"
  genoemd, daarna hernoemd naar "workshops".)
- Eerste deck: **Docker — van image naar registry**, een self-contained
  reveal-style HTML-presentatie (CRT/phosphor-stijl, keyboard- + tap-navigatie)
  op `static/slides/docker-101/index.html` → serveert verbatim op
  `/slides/docker-101/`. Decks staan bewust in `static/` (niet als Hugo-content):
  Cloudflare/Caddy serveren ze byte-voor-byte, dus online identiek aan lokaal
  openen. De overzichtspagina is de tweetalige content-laag; de decks zelf
  vallen daardoor buiten de NL/EN-pariteitscheck (deck-inhoud kan eentalig zijn).

### Notes
- Het Docker-deck laadt JetBrains Mono via de Google Fonts CDN — de enige
  externe afhankelijkheid. Valt netjes terug op `ui-monospace` als het CDN
  geblokkeerd/offline is. Kan op verzoek gevendord worden voor volledig
  zelfstandig + privacyvriendelijk ("boring & auditable").

## 2026-06-17 (tenth pass — post over output-veiligheid vs datavertrouwelijkheid)

### Added
- Nieuwe post (NL + EN, `translationKey: output-safety-vs-data`), **gepubliceerd**
  (`draft: false`): "Ricine breekt je model. Je data niet." / "Ricin breaks
  your model. Not your data." Kern: het misverstand dat een model dat ricine
  weigert (output-veiligheid / guardrails) ook je data beschermt
  (datavertrouwelijkheid) — twee losse mechanismen. Behandelt pretraining vs
  post-training, de twee-assen-framing (as 1 = belandt data in de *gewichten*,
  as 2 = verlaat data je *pand*), fine-tuning vs RAG vs in-context tegen die
  assen, inference ≠ training maar logging wél, tier/ZDR/DPA/DPIA, het
  Shadow-AI-risico van consumer-accounts, de Reddit-zaak (memorisatie), de
  NYT-retentie-uitspraak (Enterprise/ZDR/EU vielen erbuiten; bevel inmiddels
  grotendeels teruggedraaid), en lokale modellen als de echte ontsnapping.
- Bronlinks toegevoegd: Anthropic privacy + Constitutional Classifiers
  (paper + explainer), OpenAI enterprise-privacy + NYT-respons, secureprivacy.ai
  (feedbackknop-opt-out), bbycroft.net/llm + 3Blue1Brown.
- Gebaseerd op een geanonimiseerd klantgesprek (gereguleerde sector), met
  expliciete toestemming. Anonimisering aangescherpt in de herschrijving —
  geen herleidbare details.
- Begeleidende LinkedIn-post (kortere variant, links in eerste reactie)
  los aangeleverd buiten de repo.

### Verified
- `scripts/test-site.sh`: 45 passed, 0 failed (NL↔EN parity + hreflang).

## 2026-06-15 (ninth pass — post over gecureerde skillsets)

### Added
- Nieuwe post (NL + EN, `translationKey: curated-skillsets`):
  "Gecureerde, deelbare skillsets voor AI-agents" /
  "Curated, shareable skillsets for AI agents". Kern: een agent-skill is
  maar een markdown-bestand, dus het bestaansrecht zit in de curatie —
  draft → judge → promote → refine, ondertekend met provenance — en in
  deelbare skillsets (tags als query) met een read-only MCP-server als
  toekomstplan. Concreet voorbeeld: de `owasp-security`-skill door de
  pipeline gehaald (judge 0.87, herkomst-as gerefined naar 0.85).
- Gepubliceerd (`draft: false`) na review.

### Verified
- `scripts/test-site.sh`: 45 passed, 0 failed (NL↔EN parity + hreflang).
- `hugo -D` rendert beide posts; taaltoggle paart ze via `translationKey`.

## 2026-05-18 (eighth pass — uitbreiding cooldown-post naar Python)

### Changed
- Beide cooldown-posts uitgebreid van npm/pnpm/bun-only naar
  npm/pnpm/bun + uv + pip coverage. Aanleiding: uv 0.9.17 (dec 2025)
  voegde `[tool.uv].exclude-newer` toe; pip 26.1 (apr 2026)
  voegde `--uploaded-prior-to` toe. De claim "PyPI heeft geen
  equivalent van `min-release-age`" in de "Wat het niet is"-sectie
  was sinds eind 2025 niet meer correct — vervangen door de échte
  resterende gaps (poetry/pipenv, registry-compromise, IDE-extensies).
- Titel: "Drie regels config tegen npm supply-chain attacks" →
  "Vijf regels config tegen supply-chain attacks (npm + PyPI)".
  Tabel uitgebreid met uv en pip rijen + versie-vereisten. Intro
  noemt nu het LiteLLM PyPI-incident (maart 2026, 119k+ downloads
  in 2u32min) als concrete aanleiding voor de Python-kant. CI-env-vars
  uitgebreid met `UV_EXCLUDE_NEWER` en `PIP_UPLOADED_PRIOR_TO`.
  Override-flow + implementatie-link tellen nu 5 ipv 3 keys.
- Tags: `pypi` toegevoegd op beide posts.
- Geen wijzigingen aan slug of `translationKey` ("npm-supply-chain-cooldown")
  — pre-existing URL blijft werken, RSS-readers krijgen geen
  duplicate-entry.

### Tested
- `hugo --gc --minify` schoon, geen warnings.
- `bash scripts/test-site.sh` → 45/45 assertions pass, inclusief
  NL/EN translationKey parity-check.

### Fixed
- Taal-correctie in NL post: "routineus" (calque van Engels "routine"
  — in NL betekent het "uit gewoonte / mechanisch", niet "alledaags")
  → "bekend"; "malicious" → "kwaadaardig" in alle Nederlandse zinnen
  (4 voorkomens: summary, intro, CI-pipeline-zin, mechanisme-paragraaf).
  EN post ongewijzigd — "malicious" is daar het correcte Engelse woord.

## 2026-05-18 (seventh pass — npm supply-chain cooldown post)

### Added
- `content/nl/posts/2026-05-18-npm-supply-chain-cooldown.md` en
  `content/en/posts/2026-05-18-npm-supply-chain-cooldown.md` —
  parallelle NL/EN post over de 7-daagse package-manager cooldown
  als goedkope mitigatie voor npm supply-chain attacks. Shared
  `translationKey: "npm-supply-chain-cooldown"` zodat de language
  switcher ze pairt. Tags: `security`, `supply-chain`, `npm`,
  `devops`. Linkt naar de implementatie in
  [`MWest2020/workstation-security`](https://github.com/MWest2020/workstation-security)
  (`common/install-pm-cooldown.sh` + `docs/supply-chain-cooldown.md`),
  die op 2026-05-18 v1.0.0 hit.

### Tested
- `hugo --gc --minify` schoon (NL 31 pages, EN 29 pages,
  geen warnings).
- `bash scripts/test-site.sh` → 45/45 assertions pass, inclusief de
  NL/EN translationKey parity-check.

### Changed
- Beide cooldown-posts: `### Feedback`-sectie toegevoegd onderaan met
  link naar workstation-security issues + mailto. Eerste post met een
  expliciete CTA — sluit aan op de v1.0.0-release-flow.

## 2026-05-17 (sixth pass — translation parity + cleanup)

### Added
- `content/en/posts/2026-05-17-claude-code-from-your-phone.md` —
  English translation of the mobile-Claude-Code post. Same structure,
  same links, same `translationKey: "mobile-claude-code"` so the
  language switcher pairs them.
- `translationKey:` added to every existing content file that lacked
  one: `_index.md` (home), `posts/_index.md`, both `2026-05-14`
  posts, and the NL mobile post. Values picked to be stable and
  language-neutral (`home`, `posts`, `first-post`, `mobile-claude-code`).
- `archetypes/posts.md` now scaffolds an empty `translationKey: ""`
  in new posts, with a comment reminding the author to keep the
  value identical between NL and EN.

### Tested
- `scripts/test-site.sh` extended with two new content-parity checks
  (45 total assertions now):
  - every `content/**/*.md` declares a non-empty `translationKey`
  - the set of translationKey values in NL equals the set in EN
  Adding a post in one language without the other now fails the
  smoke test before commit.

### Removed
- `static/robots.txt`. Shadowed by Hugo's autogenerated robots.txt
  (because `enableRobotsTXT = true`); was dead code. Hugo emits an
  equivalent file at `/robots.txt` automatically.

## 2026-05-17 (fifth pass — SEO basics)

### Added
- `layouts/_partials/extend_head.html`: Person JSON-LD schema on the
  home page and both about pages. Includes `sameAs` to GitHub and
  LinkedIn so search engines can resolve "Mark Westerweel" → this
  site as the canonical identity. Skipped on service / post pages
  (those keep PaperMod's BlogPosting schema).
- `hugo.toml`: `Author = "Mark Westerweel"` in `[params]`. Fills the
  previously-empty `<meta name=author>` tag site-wide and lets
  PaperMod attach an author Person to BlogPosting schemas it
  generates.

### Tested
- `scripts/test-site.sh` extended: meta author non-empty site-wide,
  Person schema (with sameAs) present on home + about (NL+EN), Person
  schema NOT bleeding to service / post pages, sitemap index +
  per-language sub-sitemaps cover the key pages, robots.txt allows
  all and references the sitemap. 43 assertions total.

### Action required (outside the repo)
- Submit `https://westerweel.work/sitemap.xml` to **Google Search
  Console** (Property → Sitemaps) so initial indexing is faster than
  organic crawl. Same for Bing Webmaster Tools if you care.
- LinkedIn / GitHub profiles should ideally link back to
  `https://westerweel.work` somewhere visible (reciprocal `sameAs`).

### Known limitation
- `static/robots.txt` is currently shadowed by Hugo's autogenerated
  one (because `enableRobotsTXT = true`). Behaviour is correct but
  the static file is dead code — left in place rather than removed
  in this commit; clean up separately if desired.

## 2026-05-17 (fourth pass — first real post)

### Added
- `content/nl/posts/2026-05-17-claude-code-via-mobiel.md` (NL, draft).
  How the homelab option for using Claude Code from a phone is built:
  Proxmox LXC, Tailscale, tmux (multi-device shared sessions are the
  killer feature), per-device SSH keys, IaC for provisioning. No
  machine-specific paths, hostnames, IPs, or container IDs from the
  homelab repo leaked into the post — all generalised. EN translation
  deferred.

## 2026-05-17 (third pass — editorial)

### Changed
- `diensten.md` + `services.md`:
  - Dropped `(kubeadm, k3s, managed)` parenthetical from the Kubernetes
    bullet. It alienated non-tech clients and read as fluff to the ones
    who would have recognised it.
  - Added a WBSO bullet under funding work: "technische onderbouwing
    die de RVO-toets doorstaat". Renamed section heading from
    "subsidie-trajecten" → "subsidies" (NL) and "grant work" →
    "funding" (EN) to fit WBSO (a tax credit, not a grant).
  - Replaced the vague "Begin altijd met een gesprek — dan een spec,
    dan pas code." with "Ik denk, ik test, ik doe. Voor code:
    spec-driven development." (and the EN parallel). Describes how
    the work actually happens, not a sales-y intro.
- `about.md` (NL + EN):
  - Removed "Sinds 2026 onafhankelijk, als DevOps-consultant." /
    "Independent DevOps consultant since 2026." — redundant given
    the rest of the page.
  - "Open source, open standaarden, open haven." → "Open source."
    Same for EN. "Open haven" was meaningless; "open source" already
    implies more than a public GitHub repo.

### Deferred
- Tender / public-procurement bid work as a service line — left out
  pending confirmation that this is work the owner does. Easy to add
  as a separate bullet under the funding section.

## 2026-05-17 (second pass)

### Fixed
- `/en/about/` returned 404. Same root cause as the earlier services
  bug: `nl/about.md` AND `en/about.md` both carried `url: "/about/"`,
  causing a path collision that dropped the EN copy. Removed the EN
  override and added matching `translationKey: "about"` to both files.
- Header language toggle linked to `/en/` (language home) regardless of
  the current page. PaperMod's `_partials/header.html` hard-codes
  `site.Home.Translations`; overridden at `layouts/_partials/header.html`
  to prefer the current page's `.Translations`, with a fallback to the
  home for pages without a translation (tag pages, etc.). The override
  is a verbatim copy of the PaperMod file with one block patched —
  re-sync when bumping the PaperMod submodule.
- `layouts/partials/extend_footer.html` moved to
  `layouts/_partials/extend_footer.html`. PaperMod 0.146+ uses Hugo's
  new `_partials/` lookup; the old location was silently ignored, which
  is why the cookie banner disappeared after the previous theme bump.

### Changed
- Bumped the cookie-banner `localStorage` key from `cookieAck` to
  `cookieAck-v2` so previously-dismissed visitors (including the owner)
  see the typed banner again after the failed shell experiment.

### Added
- `scripts/test-site.sh` — bash smoke test. Builds the site, asserts
  expected pages render, that hreflang pairs are wired, that the
  header lang-menu points at translations (not the language home),
  and that the cookie banner partial is present on both home pages.
  Run with `bash scripts/test-site.sh`. Exits non-zero on first
  failure. Intended as a pre-push check.

## 2026-05-17

### Reverted
- The interactive "visitor shell" expansion of the cookie easter egg
  (commit `4efcfac`) caused the page to freeze in production. Reverted
  to the simple typed-out banner from `a338621`.

### Fixed
- Language switcher between `/diensten/` and `/services/` returned 404.
  Two problems: (1) the pages had no shared `translationKey`, so
  PaperMod couldn't pair them as translations; (2) `services.md`
  carried `url: "/services/"` which forced the EN page to render at
  root `/services/` instead of `/en/services/`, while the menu link
  resolved to `/en/services/`. Added matching `translationKey: "services"`
  to both files and dropped the URL override.

### Changed
- `content/nl/diensten.md`: tightened wording per editorial review.
  Kubernetes line now lists concrete distros, Compliance section drops
  ISO 27001 framing in favour of approach-based bullets, "stack"
  swapped for "praktijk" (audit audience).
- `content/en/services.md`: synced to mirror the new NL content.
- `hugo.toml`: moved `homeInfoParams` from global `[params]` into
  per-language `[languages.<lang>.params.homeInfoParams]` so the home
  intro flips with the language switcher.

## 2026-05-16

### Added
- `layouts/partials/extend_footer.html` — terminal-style "cookies" easter egg
  shown once per browser, dismissable via × or `Esc`, persisted in
  `localStorage` under `cookieAck`. NL/EN aware via `<html lang>`.
  Not a consent dialog — the site sets no tracking cookies and loads no
  third-party trackers; this is purely an easter egg that states that fact.
- `CLAUDE.md` — guidance for Claude Code working in this repo.

### Changed
- `.gitignore`: added defense-in-depth patterns for secrets (`.env`,
  `.env.*`, `*.pem`, `*.key`, `*_rsa`, `*.crt`). No such files exist
  today; this is preventative.
- Bumped pinned Hugo from `0.139.0` → `0.146.0` in `README.md` and
  `.github/workflows/deploy-pages.yml.example`. PaperMod (current submodule
  HEAD) now requires Hugo ≥ 0.146.0 because it migrated to Hugo's new
  `_partials/` layout lookup. Building with 0.139.0 fails with
  `partial "head.html" not found`.

### Action required (outside the repo)
- Update **Cloudflare Pages** project env var `HUGO_VERSION` from `0.139.0`
  to `0.146.0` (Dashboard → Pages → project → Settings → Environment
  variables). Without this the production build will fail / serve stale.
- Attach custom domains `westerweel.work` and `www.westerweel.work` to the
  Cloudflare Pages project (Dashboard → Pages → project → Custom domains).
  DNS records are created automatically.
