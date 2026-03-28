# ___PACKAGENAME___

iOS-first starter created from **Standard Apple App** template.

## Selected Template Values

- Bundle prefix: `___VARIABLE_bundlePrefix___`
- Suggested bundle identifier: `___VARIABLE_bundlePrefix___.___PACKAGENAME:identifier___`
- Team ID: `___VARIABLE_teamIdentifier___`
- Target strategy: `___VARIABLE_targetStrategy___`
- SwiftData enabled: `___VARIABLE_persistenceEnabled___`

## Initial Setup (Xcode)

1. Open `___PACKAGENAME___.xcodeproj` in Xcode.
2. Confirm signing and team in **Signing & Capabilities**.
3. Ensure bundle identifier is unique.
4. Keep **Create Git repository on my Mac** enabled when creating projects from the template.
5. Run `Scripts/bootstrap.sh` once after project creation.

## Entwicklungsprozess (Verbindlich)

Schritt 0 vor jeder Implementierung:

1. Lies `ENGINEERING_PLAYBOOK.md`.
2. Prüfe und aktualisiere den globalen Kontext in:
   - `PROJECT.md`
   - `ARCHITECTURE.md`
   - `FEATURES.md`
   - `DECISIONS.md`
   - `TASKS.md`
   - `HANDBUCH.md`
3. Lege zusätzlich ein Issue-Artefakt in `Docs/Work/` an:
   - `Docs/Work/<issue-id>-delivery.md` oder
   - `Docs/Work/<issue-id>-hotfix.md`
4. Starte den PR mit vollständig ausgefüllter Prozess-Checkliste.
5. Synchronisiere nach jeder Iteration Root-Gedächtnisdateien und `Docs/Work`.

## Permanente Dokumentationspflicht

- Jede neue/geänderte Funktion erhält einen deutschen Zweck-/Kontext-Kommentar.
- `HANDBUCH.md` wird bei relevanten Änderungen immer aktualisiert.

## Artefakt-Contracts

- Memory Contract (Root): `PROJECT/ARCHITECTURE/FEATURES/DECISIONS/TASKS/HANDBUCH`
- Work Contract (Issue): `Docs/Work/<issue-id>-delivery.md` oder `Docs/Work/<issue-id>-hotfix.md`
- PR Contract: Nachweise für Scope-Fit, Architektur-Impact, Decision-Log, Kommentarpflicht und Handbuch-Sync

## Architecture Baseline

- SwiftUI-first
- Modular MVVM folders: `App`, `Domain`, `Data`, `Presentation`, `Shared`
- Domain protocols + use case wiring via `DependencyContainer`
- Persistence strategy:
  - `true`: `DefaultItemRepository` with SwiftData
  - `false`: `InMemoryItemRepository`

## Quality Baseline

- Unit tests in `Tests/DomainTests` and `Tests/PresentationTests`
- CI workflow in `.github/workflows/ci.yml`
- SwiftLint config in `.swiftlint.yml`

## Git Conventions

- Long-lived branch: `main`
- Feature branches: `feature/<topic>`
- Fix branches: `fix/<topic>`
- Commit style: short imperative subject (Conventional Commits optional)

## Useful Commands

```bash
bash Scripts/bootstrap.sh
bash Scripts/lint.sh
```
