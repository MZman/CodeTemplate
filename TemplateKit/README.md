# Standard Apple App Template Kit

This kit provides a personal Xcode project template named **Standard Apple App**.

## What It Includes

- Native Xcode `.xctemplate`
- SwiftUI-first iOS baseline (iOS 18)
- Modular MVVM folder scaffold
- SwiftData default + in-memory fallback
- Unit test examples
- GitHub Actions CI workflow
- SwiftLint baseline
- Bootstrap script to initialize `git` and verify structure
- Verbindlicher kontinuierlicher Prozess mit Projekt-Gedächtnis (DE)
- Root-Artefakte: `PROJECT.md`, `ARCHITECTURE.md`, `FEATURES.md`, `DECISIONS.md`, `TASKS.md`, `HANDBUCH.md`
- Permanente Doku-Regeln: deutsche Funktions-Kommentare + Handbuchpflege
- Pflicht-PR-Template mit Prozess- und Sync-Nachweisen
- Pflicht-Work-Artefakte unter `Docs/Work/`

## Install

```bash
bash TemplateKit/install-template.sh
```

Template destination:

`~/Library/Developer/Xcode/Templates/Project Templates/iOS/StandardAppleApp.xctemplate`

After install:

1. Restart Xcode.
2. Create new project and choose **Standard Apple App**.
3. Keep **Create Git repository on my Mac** enabled.
4. Run `bash Scripts/bootstrap.sh` in the generated project.
5. Vor Implementierung: `ENGINEERING_PLAYBOOK.md` lesen und Root-Gedächtnis + `Docs/Work` vorbereiten.

## CLI Scaffold (Codex-Workflow)

Du kannst ein Projektgerüst auch per Script erzeugen:

```bash
bash TemplateKit/create-project.sh --name MyNewApp --destination /path/to/projects
```

Beispiel mit Optionen:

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

Hinweis:
- Das Script erzeugt ein Codex-/Scaffold-Projekt aus den Template-Dateien.
- Für ein vollständig erzeugtes `.xcodeproj` nutze in Xcode weiterhin:
  `File > New > Project > Standard Apple App`.

## Verify Template Bundle

```bash
bash TemplateKit/validate-template.sh
```

## Acceptance Runbook

Use the step-by-step validation list in:

`TemplateKit/ACCEPTANCE_CHECKLIST.md`
