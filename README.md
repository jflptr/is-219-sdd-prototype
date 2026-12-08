# Varodd-prototype

Dette er en prototype med to tjenester for små bedrifter i Agder:

- **Oppdrag:** En bedrift ber om hjelp i en kort periode, får forslag til aktuelle arbeidstakere og
  velger selv hvem den vil jobbe med.
- **Kunnskapsbank:** Et forum der bedrifter i E-Waves kan stille spørsmål og svare hverandre. Her
  kan du også søke, spørre en simulert chatbot og flagge innhold som Varodd bør se på.

Alt innhold er oppdiktet. Prototypen har verken server, ekte personer eller ekte KI.

## Prøv prototypen

Det enkleste er å åpne https://varodd.jflottorp.no. Da trenger du ikke å installere noe.

Vil du kjøre den på din egen maskin, trenger du [Node.js](https://nodejs.org/) 26 og
[pnpm](https://pnpm.io/). Kjør disse kommandoene i prosjektmappen:

```sh
pnpm install
pnpm dev
```

Åpne deretter http://localhost:5173 i nettleseren.

## Slik bruker du demoen

Første gang du åpner siden, får du beskjed om at dette er en prototype som ikke er laget av Varodd.
Etter fem sekunder kan du lukke meldingen.

Øverst på siden velger du hvilken tjeneste du vil bruke, og hvilken person du vil være. Hva du kan
se og gjøre, kommer an på hvem du velger. Forsiden viser hva som har skjedd for den personen.

Alt du gjør, lagres bare i din egen nettleser. Trykk **Tilbakestill demo** for å begynne på nytt.

## Personer du kan prøve

| Person | Hvem det er |
|---|---|
| Kari Nordmann | Eier Fjordlys Keramikk, som er medlem i E-Waves |
| Jonas Berg | Jobber hos Fjordlys Keramikk |
| Per Hansen | Eier Sørlandet Honning, som er medlem i E-Waves |
| Ola Dahl | Eier Kvadraturen Kaffebrenneri, som er medlem i E-Waves |
| Silje Moen | Søker arbeid, og har fått fast jobb hos Kvadraturen Kaffebrenneri gjennom et oppdrag |
| Anne Lie | Eier Lindesnes Ullvarer, som ikke er medlem i E-Waves og derfor ikke har tilgang til kunnskapsbanken |
| Marte Vik | Jobber i Varodd, ser alt og vurderer flagget innhold |
