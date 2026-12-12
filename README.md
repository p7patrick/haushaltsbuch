# Haushaltsbuch für Patrick und Tanja

Eine App für zwei Handys (und den Mac), die das gemeinsame Leben dokumentiert:
Wirtschaftsgeld, Fixkosten pro Person, Einkaufsliste mit Fotos, Kalender, Suche, Budgets.

## So funktioniert die Sicherheit

- **Anmeldung** nur mit E-Mail und Passwort, kein Google oder Apple. Es gibt nur zwei Konten,
  neue Registrierungen sind abgeschaltet.
- **Ende-zu-Ende-verschlüsselt:** Jeder Eintrag wird auf dem Handy mit dem gemeinsamen
  *Haushalts-Passwort* (AES-256-GCM) verschlüsselt, bevor er hochgeladen wird. Die Datenbank
  enthält nur unlesbaren Text. Das Passwort selbst verlässt das Gerät nie.
- **Wird das Haushalts-Passwort vergessen, sind die Daten nicht wiederherstellbar.**
  Darum: aufschreiben, und ab und zu unter *Mehr* eine Sicherung speichern.
- Auf dem Handy selbst liegen die Daten unverschlüsselt (wie bei jeder App). Schützt das Handy
  mit einer Bildschirmsperre.

## Einrichtung (einmalig)

### 1. Supabase (Datenbank und Login)

1. Auf supabase.com ein Konto anlegen (mit E-Mail, nicht über GitHub), dann *New project*.
   Region: **eine EU-Region** (z. B. Frankfurt). Das Datenbank-Passwort aufschreiben.
2. Links *SQL Editor*, *New query*, den Inhalt von `supabase.sql` einfügen, *Run*.
3. Links *Authentication*, *Users*, *Add user*, *Create new user*:
   E-Mail und Passwort für Patrick, **Auto Confirm User** anhaken. Dasselbe für Tanja.
4. *Authentication*, *Sign In / Providers* (je nach Oberfläche auch *Settings*):
   **Allow new users to sign up** ausschalten. Danach kann sich niemand sonst registrieren.
5. *Project Settings*, *API*: Die **Project URL** und den **anon public** Key notieren.
   Niemals den *service_role* Key weitergeben.

### 2. App ins Netz stellen (GitHub Pages)

1. Auf GitHub ein neues Repository anlegen (z. B. `haushaltsbuch`).
2. Die Dateien dieses Ordners hineinlegen. In `config.js` die Project URL und den anon Key eintragen.
3. *Settings*, *Pages*, *Deploy from a branch*, Branch `main`, Ordner `/ (root)`.
4. Nach ein bis zwei Minuten steht die App unter `https://<name>.github.io/haushaltsbuch/`.

### 3. Auf dem Handy

1. Adresse in Chrome öffnen, anmelden, beim ersten Mal das Haushalts-Passwort festlegen
   (Patrick) bzw. eingeben (Tanja).
2. Chrome-Menü, *App installieren* (oder *Zum Startbildschirm hinzufügen*).

## Was die App kann

- **Übersicht:** Wirtschaftsgeld übrig (mit Übertrag), Betrag pro Tag, wer wie viel beiträgt,
  Ausgaben nach Kategorie, Lebensmittel nach Art, Budgets, Tipps.
- **Einkauf:** gemeinsame Liste mit Foto-Kacheln. Antippen, Preis eingeben, "Gekauft".
  Die Ausgabe wird automatisch gebucht. Die App merkt sich Preise früherer Einkäufe.
- **Kalender:** Tagesansicht, Suche und Filter nach Kategorie, Artikel, Art, Bezahlt von,
  Monat und Jahr.
- **Planung:** Fixkosten (wer zahlt, an welchem Tag), monatliche Einzahlungen ins
  Wirtschaftsgeld, Vormerkungen, Budgets.
- **Privat bezahlt:** Zahlt jemand einen Einkauf aus eigener Tasche, zählt er zur Statistik
  und wird als Beitrag zum Wirtschaftsgeld angerechnet.
- **Offline:** Einträge werden auf dem Handy gespeichert und abgeglichen, sobald wieder
  Internet da ist.

## Bon-Scan (optional)

In der Einkaufsliste gibt es „Bon fotografieren“ und „Bild wählen“. Die Texterkennung läuft komplett auf dem Handy, das Foto wird nicht hochgeladen und nicht gespeichert.
Der Ordner `ocr/` (ca. 9 MB) muss zusammen mit den anderen Dateien auf GitHub Pages liegen. Beim ersten Scan lädt das Handy ihn einmal, danach geht es auch offline.
Nach dem Scan erscheint immer eine Prüfliste. Korrigierte Kategorien merkt sich die App für den nächsten Bon.
