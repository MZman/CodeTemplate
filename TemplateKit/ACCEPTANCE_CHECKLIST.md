# Acceptance Checklist

Use this checklist after installing the template.

1. Create a project from **Standard Apple App** with:
   - Target strategy: `iOS only`
   - SwiftData enabled: `true`
   - Confirm project opens and builds in Xcode.
2. Create another project with:
   - Target strategy: `iOS + optional extensions`
   - SwiftData enabled: `false`
   - Confirm project opens and app target builds in Xcode.
3. Run unit tests locally and verify green status.
4. Confirm repository initialization:
   - `Create Git repository on my Mac` checked, or
   - run `bash Scripts/bootstrap.sh`.
5. Confirm generated structure includes:
   - `Sources/App`, `Sources/Domain`, `Sources/Data`, `Sources/Presentation`, `Sources/Shared`
   - `Tests/DomainTests`, `Tests/PresentationTests`
   - `.github/workflows/ci.yml`
   - `.swiftlint.yml`
6. Confirm root memory artifacts are included:
   - `PROJECT.md`
   - `ARCHITECTURE.md`
   - `FEATURES.md`
   - `DECISIONS.md`
   - `TASKS.md`
   - `HANDBUCH.md`
7. Confirm process artifacts are included:
   - `ENGINEERING_PLAYBOOK.md`
   - `.github/pull_request_template.md`
   - `Docs/Work/_TEMPLATE-feature-delivery.md`
   - `Docs/Work/_TEMPLATE-hotfix.md`
8. Simulate one feature workflow:
   - set feature status in `FEATURES.md` to `geplant`
   - split tasks in `TASKS.md`
   - create and fill `Docs/Work/<issue-id>-delivery.md`
   - add decision in `DECISIONS.md` if architecture/tech impact exists
   - document German comments for new/changed functions
   - update relevant section in `HANDBUCH.md`
9. Simulate one hotfix workflow:
   - create and fill `Docs/Work/<issue-id>-hotfix.md`
   - document root cause + follow-up in `DECISIONS.md`/`TASKS.md`
   - document comment and handbuch update (or N/A reason)
10. Simulate one PR and verify:
   - all required links in PR template present
   - synchronization between root memory files and `Docs/Work` documented
   - comment and handbuch checks completed
