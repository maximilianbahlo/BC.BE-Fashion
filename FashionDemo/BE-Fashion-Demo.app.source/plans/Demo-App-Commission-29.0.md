# Demo-App: Vorgehen nach der Commission-Auslagerung

> **Überholt (2026-11-16):** Abschnitt 1 und 8 gelten nicht mehr. Die Provisions-Demodaten liegen jetzt in der eigenen App `BE-terna Fashion Commission Demo` ([Plan](../../../FashionModule/BE-terna-Fashion-Commission/Demo/plans/Commission-Demo-App-29.1.md)). Die Demo-App hat keine Commission-Abhängigkeit mehr.

Stand: 2026-10-28. Status: Lokal implementiert; Demo-Compile und Analyzer-Gates bestanden. Fachliche Sandbox-Abnahme noch offen.

Die Abschnitte 2 bis 7 halten Ausgangspunkt und geplante Pruefschritte fest. Den erreichten Stand und die Grenzen der Nachweise dokumentiert Abschnitt 9.

## 1. Empfehlung

Die Demo-App gezielt auf das aktuelle Modell zurueckfuehren: **Agenten bleiben im Core, Provisionskonditionen liegen im Commission-Modul.** Zuerst die ungueltigen Agent-Referenzen und Berechtigungen korrigieren, danach die fachlichen Demodaten pruefen. Ein fehlerfreier Build allein reicht hier nicht: Auch derzeit kompilierbare Helfer koennen falsche oder leere Eingaben liefern.

Die Demo-App hat bereits eine direkte Commission-Abhaengigkeit. Diese fuer den bestehenden Sales-Datensatz beibehalten. Eine neue Demo-App, ein optionales Plugin-Modell oder ein weiterer Tabellen-Move ist fuer die beschriebenen Probleme nicht erforderlich.

Die AL-Umsetzung wurde anschliessend mit dem Auftrag "Setz das mal um" freigegeben. Der Fix bleibt auf die fuenf in Abschnitt 9 genannten Demo-Dateien begrenzt. Keine Manifestanpassungen, Translation, TestApp-Aenderungen oder Veroeffentlichung wurden vorgenommen.

## 2. Bestaetigter Ausgangspunkt vor der Umsetzung

- Die urspruenglichen Editor-Diagnosen der Demo-App enthielten **28 Fehler**, ohne abgeschnittene Ergebnisliste: 25 in der Agentenanlage, einen im Kundengenerator und zwei im Sales-Berechtigungssatz. Das war eine Diagnoseaufnahme, kein Compilerlauf und nicht der aktuelle Stand nach der Umsetzung.
- [CreateAgent.Codeunit.al](../src/Sales/2-MasterData/CreateAgent.Codeunit.al) verwendet in Berechtigungen, Variablen, Parametern und Rueckgabetypen noch `Agent` und `Agents Assigned`. Diese Commission-Duplikate wurden entfernt.
- [CreateFashionCustomer.Codeunit.al](../src/Sales/2-MasterData/CreateFashionCustomer.Codeunit.al#L1668) validiert in `InsertFashionData` noch das entfernte Feld `BETFN Agent No`. Richtig ist das erhaltene Core-Feld `BET FN Agent No`.
- [FashionSalesDemo.PermissionSet.al](../src/Sales/Start/FashionSalesDemo.PermissionSet.al) berechtigt ebenfalls die entfernten Tabellen. Die richtigen Core-Agententabellen stehen dort bereits zusaetzlich.
- [CreateCommission.Codeunit.al](../src/Sales/2-MasterData/CreateCommission.Codeunit.al) verwendet bereits die Modultabellen `Commission` und `Commission Line 2`. Diese Umstellung nicht zuruecknehmen.
- [BEFashionSalesImpl.Codeunit.al](../src/Sales/Start/BEFashionSalesImpl.Codeunit.al) startet bei den Stammdaten zuerst Provisionen, danach Agenten und anschliessend Kunden. Die Agentenanlage ruft ihrerseits bereits einzelne Kundenhelfer auf.
- [app.json](../app.json) steht auf BC 29 und enthaelt Core, beide Contoso-Coffee-Demo-Abhaengigkeiten und Commission. Ein fehlender Commission-Manifestverweis ist daher nicht die Ursache.
- Der Arbeitsbaum enthaelt bereits Benutzeranpassungen, unter anderem an Manifesten, AppSourceCop-Konfigurationen und der Workspace-Datei. Diese bei der Umsetzung erhalten.

Historische BC-29-/Contoso-Symbolprobleme aus frueheren Arbeitsstaenden nicht ungeprueft als aktuellen Blocker uebernehmen. Massgeblich sind der aktuelle gezielte Demo-Build und dessen projektbezogene Diagnosen.

## 3. Verbindliches Zielmodell

Fuer die Demo gelten dieselben Grenzen wie fuer die Produktiv-Apps:

- Agent: Core-Tabelle `BET FN Agent`.
- Agentenzuordnung: Core-Tabelle `BET FN Agents Assigned`.
- Agentennummern auf Kunden und Standardbelegen: vorhandene Core-Felder `BET FN Agent No` beibehalten.
- Hauptagent-Provisionscode: Modul-Erweiterungsfeld `BETFN Commission Code` auf `BET FN Agent`.
- Hauptagent-Prozentsatz: Modul-Erweiterungsfeld `BETFN Commission Rate` auf `BET FN Agent`.
- Unteragent-Provisionscode: `BETFN Comm Code (Sub Agent)` auf `BET FN Agents Assigned`.
- Unteragent-Prozentsatz: `BETFN Comm Rate (Sub Agent)` auf `BET FN Agents Assigned`.
- Provisionstabellen: `Commission` und `Commission Line 2` aus dem Modul.

Nicht auf die alten Core-Provisionsfelder `Commission Code` oder `Commission %` ausweichen, nur um Compilerfehler zu beseitigen. Diese sind Legacy-Vertraege und nicht das aktive Ziel fuer neue Demodaten. Ebenso keine entfernten `BETFN Agent No`-Modulfelder wieder einfuehren.

Grundlage sind der [Commission Migration Guide](../../../FashionSource/BE-Fashion.app.source/docu/Commission/Migration-29.0.md) und der aktuelle Abschnitt 17 im [Agent-Move-Stand](../../../FashionSource/BE-Fashion.app.source/docu/Commission/Agent-Move-Stand-2026-10-23.md). Die aelteren Move-Annahmen in demselben Dokument sind nicht der heutige Arbeitsauftrag.

## 4. Arbeitspaket 1: Kompilierbare Agentenanlage

Betroffene Dateien sind zunaechst nur [CreateAgent.Codeunit.al](../src/Sales/2-MasterData/CreateAgent.Codeunit.al), [CreateFashionCustomer.Codeunit.al](../src/Sales/2-MasterData/CreateFashionCustomer.Codeunit.al) und [FashionSalesDemo.PermissionSet.al](../src/Sales/Start/FashionSalesDemo.PermissionSet.al).

1. Die vorhandenen Core-Agententabellen direkt referenzieren. Die gelesene [BETFNAgent.Table.al](../../../FashionSource/BE-Fashion.app.source/src/Sales/agent/BETFNAgent.Table.al) ist namespacefrei; keinen erfundenen Core-Namespace ergaenzen. Der bestehende Commission-Namespace bleibt fuer die Modulbestandteile relevant.
2. Alle Record-Typen, Parameter und Rueckgabetypen von `Agent` auf `BET FN Agent` beziehungsweise von `Agents Assigned` auf `BET FN Agents Assigned` umstellen.
3. Die beiden `tabledata`-Berechtigungen im Generator auf die erhaltenen Core-Tabellen umstellen.
4. Im Sales-Berechtigungssatz die beiden entfernten Commission-Agententabellen entfernen. Die bereits vorhandenen Core-Eintraege nicht duplizieren.
5. Den Hauptagenten mit `Validate("BETFN Commission Rate", CommissionPctg)` oder `Validate("BETFN Commission Code", CommissionCode)` vorbelegen. Den bisherigen Entweder-oder-Zweig beibehalten.
6. Im Kundengenerator `Customer.Validate("BETFN Agent No", AgentNo)` durch `Customer.Validate("BET FN Agent No", AgentNo)` ersetzen. Allgemeine Agentenfelder, Schluessel und Zuordnungen ansonsten unveraendert auf den Core-Datensaetzen verwenden.
7. Keine Option-zu-Enum-Umstellung vornehmen: `BET FN Agent."Accounting Type"` ist in der aktuellen Core-Quelle weiterhin eine Option. Den vorhandenen Option-Parameter fuer diesen Fix beibehalten; das entfernte Commission-Agentenobjekt ist nicht mehr der Vertrag.

**Erster Gegencheck:** Die beiden entfernten Agententabellen und das entfernte Kunden-Agentenfeld duerfen in diesen aktiven Definitionen nicht mehr vorkommen. Anschliessend ausschliesslich die Demo-App bauen und die verbleibenden Fehler neu bewerten. Die heutige Fehlerliste kann Folgefehler verdecken; nicht alle 28 Meldungen einzeln behandeln.

**Fertig, wenn:** Die Agentenanlage bindet die Core-Typen und die aktiven Modul-Provisionsfelder; die genannten fehlenden Tabellen und deren Folgefehler sind verschwunden. Neue fachliche Probleme werden im naechsten Paket geloest, nicht mit Legacy-Feldern umgangen.

## 5. Arbeitspaket 2: Rueckgabewerte und Kontierung

### 5.1 Provisionshelfer liefern ihren Datensatz zurueck

In [CreateCommission.Codeunit.al](../src/Sales/2-MasterData/CreateCommission.Codeunit.al) haben folgende Methoden einen Record-Rueckgabetyp, aber kein ausdrueckliches `exit(BETFNCommissionLineGlobal)`:

- `CreateCommissionLineN1`
- `CreateCommissionLineN3`
- `CreateCommissionLineN4`
- `CreateCommissionLineN5`

Sie befuellen einen globalen Puffer. Mehrere Aufrufer lesen jedoch unmittelbar den Rueckgabewert mit `."Commission Code"`. Das Anlegen der Tabellenzeilen allein beweist deshalb nicht, dass der Aufrufer den gewuenschten Code erhaelt.

Die vorhandene Rueckgabekonvention von `CreateCommissionLineE1` und `CreateCommissionLineF1` uebernehmen. Bei gestaffelten Provisionen festlegen und pruefen, welche angelegte Zeile zurueckgegeben wird; alle Staffelzeilen behalten denselben Provisionscode.

**Gegencheck:** Jede betroffene Methode aufrufen und den zurueckgegebenen `Commission Code` gegen den erwarteten Label-Code sowie einen tatsaechlich existierenden Datensatz pruefen. Frische Anlage und Wiederholungsaufruf muessen denselben gueltigen Code liefern.

### 5.2 Provisionscode ist keine Sachkontonummer

Die zehn Agentenhelfer uebergeben derzeit jeweils `CreateCommissionLineN3()."Commission Code"` als Parameter `AccountCommission`. Der gemeinsame Helfer validiert diesen Wert anschliessend in `G/L Account Commission`.

Die Core-Felddefinition bestaetigt `TableRelation = "G/L Account"`. Damit werden hier Werte aus zwei unterschiedlichen Domaenen verbunden: Ein Konditionscode ist nicht automatisch ein gueltiges Provisions-Sachkonto. Insbesondere kann die Korrektur der bisher fehlenden Record-Rueckgabe diesen bislang verdeckten Pfad erst mit einem nichtleeren Wert versorgen. Ein tatsaechlicher Laufzeitfehler wurde fuer diesen Plan nicht reproduziert.

Vor der Aenderung die vorhandene Demo-Kontenerzeugung pruefen. Danach eine tatsaechliche, fuer den Abrechnungsweg geeignete Sachkontonummer aus der bestehenden Demo-Buchhaltung verwenden. Keine Kontonummer raten und die Feldvalidierung nicht abschalten.

**Gegencheck:** Agentenanlage in einer frischen Demofirma mit nichtleerem Kontowert ausfuehren. Das gespeicherte Konto muss existieren und fuer den vorgesehenen Abrechnungsweg verwendbar sein. Ein bewusst ungueltiger Wert muss weiterhin aussagekraeftig abgewiesen werden.

**Fertig, wenn:** Rueckgabewerte und Kontierung getrennte, gueltige Werte liefern. Eine reine Compilerkorrektur ohne diese Pruefung ist keine abgeschlossene Demodatenreparatur.

## 6. Arbeitspaket 3: Sales-Verbraucher und Wiederholbarkeit

Nach dem ersten erfolgreichen Demo-Build gezielt die Verbraucher im angehaengten Sales-Bereich nachziehen, ohne die gesamte Demo-App umzubauen:

1. Aufrufer der geaenderten Agenten- und Provisionshelfer auf Rueckgabetypen und fachlich richtige Codes pruefen.
2. Kunden- und Belegagenten muessen weiterhin die Core-Agentennummer erhalten. Keine Umstellung dieser allgemeinen Felder auf Provisions-Nachfolger.
3. Direkte Provisionscode-Zugriffe auf aktiven Verkaufszeilen, soweit vorhanden, muessen die Modulfelder verwenden. Keine globale Textersetzung von `Commission Code`.
4. Die Unteragentenzuordnung muss auf den erhaltenen Core-Tabellen funktionieren. Neue Unteragentenkonditionen nur dann vorbelegen, wenn das gewollte Demoszenario sie benoetigt.
5. Die verschachtelten Kundenaufrufe der Agentenanlage auf gueltige Einfuegereihenfolge und eventuelle Rueckabhaengigkeiten pruefen. Die derzeitige Reihenfolge allein beweist noch keinen Fehler.
6. Vorhandene `Get`-vor-`Insert`-Guards erhalten. Das erneute Starten darf keine Duplikate oder unbeabsichtigten Ueberschreibungen erzeugen.

Wichtig fuer bereits befuellte Demofirmen: `CreateAgent` ueberspringt vorhandene Agenten vollstaendig. Ein gefixter Generator repariert solche Datensaetze daher nicht automatisch. Zuerst in einer neuen Demofirma pruefen; fuer bestehende Demofirmen anschliessend bewusst zwischen Neuerzeugung und einer separat freigegebenen, gezielten Datenkorrektur entscheiden. Keine ungefragte Migration oder Loeschung ergaenzen.

Die Provisionserzeugung ist grundsaetzlich bereits auf das Modul umgestellt. Bestehende Konditionscodes, Staffelgrenzen, Prozentsaetze, Labels und Datensatzschluessel beibehalten, soweit kein konkreter Gegenbeweis vorliegt.

## 7. Validierung in dieser Reihenfolge

### 7.1 Technischer Gate

1. Passende aktuelle Core- und Commission-Pakete sowie BC-29-Contoso-Symbole bereitstellen. Symbolcache nicht ungeprueft loeschen oder auf BC 28 zurueckstufen.
2. Mit `al_build` die Demo-App bauen. Kontrollieren, dass tatsaechlich das Demo-Projekt gebaut wurde; fremde Workspace-Diagnosen separat ausweisen.
3. Das Ergebnis mit projektbezogenen Diagnosen und dem aus dem aktuellen Manifest abgeleiteten Demo-Paket abgleichen. Ein alter 28er-Paketname ist kein Nachweis fuer den 29er-Build.
4. Die im Repository vorgesehenen Analyzer auswerten. Fehlende AppSourceCop-Baseline oder fehlende Symbole als Umgebungsblocker benennen, nicht durch ungefragte Konfigurationsaenderungen kaschieren.

**Abnahme:** Keine Demo-Compilerfehler; Analysebefunde und gegebenenfalls offene Baseline-Gates sind eindeutig dokumentiert. Ein CodeCop-/UICop-Build ersetzt keinen erfolgreichen AppSourceCop-Vergleich.

### 7.2 Frische Demofirma: Minimal

- Den normalen Demo-Einstieg mit Setup, Stammdaten und Transaktionsdaten ausfuehren, nicht nur den Agenten-Codeunit isoliert.
- Erwartet aus dem heutigen Agenten-`OnRun`: sieben Agenten und die Zuordnung Meyer Roland zu Esbjerg Skind. Durch Kundenhelfer oder andere Module erzeugte weitere Daten getrennt bewerten.
- Prozentagenten und konditionsbasierte Agenten getrennt pruefen: gefuellter aktiver Modul-Prozentsatz beziehungsweise gueltiger Modul-Provisionscode; keine versehentliche Doppelbelegung.
- Zugeordnete Kunden, Abrechnungstyp und Provisions-Sachkonto pruefen.
- Einen normalen Verkaufsbeleg ueber den bestehenden Demoablauf erzeugen. Core-Agentenweitergabe und die erwartete Modul-Provisionszeile fachlich nachvollziehen.

### 7.3 Frische Demofirma: Vollstaendig und Wiederholung

- Vollstaendigen Datensatz gesondert starten. Der Agenten-Codeunit legt gegenueber Minimal drei weitere Agenten an.
- Alle vorgesehenen Provisionsstaffeln pruefen, einschliesslich der erst im vollstaendigen Lauf erzeugten Konditionen.
- Den vorgesehenen Wiederholungsweg des Demo-Tools pruefen. Falls die Oberflaeche Wiederholungen sperrt, die idempotenten Stammdatenhelfer gezielt in der Sandbox erneut ausfuehren.
- Datensatzanzahlen, Schluessel, Konditionen und Kontierung nach Wiederholung vergleichen; keine Verdopplung und keine stillen Veraenderungen erwarten.
- Mit der vorgesehenen Demo-Benutzerrolle pruefen. Generatorberechtigungen und zugewiesene direkte beziehungsweise indirekte Rechte getrennt betrachten; ein Lauf als `SUPER` ist kein Berechtigungsnachweis.

Fuer neue automatisierte Tests zuerst vorhandene Tests und Helfer wiederverwenden. TestApp-Arbeit ist ein separater Auftrag. Wenn sie freigegeben wird, sind Build und gezielte tatsaechliche Testausfuehrung getrennt nachzuweisen; ein fehlender oder uebersprungener Test gilt nicht als bestanden.

## 8. Bewusst nicht in diesem Fix

- Kein erneuter Move der Agententabellen und keine neue Agentenmigration.
- Keine Entfernung alter oeffentlicher Core-Vertraege oder vorgezogene Legacy-Loeschung.
- Keine neue optionale Commission-Demo-Architektur. Der bestehende Demodatensatz setzt das Modul bereits voraus; ein Core-only-Demoszenario waere ein separater Umfang.
- Keine Aenderung der Commission-Interfaces oder des Resolvers fuer reine Stammdatenanlage.
- Keine automatische Reparatur oder Loeschung bestehender Kundendaten beziehungsweise Demofirmen.
- Keine E-Mail-Konfiguration, keine automatische Datenschutzzustimmung und kein echter Versand. Die [E-Mail-Migration](../../../FashionSource/BE-Fashion.app.source/docu/Commission/Email-Migration-29.0.md) ist ein eigener, bereits dokumentierter Anwendungsfall.
- Keine Translation, TestApp-Aenderungen, breit angelegte Warnungsbereinigung oder neue Objekt-IDs fuer die beschriebenen ersten Arbeitspakete.

## 9. Fortschritt und naechster Schritt

- [x] Aktuellen Sales-Einstieg, Agentenanlage, Provisionserzeugung und Sales-Berechtigungen gelesen.
- [x] Demo-spezifische Editorfehler und vorhandene Manifestabhaengigkeiten erfasst.
- [x] Vorgehen mit dem aktuellen Commission-Zielmodell abgeglichen.
- [x] Arbeitspaket 1: Agententypen, aktive Konditionsfelder und Berechtigungen korrigiert.
- [x] Arbeitspaket 2: Record-Rueckgaben und Kontierung im Quelltext korrigiert; Laufzeitnachweise bleiben offen.
- [x] Arbeitspaket 3: Betroffene Sales-Verbraucher, Einfuegereihenfolge und Grenzen fuer bestehende Demofirmen im Quelltext geprueft.
- [x] Demo-Build und erforderliche Analyzer-Gates nachgewiesen.
- [ ] Minimal-, Vollstaendig-, Wiederholungs- und Berechtigungspruefung in der Sandbox durchfuehren.

### 9.1 Umgesetzte Aenderungen

- [CreateAgent.Codeunit.al](../src/Sales/2-MasterData/CreateAgent.Codeunit.al): Core-Agententypen und aktive Modul-Provisionsfelder verwendet; den Option-Parameter fuer `Accounting Type` beibehalten. Alle zehn Agentenhelfer uebergeben jetzt `Create G/L Account.Miscellaneous()` statt eines Konditionscodes als Sachkonto. Vor dem Einfuegen werden Existenz, Kontoart `Posting`, `Direct Posting = true` und `Blocked = false` geprueft. Der Lookup laedt nur die benoetigten Felder und weist ein fehlendes Konto mit dem Standard-Feldfehler ab.
- [CreateCommission.Codeunit.al](../src/Sales/2-MasterData/CreateCommission.Codeunit.al): N1, N3, N4 und N5 liefern mit `exit(BETFNCommissionLineGlobal)` den zuletzt angelegten beziehungsweise vorhandenen Staffel-Datensatz zurueck. Konditionscodes, Staffelgrenzen, Prozentsaetze, Labels, Schluessel und `Get`-vor-`Insert` bleiben unveraendert.
- [CreateFashionCustomer.Codeunit.al](../src/Sales/2-MasterData/CreateFashionCustomer.Codeunit.al#L1668): Das vorhandene Core-Feld `BET FN Agent No` wird validiert.
- [BEFashionSalesImpl.Codeunit.al](../src/Sales/Start/BEFashionSalesImpl.Codeunit.al): Die bestehende Demo-Tool-Abhaengigkeit `Contoso Demo Data Module::Finance` stellt die Standard-Kontenanlage vor dem Fashion-Sales-Lauf bereit. Die Reihenfolge Provisionen, Agenten, Kunden bleibt erhalten.
- [FashionSalesDemo.PermissionSet.al](../src/Sales/Start/FashionSalesDemo.PermissionSet.al): Entfernte Agententabellen und der ungenutzte Legacy-Eintrag `BET FN Commission` wurden entfernt; Core-Agententabellen und aktive Modulberechtigungen bleiben erhalten.

`Miscellaneous()` liefert die lokalisierte Kontonummer aus der vorhandenen Contoso-Buchhaltung, keine fest codierte Nummer. Die Standardquelle legt dieses Konto als direkt bebuchbares Aufwandskonto vom Typ `Posting` an. Die lokale BC-29-Symbolaufloesung und die Compilerlaeufe bestaetigen Helper und Enum-Abhaengigkeit. Die Pruefung der Kontonutzung im tatsaechlichen Abrechnungsweg steht noch aus.

Im aktiven Demo-Sales-Quelltext verbleiben keine Referenzen auf die entfernten Agententabellen oder das entfernte Kunden-Agentenfeld. Provisionscode-Zugriffe auf `Commission Line 2` bleiben unveraendert. Die geprueften verschachtelten Kundenhelfer fuegen den Kunden vor den Agenten-Rueckaufrufen ein; eine Umgestaltung der Erzeugungsreihenfolge war nach Quelltextbefund nicht erforderlich. Neue Unteragentenkonditionen wurden nicht ergaenzt.

### 9.2 Technische Nachweise

- `al_build` fuer die Demo-App war erfolgreich. Der aktuelle Paketname wurde aus Publisher, Name und Version des unveraenderten Demo-Manifests abgeleitet: `BE-terna_BE-terna Fashion Demo_29.0.0.0.app`.
- Abschliessender direkter, nicht-inkrementeller `alc.exe`-Lauf gegen das Demo-Projekt, dessen `.alpackages` und den Repository-Ruleset: **Exitcode 0, keine Fehler, keine Warnungen**. Ausgefuehrt mit CodeCop, UICop und allen sieben im Workspace konfigurierten ALCops-DLLs; 184 Quelldateien kompiliert. Das aktuelle Demo-Paket wurde dabei neu erzeugt.
- Separater direkter, nicht-inkrementeller Lauf mit CodeCop, UICop und AppSourceCop: **Exitcode 0, keine Fehler, keine Warnungen**. Die vorhandene AppSourceCop-Konfiguration und das vorhandene Baseline-Paket `29.0.205301.0` wurden beibehalten. Das Vergleichspaket wurde ausserhalb des Repositorys im Temp-Verzeichnis erzeugt.
- Abschliessende Editorpruefung: keine Diagnosen in den fuenf geaenderten AL-Dateien. Ein vorheriger `buildAlPackage`-Sammelbericht enthielt 543 Warnungen, davon 542 aus anderen Workspace-Projekten und eine zwischenzeitliche Demo-Berechtigungswarnung. Diese ist im abschliessenden Demo-Compile und Editorcheck nicht mehr vorhanden; fremde Meldungen wurden nicht als Demo-Fehler gewertet.
- Fokussierte Quelltextpruefungen bestaetigten die zehn Kontouebergaben, die vier Record-Rueckgaben, unveraenderte Provisionsstaffeln und `Get`-vor-`Insert`-Guards sowie sieben minimale und drei zusaetzliche vollstaendige Agentenaufrufe. Die Zuordnung Meyer Roland zu Esbjerg Skind bleibt erhalten. Dies sind keine ausgefuehrten Demodaten-Szenarien.

### 9.3 Offene fachliche Abnahme

**Naechster Schritt:** Den normalen Demo-Einstieg in einer frischen Sandbox-Demofirma gemaess 7.2 und 7.3 ausfuehren. Gespeicherte Konditionen, Record-Rueckgaben bei Erst- und Wiederholungsaufruf, Kontierung einschliesslich ungueltigem Konto, Core-Agentenweitergabe, Provisionszeilen und die vorgesehene Benutzerrolle tatsaechlich pruefen.

Vorhandene Agenten werden weiterhin vollstaendig uebersprungen und nicht automatisch repariert. Eine Datenkorrektur fuer bestehende Demofirmen benoetigt eine gesonderte Freigabe.

Nachweisgrenze: Quelltextpruefungen, Demo-Builds, Analyzer-Gates und Editor-Diagnosen wurden ausgefuehrt. Keine AL-Testausfuehrung, kein Publish, kein Install/Upgrade und kein Minimal-, Vollstaendig-, Wiederholungs- oder Berechtigungslauf in einer Demofirma wurden vorgenommen. Die fachliche Gesamtabnahme ist damit noch nicht abgeschlossen.