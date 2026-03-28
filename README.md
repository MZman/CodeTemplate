# Standard Apple Template Repository

Dieses Repository ist die zentrale Vorlage fuer neue Apple-Projekte mit Xcode.
Es liefert ein wiederverwendbares Grundgeruest mit Architektur-, Prozess- und Doku-Standards.

## Projektzweck

Das Projekt steht fuer einen konsistenten Projektstart in wenigen Minuten:

- SwiftUI-first, iOS-first, moderne Defaults (iOS 18)
- Modularer Aufbau mit MVVM und klaren Schichten
- Verbindlicher Entwicklungsprozess mit Projekt-Gedaechtnis
- Permanente Doku-Regeln (deutsche Funktionskommentare + `HANDBUCH.md`)
- Git- und PR-Standards fuer saubere Teamarbeit

## Was im Repository enthalten ist

- `TemplateKit/`
  - `StandardAppleApp.xctemplate`: Xcode-Template-Bundle
  - `install-template.sh`: installiert das Template in Xcode
  - `create-project.sh`: erzeugt ein Codex-/Scaffold-Projekt per CLI
  - `validate-template.sh`: prueft die Template-Pflichtdateien
  - `README.md`: technische Detaildokumentation zum TemplateKit
  - `ACCEPTANCE_CHECKLIST.md`: Abnahme-Checkliste fuer Template-Tests

## Git Quickstart (bis Push)

1. Repository klonen oder in den Ordner wechseln:

```bash
git clone <REPO-URL>
cd pileofshame
```

2. Feature-Branch erstellen (Konvention):

```bash
git switch -c feature/<kurze-beschreibung>
```

Fuer Bugfixes:

```bash
git switch -c fix/<kurze-beschreibung>
```

3. Aenderungen committen (kurz und praezise):

```bash
git add .
git commit -m "feat: template-readme fuer git workflow ergaenzt"
```

4. Branch pushen:

```bash
git push -u origin feature/<kurze-beschreibung>
```

5. Pull Request erstellen und Checklisten sauber ausfuellen (insbesondere Prozess- und Doku-Nachweise).

## Template verwenden

### 1) Einmalig in Xcode installieren

```bash
bash TemplateKit/install-template.sh
```

Danach Xcode neu starten.

### 2) Neues Projekt in Xcode anlegen

1. `File > New > Project`
2. Template **Standard Apple App** waehlen
3. Option **Create Git repository on my Mac** aktiv lassen
4. Im erzeugten Projekt `bash Scripts/bootstrap.sh` ausfuehren
5. Vor Implementierung: Prozessdokumente lesen und Work-Artefakt anlegen

### 3) Optional: CLI-Scaffold mit Codex-Workflow

```bash
bash TemplateKit/create-project.sh \
  --name MyNewApp \
  --destination /path/to/projects \
  --bundle-prefix com.example \
  --team-id ABCDE12345 \
  --target-strategy iosWithOptionalExtensions \
  --persistence true \
  --init-git true
```

Hinweis: Fuer ein voll erzeugtes `.xcodeproj` bleibt der Weg ueber Xcode der Standard.

## Mehrere Codex-Projekte (Install once + reuse)

Empfohlenes Pattern:

1. Dieses Repository als zentrale Template-Quelle behalten.
2. Template einmal installieren (`install-template.sh`).
3. Fuer jedes neue Codex-Projekt eine dieser Optionen nutzen:
   - Xcode-Projekt direkt ueber **Standard Apple App** erzeugen.
   - Oder per `create-project.sh` ein Scaffold erstellen.
4. Bei Template-Verbesserungen dieses zentrale Repository aktualisieren und erneut verwenden.

Damit nutzt du ueber alle Projekte dieselben Architektur- und Prozessstandards.

## Dokumentations-Contract (Root)

Dieses `README.md` ist der kanonische Einstieg fuer:

- Projektzweck
- Git-Bedienung (Quickstart bis Push)
- Nutzung ueber mehrere Codex-Projekte

## Verweise

- [TemplateKit-Details](TemplateKit/README.md)
- [Template-Abnahme](TemplateKit/ACCEPTANCE_CHECKLIST.md)
