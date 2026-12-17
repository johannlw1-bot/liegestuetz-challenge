# Liegestütz-Challenge 2027 – Anleitung

Die App ist eine einzige Web-App (`index.html`). Ohne Datenbank läuft sie im **Demo-Modus**
(nur auf einem Gerät, mit Beispiel-Einträgen für den Gegner). Damit ihr beide live denselben
Stand seht, braucht ihr einmalig eine kostenlose Supabase-Datenbank. Dauer: ca. 15 Minuten.

## 1. Datenbank anlegen (Supabase)
1. Auf https://supabase.com mit GitHub anmelden → **New project**
   - Name: `liegestuetz-challenge`, Region: **Frankfurt (eu-central-1)**, Passwort beliebig (merken).
2. Warten, bis das Projekt fertig ist (1–2 Minuten).
3. Links **SQL Editor** → **New query** → den Inhalt von `supabase-setup.sql` einfügen → **Run**.
   Es sollte „Success“ erscheinen.
4. Links **Project Settings → API** (bzw. „Data API“ / „API Keys“) öffnen und zwei Werte kopieren:
   - **Project URL** (z. B. `https://abcdxyz.supabase.co`)
   - **anon public** Key (langer Text, beginnt mit `eyJ…` oder `sb_publishable_…`)

## 2. Werte in die App eintragen
In `index.html` ganz unten den Block `CONFIG` suchen und eintragen:

```js
SUPABASE_URL: 'https://abcdxyz.supabase.co',
SUPABASE_ANON_KEY: 'eyJ…',
```

Sobald beides eingetragen ist, verschwindet das „Demo-Modus“-Schild.

## 3. Online stellen (GitHub Pages)
1. Auf GitHub ein neues Repo anlegen, z. B. `liegestuetz-challenge` (öffentlich).
2. Alle Dateien aus diesem Ordner hochladen (**Add file → Upload files**).
3. Repo → **Settings → Pages** → Source: *Deploy from a branch*, Branch: `main`, Ordner `/ (root)` → **Save**.
4. Nach 1–2 Minuten ist die App erreichbar unter
   `https://<dein-github-name>.github.io/liegestuetz-challenge/`
5. Christopher als Mitarbeiter hinzufügen: **Settings → Collaborators → Add people**.

## 4. Auf die Handys
Am besten jeder bekommt seinen eigenen Link, dann ist das Handy sofort richtig zugeordnet:

- Johann: `…/liegestuetz-challenge/?ich=johann`
- Christopher: `…/liegestuetz-challenge/?ich=christopher`

Link in **Safari** öffnen → Teilen-Symbol → **Zum Home-Bildschirm**. Ab dann öffnet sich die App
wie eine normale App. (Ohne `?ich=` fragt die App beim ersten Öffnen „Wer bist du?“.)
Falsche Person gewählt? Im Verlauf ganz unten „Person wechseln“.

## 5. Vor dem Start
Bis 31.12. ist **Testphase**: Alle Einträge zählen, damit ihr testen könnt.
Ab 1.1.2027 zählen nur noch Einträge aus 2027. Trotzdem sauberer: am 31.12. im SQL Editor
`delete from public.logs;` ausführen, dann startet ihr beide bei 0.

## Gut zu wissen
- **Live:** Loggt einer, springt der Stand beim anderen sofort mit (wenn die App offen ist).
  Beim Öffnen wird immer neu geladen.
- **Regeln in der App:** 1–500 Liegestütze pro Eintrag. Bearbeiten und Löschen im Verlauf
  (Mülleimer zweimal tippen).
- **Sicherheit:** Es gibt kein Passwort. Wer die Supabase-Daten aus dem Code kennt, könnte Einträge
  ändern. Für eine Challenge unter Freunden reicht das; ihr seht im Verlauf jede Änderung.
- **Farben/Namen ändern:** oben in `index.html` unter `:root` (Farben) bzw. `PLAYERS` (Namen).
