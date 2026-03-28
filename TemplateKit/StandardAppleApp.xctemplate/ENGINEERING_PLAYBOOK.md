# Engineering Playbook (Verbindlich, Kontinuierlich)

Dieses Projekt folgt einem kontinuierlichen Entwicklungsprozess mit aktiv gepflegtem Projekt-Gedächtnis.

## Globaler Kontext (immer aktuell halten)

Pflichtquellen im Projekt-Root:

- `PROJECT.md` (Vision, Scope, Ziele)
- `ARCHITECTURE.md` (Architektur und Struktur)
- `FEATURES.md` (Feature-Register und Status)
- `DECISIONS.md` (technische Entscheidungen)
- `TASKS.md` (konkrete nächste Schritte)
- `HANDBUCH.md` (laufend gepflegte Nutzungs- und Betriebsdokumentation)

Zusätzlich pro Arbeitseinheit verpflichtend:

- `Docs/Work/<issue-id>-delivery.md` oder
- `Docs/Work/<issue-id>-hotfix.md`

## Grundregeln

- Kein "einfach drauf los coden".
- Keine Implementierung ohne vorherige Architektur-/Kontextprüfung.
- Keine undokumentierten Annahmen.
- Bestehender Code und bestehende Struktur haben Priorität vor neuem Stil.
- Nach jeder Iteration werden Gedächtnisdateien synchronisiert.

## Dokumentationspflicht (permanent)

- Jede **neue oder geänderte Funktion** erhält einen **deutschen Zweck-/Kontext-Kommentar**.
- Kommentare sollen verständlich, knapp und wartbar sein (kein Zeile-für-Zeile-Kommentarzwang).
- `HANDBUCH.md` ist Pflichtartefakt und wird bei relevanten Änderungen immer mitgeführt.
- Altbestand wird schrittweise bei Berührung nachgezogen (neu + geändert ist verbindlich).

## Prozess

### 1) Neue Idee oder Feature Request

**Ziel**
- Anfrage verstehen und Scope-Fit bewerten.

**Pflichtaktionen**
- Anfrage analysieren.
- Auswirkungen auf bestehende Architektur prüfen.
- Unklarheiten klären.
- Entscheidung dokumentieren:
  - passt zum Scope -> integrieren
  - passt nicht -> verschieben/ablehnen

**Output**
- Einordnung mit Scope-Entscheid in `PROJECT.md` und Work-Artefakt.

### 2) Einordnung

**Ziel**
- Feature sauber im Backlog verankern.

**Pflichtaktionen**
- `FEATURES.md` ergänzen: Beschreibung, Priorität, Status `geplant`.
- Abhängigkeiten zu bestehenden Features prüfen und dokumentieren.

**Output**
- Neuer Feature-Eintrag inkl. Abhängigkeiten.

### 3) Architektur-Impact

**Ziel**
- Architekturkonsequenzen klar entscheiden.

**Pflichtaktionen**
- Prüfen, ob Architektur angepasst werden muss.
- Prüfen, ob neue Komponenten/Services benötigt werden.
- `ARCHITECTURE.md` aktualisieren, wenn Änderungen nötig sind.
- Entscheidung mit Begründung in `DECISIONS.md` dokumentieren.

**Output**
- Nachvollziehbare Architektur- und Entscheidungsdokumentation.

### 4) Umsetzung (iterativ)

**Ziel**
- Schrittweise, konsistente Implementierung.

**Pflichtaktionen**
- Feature in kleine Tasks zerlegen (`TASKS.md`).
- Schrittweise implementieren.
- Bestehende Patterns und Struktur einhalten.
- Für neue/geänderte Funktionen deutsche Zweck-/Kontext-Kommentare schreiben.

**Output**
- Inkrementeller, testbarer Fortschritt.

### 5) Synchronisation (Gedächtnis)

**Ziel**
- Projektwissen bleibt nach jeder Änderung aktuell.

**Pflichtaktionen nach jeder Iteration**
- `FEATURES.md` Status aktualisieren (`geplant | in Arbeit | fertig`).
- `TASKS.md` erledigte/offene Punkte aktualisieren.
- `DECISIONS.md` bei neuen technischen Weichenstellungen ergänzen.
- `HANDBUCH.md` bei relevanten Änderungen aktualisieren.
- Work-Artefakt (`Docs/Work/...`) auf denselben Stand bringen.

**Output**
- Konsistente, aktuelle Dokumentation ohne Wissensverlust.

### 6) Review

**Ziel**
- Auswirkungen und Qualität absichern.

**Pflichtaktionen**
- Auswirkungen auf bestehende Features prüfen.
- Performance prüfen.
- UI-Konsistenz prüfen.
- Kommentarpflicht (neu/geändert) prüfen.
- Handbuch-Update prüfen.
- Verbesserungen als Tasks/Decisions nachziehen.

**Output**
- Reviewfähige Änderung mit vollständigen Nachweisen.

## Verantwortungsabgrenzung der Artefakte

- Root-Gedächtnisdateien (`PROJECT/ARCHITECTURE/FEATURES/DECISIONS/TASKS/HANDBUCH`) sind kanonische Langzeitquelle.
- `Docs/Work`-Dateien sind issue-spezifische Detaildokumentation.
- Beide sind verpflichtend und müssen synchron bleiben.

## Update-Matrix (verbindlich)

| Phase | Pflichtdateien | Mindestupdate |
|---|---|---|
| 1. Neue Idee/Request | `PROJECT.md`, `Docs/Work/*` | Scope-Fit + Zielbild + offene Fragen |
| 2. Einordnung | `FEATURES.md`, `Docs/Work/*` | Featureeintrag mit Status `geplant`, Priorität, Abhängigkeiten |
| 3. Architektur-Impact | `ARCHITECTURE.md`, `DECISIONS.md`, `Docs/Work/*` | Architekturwirkung + Entscheidung + Begründung |
| 4. Umsetzung | `TASKS.md`, `Docs/Work/*` | Task-Split, Fortschritt, Implementierungsschritte + deutsche Funktionskommentare |
| 5. Synchronisation | `FEATURES.md`, `TASKS.md`, `DECISIONS.md`, `HANDBUCH.md`, `Docs/Work/*` | Status, erledigt/offen, neue Entscheidungen, Handbuch-Sync |
| 6. Review | `Docs/Work/*`, `TASKS.md`, optional `DECISIONS.md`, `HANDBUCH.md` | Impact-Check, Performance/UI-Befund, Kommentar-/Handbuchprüfung, Follow-ups |

## Hotfix-Regel (Lightweight)

Bei Hotfixes bleibt der 6-Phasen-Nachweis verpflichtend, aber kompakt über `Docs/Work/<issue-id>-hotfix.md`.
Danach muss ein Review-Nachtrag folgen:
- Root Cause
- Risiken
- nachhaltige Gegenmaßnahmen
- Folgeaufgaben in `TASKS.md`
- Handbuch-Update (falls betroffen)
