---
name: fashion-module-scaffold
description: 'Scaffold a new BE-terna Fashion module (App + Test AL projects) under FashionModule/. Use when: creating a new FashionModule/BE-terna-Fashion-<Name> extension, adding a new App/Test project pair, "define/create a new <X> app/module similar to the other folders", bootstrapping AL project files (app.json, AppSourceCop.json, .vscode/settings.json) for a new Fashion module.'
---

# Fashion Module Scaffold

## Purpose

Create a new independent AL extension module under `FashionModule/` (an App project + its matching Test project), consistent with sibling modules such as `BE-terna-Fashion-EDI`, `BE-terna-Fashion-Item-Correction`, `BE-terna-Fashion-Number-Series-Management`, `BE-terna-Fashion-Purchase-Matrix`, and `BE-terna-Fashion-WAIRConnector`.

## When to use

- The user asks to "define/create/scaffold a new `<Name>` app/module" similar to other `FashionModule` folders.
- A brand-new, currently-empty `FashionModule/BE-terna-Fashion-<Name>/` folder needs App + Test project files.

## Folder layout to create

```
FashionModule/BE-terna-Fashion-<Name>/
├── App/
│   ├── .resource/logo.png
│   ├── .vscode/settings.json
│   ├── app.json
│   ├── AppSourceCop.json
│   └── <PlaceholderObject>.al   (default AL-Go template file, adjust namespace/object id)
└── Test/
    ├── .resource/logo.png
    ├── .vscode/settings.json
    ├── app.json
    └── HelloWorldTest.Codeunit.al
```

Do **not** add anything to `FashionModule/.AL-Go/settings.json` — it auto-discovers projects via `"appFolders": ["*/App"]` and `"testFolders": ["*/Test"]`.

## Steps

1. **Survey siblings first.** Read at least one small module's App/app.json + Test/app.json (e.g. `BE-terna-Fashion-EDI`) to copy the exact current property set/formatting (JSON indentation, key order, features list) — these details drift over time, don't assume this doc is 100% byte-for-byte current.
2. **Generate two new GUIDs** (App id, Test id) via terminal: `[guid]::NewGuid()`. Never invent GUIDs.
3. **Let the User pick a free object ID range for both App and Test.**
4. **Create `App/app.json`** — copy the sibling's structure with these substitutions: new `id`, `name` = `"BE-terna Fashion <Name>"`, `brief`/`description` for the new domain, new `idRanges`, `internalsVisibleTo` pointing at the new Test app id/name, same `dependencies` (BE-terna Fashion app, id `9ca43dd6-c7c1-4045-b85f-a09da1c2ca4a`, version matching current repo version), same `applicationInsightsConnectionString`, `logo`, `platform`/`application`/`runtime`, `supportedLocales`, `features`.
5. **Create `App/AppSourceCop.json`** — identical `mandatoryAffixes` (`"BET FN"`, `"BETFN"`) and `supportedCountries` (`DE`, `AT`, `CH`) as siblings.
6. **Create `App/.vscode/settings.json`** — `{"al.ruleSetPath": "../../../.rulesets/FashionModule.ruleset.json"}` (3 levels up from `App/.vscode`).
7. **Create `Test/app.json`** — new Test `id`/`name` (`BE-terna-Fashion-<Name>-Test`), dependencies on `Library Variable Storage` (`5095f467-0a01-4b99-99d1-9ff1237d286f`), `Tests-TestLibraries` (`5d86850b-0d76-4eca-bd7b-951ad998e997`), and the new App itself; new Test `idRanges`.
8. **Create `Test/.vscode/settings.json`** — `al.ruleSetPath` = `../../.rulesets/FashionModule.ruleset.json` (2 levels up from `Test/.vscode` — intentionally one fewer `..` than the App side; this matches the existing, if slightly inconsistent, convention across all sibling modules) **plus** the `al.codeAnalyzers` array (`${CodeCop}`, `${UICop}`, and the `ALCops.*.dll` set — copy verbatim from a sibling Test project).
9. **Copy `.resource/logo.png`** (binary) into both `App/.resource/` and `Test/.resource/` via `Copy-Item` in a terminal — do not attempt to recreate a binary PNG with a text-file tool.
10. **Add placeholder AL objects** at the start of the new ranges: the default AL-Go template page extension (`pageextension <AppRangeStart> "CustomerList Ext" extends "Customer List"` with the standard "Welcome to your new AL extension" notification) in `App/`, and `codeunit <TestRangeStart> "HelloWorld Test"` (`Subtype = Test;`, one empty `[Test]` procedure) in `Test/`.
11. **Namespaces**: `BeTerna.Fashion.<Name>` for the App, `BeTerna.Fashion.<Name>.Test` for the Test project.
12. Confirm final file set with `list_dir` on both `App/` and `Test/` and diff key fields (ids, ranges) against siblings to catch collisions before finishing.

## Conventions recap

| Aspect | Value |
|---|---|
| Publisher | `Be-terna` (App), `Be-terna` (Test) |
| App dependency | BE-terna Fashion, id `9ca43dd6-c7c1-4045-b85f-a09da1c2ca4a` |
| mandatoryAffixes | `BET FN`, `BETFN` |
| supportedCountries | `DE`, `AT`, `CH` |
| supportedLocales | `en-US`, `de-DE` |
| Ruleset | `FashionModule.ruleset.json` (shared at `FashionModule/.rulesets/`) |
| AL-Go project discovery | automatic via `FashionModule/.AL-Go/settings.json` `appFolders`/`testFolders` globs — no manual registration needed |

## Non-goals

- Don't build out real business-logic AL objects (tables/pages/codeunits) unless explicitly asked — this skill only covers project scaffolding.
- Don't add a `README.md`/`Assets/` folder unless the user asks for full module documentation (larger modules like `Item-Correction` have these, minimal ones like `EDI` don't).
- Don't touch `.AL-Go/settings.json`, `CODEOWNERS`, or repo-root files unless the new module needs an explicit exception (e.g. custom `deliverToAppSource` config).
