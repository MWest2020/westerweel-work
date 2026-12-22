---
title: "Projecten"
translationKey: "projecten"
summary: "Eigen projecten: soevereine tooling, een agent-ecosysteem op eigen hardware, en meetbaar internet."
---

Eigen werk, naast het consultancy-werk. Gemene deler: open source waar het
kan, eigen hardware waar het moet, en saai-maar-auditeerbaar boven slim.

## Wordsworth — soevereine PII-straat

Een documentstraat die overheidsdocumenten omzet in een doorzoekbaar,
privacy-veilig corpus: ingest → pseudonimisering → indexering → hybride
zoeken en vraag-antwoord, alles self-hosted (PostgreSQL, OpenSearch, lokale
LLM via Ollama, S3-compatibele object-store) — er verlaat geen document en
geen modelaanroep het eigen ijzer.

De pseudonimisering is **omkeerbaar met sleutel-gated reveal**: detectie
draait deterministisch (BSN-elfproef, IBAN mod-97) plus ML-entiteiten,
waarden worden vervangen door stabiele tokens, en alleen wie een geldige
grant *én* de cryptografische sleutel heeft, kan per PII-type onthullen.
De index bevat nooit klare persoonsgegevens; de append-only audittabel is
tegelijk de state machine van de pijplijn. Envelope-encryptie via OpenBao
Transit; fail-closed bij elke twijfel.

- **Demo (synthetische data):** [mwest2020.github.io/wordsworth-demo](https://mwest2020.github.io/wordsworth-demo/)
- **Code:** [github.com/MWest2020/wordsworth](https://github.com/MWest2020/wordsworth) (MIT)

## Bazibo — spelletjes zonder reclame

Meer dan 50 spelletjes voor kinderen vanaf 3 jaar, zonder reclame en
zonder tracking. Nieuw in december: Planeten, Gevoelens, de provincies als
kaartpuzzel en Kleurenkermis met z'n tweeën. Verder klok kijken, letters,
puzzels, bordspellen, kleurplaten, aankleden en muziek. In het Nederlands,
Engels, Duits, Frans en Spaans (in het Frans en Spaans nog zonder de
woordspelletjes).

Geen account, geen cookies. De voortgang staat op het toestel zelf; alleen
een ingevulde code voor de volledige versie wordt één keer geteld
([privacyverklaring](https://bazibo.nl/nl/privacy/)). Elk spel heeft een gratis stuk; voor één euro, eenmalig, krijg je
alles. Het verhaal erachter: [Jouw kind is geen datakoe](/posts/2026-11-09-jouw-kind-is-geen-datakoe/).

- **Spelen:** [bazibo.nl](https://bazibo.nl), [Google Play](https://play.google.com/store/apps/details?id=work.westerweel.bazibo) of de [App Store](https://apps.apple.com/nl/app/id6842174422)
- **Code:** [github.com/MWest2020/bazibo](https://github.com/MWest2020/bazibo) (MIT)
- **Pers:** [perspagina](/bazibo-pers/)

## Ratatoskr — en het patroon erachter

Ratatoskr (eerder "Boomhuis") is de communicatielaag van mijn agent-ecosysteem: een zelf-gehoste
[buzz](https://github.com/block/buzz)-relay (Nostr-protocol) met kanalen
waarin ik en een handvol chat-native agents — bouwer, reviewer, architect,
marketing — asynchroon samenwerken. Elke identiteit (mens én agent) heeft een
eigen sleutelpaar; alles is doorzoekbaar en auditeerbaar; bereikbaar alleen
via het eigen tailnet. Odin, de hub, laat er ook de agent-fabriek draaien:
voorstellen schrijven, laten bouwen in habitat en uitrollen op de homelab.
Code: [github.com/MWest2020/ratatoskr](https://github.com/MWest2020/ratatoskr).

Het patroon: **scheid de lagen, en geef elke laag één taak.**

1. **Git is de waarheid.** Code, verdicts en audit-sporen leven in git.
   Chatberichten zijn coördinatie en spiegel — nooit gezaghebbende state.
2. **Executie zit in een kooi.** Agents die code bouwen draaien als
   Kubernetes-Jobs met deny-by-default allowlists per rol
   ([habitat](https://github.com/MWest2020/habitat), MIT), zonder
   toegang tot de relay of tot secrets. Communicatie en uitvoering raken
   elkaar alleen via git.
3. **Kennis heeft één vaste plek.** Eén repo
   ([handbook](https://github.com/MWest2020/handbook)) is de inventaris en
   het startpunt; documentatie aggregeert dáár, niet in elke chat opnieuw.
4. **Identiteit is een sleutelpaar, geen accountnaam.** Agents zijn
   relay-leden met eigen keys, rollen en kanaal-rechten — toevoegen,
   roteren en intrekken zijn gewone, auditeerbare operaties.
5. **Zacht advies, harde grenzen.** Wat een agent *hoort* te doen staat in
   conventies; wat een agent *niet mag* wordt afgedwongen op de
   runtime-grens. (Waarom dat onderscheid ertoe doet:
   [de shift-left-sessie](/slides/claude-shift-left/).)

Geen platform gekocht, geen SaaS: een relay, een cluster, een paar repo's en
strakke afspraken. Het schaalt niet naar duizend man — het hoeft maar naar
één mens en een handvol agents.

## Homelab — het ijzer onder alles

Alles hierboven draait op drie mini-pc's thuis: een Kubernetes-cluster dat
met de hand is opgebouwd ("the hard way"), zodat elk onderdeel begrepen is in
plaats van geërfd. Het cluster wordt beheerd via **GitOps**: Argo CD rolt uit
wat in git staat, en wat niet in git staat, bestaat niet. Secrets staan
versleuteld in de repo (SOPS) of buiten git, nooit leesbaar.

Erop draaien PostgreSQL (CloudNativePG), een S3-compatibele object-store
(SeaweedFS, met Object Lock), een sleutelkluis (OpenBao), lokale modellen en
de agents van habitat als Kubernetes-Jobs. Toegang loopt via een tailnet; wat
publiek moet, gaat via een tunnel, zonder open poorten. Elke ingreep heeft een
runbook, en een storing krijgt een verslag met de gemeten uitval.

- **Code en runbooks:** [github.com/MWest2020/homelab](https://github.com/MWest2020/homelab)

## netnl — meetbaar internet, in bulk

Een command-line client voor de **batch-API van
[Internet.nl](https://internet.nl)**: test een hele vloot domeinen op IPv6,
DNSSEC, RPKI en TLS in plaats van één domein per browser-tab. Submit een
hostlijst, poll tot de run klaar is (hervatbaar na een dichtgeklapte laptop),
en krijg het resultaat als diffbare tabel of JSON voor pipelines. Er zit een
GitHub Action bij, zodat je build faalt zodra je score zakt — een CI-gate op
je eigen standaarden-compliance in plaats van een screenshot in een
auditmap.

Huisregel: **meet je eigen hosts vrij, die van een ander alleen waar de
meting er een is die de beheerder al uitnodigt** — en dan één keer, niet in
een lus.

De batch-API vraagt een account, en dáár haakt bijna iedereen af. Daarom
draait er inmiddels een complete keten: een eigen batch-instance op een VPS,
bereikbaar over een tailnet, met daarvoor een **facade** in het homelab die
tenants, limieten en een auditspoor regelt. Wie meebetaalt aan de stroom
krijgt automatisch een sleutel gemaild; de webhook mint hem, verstuurt hem
één keer, en bewaart hem nergens terug te halen.

Elke ochtend meet het zichzelf, en de actuele stand staat op de
[demopagina](https://mwest2020.github.io/internetnl-cli-demo/) — inclusief
het domein dat er duidelijk slechter af komt. Dat cijfer blijft er met opzet
staan: dat domein is publiek dicht, en een scorebord dat alleen groene
vinkjes laat zien meet niets.

Zelf hosten kan, maar het is een dienst en geen script. De
[vier valkuilen](https://github.com/MWest2020/internetnl-cli/blob/main/docs/how-to/self-hosting-pitfalls.md)
die me dagen kostten staan apart gedocumenteerd, inclusief de plek waar de
officiële handleiding je een instance oplevert die nergens meer bij kan.

- **Code:** [github.com/MWest2020/internetnl-cli](https://github.com/MWest2020/internetnl-cli) (MIT)
- **Zelf proberen, zonder account:** [mwest2020.github.io/internetnl-cli-demo](https://mwest2020.github.io/internetnl-cli-demo/)
- **Sleutel voor de API:** [een koffie](https://buymeacoffee.com/mark.westerweel) vanaf $2 — bèta, best-effort, geen SLA
