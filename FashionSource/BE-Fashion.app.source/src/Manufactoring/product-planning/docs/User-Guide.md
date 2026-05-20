# Product Delivery Planning - Anwenderdokumentation

## Inhaltsverzeichnis

1. [Übersicht](#übersicht)
2. [Erste Schritte](#erste-schritte)
3. [Lieferpläne anlegen](#lieferpläne-anlegen)
4. [Liefertermine verwalten](#liefertermine-verwalten)
5. [Hierarchie und Prioritäten verstehen](#hierarchie-und-prioritäten-verstehen)
6. [Pläne testen und prüfen](#pläne-testen-und-prüfen)
7. [Häufige Anwendungsfälle](#häufige-anwendungsfälle)
8. [Tipps und Best Practices](#tipps-und-best-practices)
9. [Fehlerbehebung](#fehlerbehebung)

---

## Übersicht

### Was ist Product Delivery Planning?

Das **Product Delivery Planning** Modul hilft Ihnen, Liefertermine für Produkte systematisch zu verwalten. Das System findet automatisch den passenden Lieferplan basierend auf verschiedenen Kriterien wie Artikel, Farbe, Lieferant oder Warengruppe.

### Wichtigste Funktionen

- ✅ **Flexible Lieferpläne**: Legen Sie Liefertermine für einzelne Artikel oder ganze Warengruppen fest
- ✅ **Wiederkehrende Lieferungen**: Definieren Sie regelmäßige Lieferrhythmen (wöchentlich, monatlich, etc.)
- ✅ **Intelligente Suche**: Das System findet automatisch den am besten passenden Plan
- ✅ **Gültigkeitszeiträume**: Setzen Sie Start- und Enddaten für saisonale Planung
- ✅ **Status-Verwaltung**: Aktivieren oder deaktivieren Sie Pläne nach Bedarf

### Wo finde ich das Modul?

1. **Suche**: Geben Sie in der Suchleiste ein: `"Lieferplanung"` oder `"Product Delivery Planning"`
2. **Liste öffnen**: `Product Delivery Planning List` zeigt alle vorhandenen Pläne
3. **Neuen Plan anlegen**: Klicken Sie auf `+ Neu` in der Liste

---

## Erste Schritte

### Berechtigungen

Sie benötigen eine der folgenden Berechtigungen:
- **Prod. Plan - Edit**: Vollzugriff (Anlegen, Ändern, Löschen)
- **Prod. Plan - View**: Nur Ansicht

### Navigation

```
Suche → "Product Delivery Planning List"
│
├── Alle Pläne anzeigen (Listenansicht)
├── Plan öffnen (Kartenansicht)
├── Neuen Plan anlegen (+ Neu)
└── Aktionen
    ├── Aktiv setzen (mehrere Pläne)
    ├── Inaktiv setzen (mehrere Pläne)
    └── Manual Check (Plan-Suche testen)
```

---

## Lieferpläne anlegen

### Schritt-für-Schritt: Einfachen Plan erstellen

#### 1. Liste öffnen
- Suchen Sie nach `"Product Delivery Planning List"`
- Öffnen Sie die Liste

#### 2. Neuen Plan anlegen
- Klicken Sie auf **+ Neu**
- Eine neue Karte öffnet sich

#### 3. Grunddaten eingeben

##### **Pflichtfelder**:

| Feld | Beschreibung | Beispiel |
|------|--------------|----------|
| **Status** | Aktiv oder Inaktiv | `Aktiv` |
| **Liefertyp** | Art der Lieferung | `Datum` oder `Periodisch` |
| **Erstes Lieferdatum** | Erster/Statischer Liefertermin | `01.01.2026` |

##### **Optionale Felder** (je spezifischer, desto höher die Priorität):

| Feld | Beschreibung | Beispiel |
|------|--------------|----------|
| **Artikelnr.** | Spezifischer Artikel | `SHIRT-1000` |
| **Farbcode** | Spezifische Farbe | `BLUE` |
| **Lieferantennr.** | Spezifischer Lieferant | `LF-1234` |
| **Warengruppenkode** | Warengruppe | `TEXTIL` |
| **Abteilungskode** | Abteilung | `HERREN` |

#### 4. Gültigkeitszeitraum festlegen (optional)

| Feld | Zweck | Beispiel |
|------|-------|----------|
| **Startdatum** | Ab wann ist der Plan gültig? | `01.01.2026` |
| **Enddatum** | Bis wann ist der Plan gültig? | `31.12.2026` |

💡 **Tipp**: Leer lassen = unbegrenzt gültig

#### 5. Plan speichern
- Schließen Sie die Karte
- Der Plan ist sofort aktiv (wenn Status = Aktiv)

---

### Beispiel 1: Plan für einen spezifischen Artikel

**Anwendungsfall**: Artikel "JACKET-5000" in Blau wird immer am 15. März geliefert.

**Eingabe**:
- **Status**: Aktiv
- **Artikelnr.**: `JACKET-5000`
- **Farbcode**: `BLUE`
- **Liefertyp**: `Datum`
- **Erstes Lieferdatum**: `15.03.2026`
- **Startdatum**: *(leer = sofort gültig)*
- **Enddatum**: *(leer = unbegrenzt)*

**Ergebnis**: Bei jeder Verkaufszeile für diesen Artikel wird der 15.03.2026 als Liefertermin verwendet.

---

### Beispiel 2: Plan für eine Warengruppe

**Anwendungsfall**: Alle Artikel der Warengruppe "WINTER" werden ab November wöchentlich geliefert.

**Eingabe**:
- **Status**: Aktiv
- **Warengruppenkode**: `WINTER`
- **Liefertyp**: `Periodisch`
- **Erstes Lieferdatum**: `01.11.2026`
- **Lieferrhythmus**: `<+1W>` *(= jede Woche)*
- **Startdatum**: `01.11.2026`
- **Enddatum**: `28.02.2027`

**Ergebnis**: Für alle Winter-Artikel wird das nächste wöchentliche Lieferdatum ab dem aktuellen Datum berechnet.

---

### Beispiel 3: Default-Plan (Fallback)

**Anwendungsfall**: Wenn kein spezifischer Plan gefunden wird, soll ein Standard-Liefertermin verwendet werden.

**Eingabe**:
- **Status**: Aktiv
- **Artikelnr.**: *(leer)*
- **Farbcode**: *(leer)*
- **Lieferantennr.**: *(leer)*
- **Warengruppenkode**: *(leer)*
- **Abteilungskode**: *(leer)*
- **Liefertyp**: `Datum`
- **Erstes Lieferdatum**: `01.01.2027`

**Ergebnis**: Wenn kein anderer Plan passt, wird dieser als Fallback verwendet.

---

## Liefertermine verwalten

### Liefertyp: Datum (statisch)

**Verwendung**: Einmalige oder feste Liefertermine

**Felder**:
- **Liefertyp**: `Datum`
- **Erstes Lieferdatum**: Der feste Termin

**Beispiel**:
```
Erstes Lieferdatum: 15.05.2026
→ Immer 15.05.2026 (unabhängig vom Anfragedatum)
```

### Liefertyp: Periodisch (wiederkehrend)

**Verwendung**: Regelmäßige Lieferungen (z.B. wöchentlich, monatlich)

**Felder**:
- **Liefertyp**: `Periodisch`
- **Erstes Lieferdatum**: Startdatum der Lieferungen
- **Lieferrhythmus**: Wiederholungsintervall

**Lieferrhythmus-Beispiele**:

| Rhythmus | Bedeutung | Beispiel |
|----------|-----------|----------|
| `<+1W>` | Jede Woche | Jeden Montag |
| `<+2W>` | Alle 2 Wochen | Jede zweite Woche |
| `<+1M>` | Jeden Monat | Am selben Tag jeden Monat |
| `<+14D>` | Alle 14 Tage | 14-Tages-Rhythmus |
| `<+3M>` | Alle 3 Monate | Quartalsweise |

**Berechnungsbeispiel**:
```
Erstes Lieferdatum: 01.05.2026
Lieferrhythmus: <+2W>
Heute: 10.05.2026

Berechnung:
01.05.2026 (zu früh)
→ + 2 Wochen = 15.05.2026 ✓ (nächster Termin >= heute)

Ergebnis: 15.05.2026
```

---

## Hierarchie und Prioritäten verstehen

### Wie findet das System den richtigen Plan?

Das System sucht in einer **festen Reihenfolge** nach dem passendsten Plan. Je spezifischer ein Plan, desto höher seine Priorität.

### Prioritäten-Tabelle

| Priorität | Artikel | Farbe | Lieferant | Warengruppe | Abteilung | Beschreibung |
|-----------|---------|-------|-----------|-------------|-----------|--------------|
| **1** | ✓ | ✓ | ✓ | - | - | Artikel + Farbe + Lieferant |
| **2** | ✓ | ✓ | ✗ | - | - | Artikel + Farbe |
| **3** | ✓ | ✗ | ✓ | - | - | Artikel + Lieferant |
| **4** | ✓ | ✗ | ✗ | - | - | Nur Artikel |
| **5** | ✗ | - | ✓ | ✓ | - | Warengruppe + Lieferant |
| **6** | ✗ | - | ✗ | ✓ | - | Nur Warengruppe |
| **7** | ✗ | - | ✓ | - | ✓ | Abteilung + Lieferant |
| **8** | ✗ | - | ✗ | - | ✓ | Nur Abteilung |
| **9** | ✗ | - | ✓ | - | - | Nur Lieferant |
| **10** | ✗ | ✗ | ✗ | ✗ | ✗ | Default (alle leer) |

### Beispiel-Szenario

**Situation**: Verkaufszeile für Artikel "JACKET-5000", Farbe "RED", Warengruppe "WINTER"

**Vorhandene Pläne**:
1. Plan A: Artikel = "JACKET-5000", Farbe = "RED" → Priorität 2
2. Plan B: Warengruppe = "WINTER" → Priorität 6
3. Plan C: Alle leer (Default) → Priorität 10

**Ergebnis**: **Plan A wird verwendet** (höchste Priorität)

---

### Wichtige Regel: Artikel überschreibt Warengruppe

⚠️ **Achtung**: Wenn ein Plan einen **Artikel** hat, werden **Warengruppe und Abteilung ignoriert**.

**Beispiel**:
```
Plan 1:
- Artikel: JACKET-5000
- Warengruppe: WINTER
- Abteilung: HERREN

→ Findet ALLE JACKET-5000 (unabhängig von Warengruppe/Abteilung)
```

**Empfehlung**: 
- Entweder Artikel-spezifische Pläne ODER
- Warengruppen-basierte Pläne
- Nicht beides mischen für denselben Artikel

---

## Pläne testen und prüfen

### Manual Check Tool

Das **Manual Check** Tool hilft Ihnen zu verstehen, welcher Plan für bestimmte Kriterien gefunden wird.

#### So verwenden Sie das Tool:

1. **Öffnen**:
   - In der **Product Delivery Planning List** oder **Card**
   - Klicken Sie auf **"Manual Check"** (in der Aktionsleiste)

2. **Suchkriterien eingeben**:
   
   | Feld | Beschreibung |
   |------|--------------|
   | **Artikelnr.** | Artikel zum Testen |
   | **Farbcode** | Farbe zum Testen |
   | **Lieferantennr.** | Lieferant zum Testen |
   | **Warengruppenkode** | Warengruppe zum Testen |
   | **Abteilungskode** | Abteilung zum Testen |
   | **Referenzdatum** | Datum für die Berechnung |

3. **Berechnen klicken**:
   - Klicken Sie auf **"Calculate"**
   - Das System zeigt die Ergebnisse

4. **Ergebnisse interpretieren**:

   | Anzeige | Bedeutung |
   |---------|-----------|
   | **Gefundene Entry Nr.** | ID des gefundenen Plans |
   | **Suchlevel** | Welche Hierarchie-Stufe gegriffen hat |
   | **Liefertyp** | Datum oder Periodisch |
   | **Erstes Lieferdatum** | Basis-Datum aus dem Plan |
   | **Lieferrhythmus** | Rhythmus (nur bei Periodisch) |
   | **Berechnetes Lieferdatum** | 🎯 **Das finale Datum** |

5. **Plan anzeigen**:
   - Klicken Sie auf **"Show Plan"** um den gefundenen Plan zu öffnen

---

### Beispiel: Manual Check verwenden

**Szenario**: Sie möchten prüfen, welcher Plan für Artikel "SHIRT-100" in Blau gilt.

**Schritte**:
1. Manual Check öffnen
2. Eingabe:
   - Artikelnr.: `SHIRT-100`
   - Farbcode: `BLUE`
   - Referenzdatum: `10.05.2026`
3. "Calculate" klicken

**Ergebnis**:
```
Gefundene Entry Nr.: 12345
Suchlevel: Level 2: Item + Colour (exact match)
Liefertyp: Periodisch
Erstes Lieferdatum: 01.05.2026
Lieferrhythmus: <+1W>
Berechnetes Lieferdatum: 15.05.2026
```

**Interpretation**: 
- Ein Plan für SHIRT-100 + BLUE existiert (Entry 12345)
- Wöchentliche Lieferung
- Nächster Termin: 15.05.2026

---

## Häufige Anwendungsfälle

### Fall 1: Saisonale Kollektion planen

**Aufgabe**: Winterkollektion wird von November bis Februar wöchentlich geliefert.

**Lösung**:

1. **Plan anlegen**:
   - Warengruppenkode: `WINTER`
   - Liefertyp: `Periodisch`
   - Erstes Lieferdatum: `01.11.2026`
   - Lieferrhythmus: `<+1W>`
   - Startdatum: `01.11.2026`
   - Enddatum: `28.02.2027`

2. **Sommerkollektion parallel**:
   - Warengruppenkode: `SUMMER`
   - Erstes Lieferdatum: `01.05.2027`
   - Startdatum: `01.05.2027`
   - Enddatum: `31.08.2027`

**Ergebnis**: Automatischer Wechsel zwischen Sommer- und Winterplänen basierend auf Datumsbereich.

---

### Fall 2: VIP-Kunde mit eigenem Lieferrhythmus

**Aufgabe**: Artikel für VIP-Kunden müssen wöchentlich verfügbar sein, normale Kunden monatlich.

**Lösung**:

1. **VIP-Plan** (höhere Priorität durch Artikel-Spezifizierung):
   - Artikelnr.: `VIP-ARTIKEL-1`
   - Liefertyp: `Periodisch`
   - Lieferrhythmus: `<+1W>`

2. **Standard-Plan** (niedrigere Priorität):
   - Warengruppenkode: `STANDARD`
   - Lieferrhythmus: `<+1M>`

**Ergebnis**: VIP-Artikel werden wöchentlich eingeplant, andere monatlich.

---

### Fall 3: Lieferant-spezifische Lieferzeiten

**Aufgabe**: Lieferant A liefert immer montags, Lieferant B immer mittwochs.

**Lösung**:

1. **Lieferant A**:
   - Lieferantennr.: `LF-A`
   - Erstes Lieferdatum: `Montag, 05.05.2026`
   - Lieferrhythmus: `<+1W>`

2. **Lieferant B**:
   - Lieferantennr.: `LF-B`
   - Erstes Lieferdatum: `Mittwoch, 07.05.2026`
   - Lieferrhythmus: `<+1W>`

**Ergebnis**: Automatische Zuordnung zum richtigen Wochentag je nach Lieferant.

---

### Fall 4: Ausnahme-Regelung für einen Artikel

**Aufgabe**: Alle Artikel der Warengruppe "WINTER" haben Standard-Lieferung, aber Artikel "SPECIAL-JACKET" hat eigenen Plan.

**Lösung**:

1. **Ausnahme-Plan** (höhere Priorität):
   - Artikelnr.: `SPECIAL-JACKET`
   - Erstes Lieferdatum: `15.11.2026`

2. **Standard-Plan**:
   - Warengruppenkode: `WINTER`
   - Erstes Lieferdatum: `01.11.2026`

**Ergebnis**: 
- SPECIAL-JACKET: 15.11.2026
- Alle anderen WINTER-Artikel: 01.11.2026

---

## Tipps und Best Practices

### ✅ Do's

#### 1. **Status aktiv verwalten**
- ✓ Setzen Sie alte Pläne auf "Inaktiv" statt sie zu löschen
- ✓ Verwenden Sie Start-/Enddatum für zeitliche Gültigkeit
- ✓ Nutzen Sie die Massen-Aktion "Inaktiv setzen" für mehrere Pläne

#### 2. **Sinnvolle Gültigkeitszeiträume**
```
Beispiel:
- Startdatum: 01.11.2026 (Beginn Winter-Saison)
- Enddatum: 28.02.2027 (Ende Winter-Saison)
→ Plan automatisch nur in diesem Zeitraum gültig
```

#### 3. **Hierarchie bewusst nutzen**
- Spezifische Pläne (Artikel + Farbe) für Ausnahmen
- Allgemeine Pläne (Warengruppe) für Standard
- Default-Plan als Fallback

#### 4. **Manual Check für Qualitätssicherung**
- Testen Sie neue Pläne vor Aktivierung
- Prüfen Sie regelmäßig, ob richtige Pläne gefunden werden
- Nutzen Sie verschiedene Testszenarien

#### 5. **Periodische Pläne korrekt anlegen**
```
Erstes Lieferdatum: Startdatum der Serie
Lieferrhythmus: Korrekte DateFormula (<+1W>, <+2W>, <+1M>)
→ System berechnet automatisch nächsten Termin
```

---

### ❌ Don'ts

#### 1. **Nicht zu viele überlappende Pläne**
❌ **Falsch**:
```
Plan 1: Artikel SHIRT-100 → 01.05.2026
Plan 2: Artikel SHIRT-100 + Farbe BLUE → 15.05.2026
Plan 3: Warengruppe TEXTIL → 20.05.2026
→ Verwirrend und schwer wartbar
```

✅ **Richtig**: Einen klaren Plan pro Artikel/Kombination

#### 2. **Nicht Artikel + Warengruppe mischen**
❌ **Falsch**:
```
Artikel: SHIRT-100
Warengruppe: TEXTIL
→ Warengruppe wird ignoriert!
```

✅ **Richtig**: Entweder Artikel ODER Warengruppe

#### 3. **Nicht ohne Lieferrhythmus bei "Periodisch"**
❌ **Falsch**:
```
Liefertyp: Periodisch
Lieferrhythmus: (leer)
→ Gibt immer nur Erstes Lieferdatum zurück
```

✅ **Richtig**: Immer Rhythmus angeben (z.B. `<+1W>`)

#### 4. **Nicht negative Rhythmen**
❌ **Falsch**: `<-1W>` (zählt rückwärts)
✅ **Richtig**: `<+1W>` (zählt vorwärts)

#### 5. **Nicht Start- und Enddatum vertauschen**
❌ **Falsch**:
```
Startdatum: 31.12.2026
Enddatum: 01.01.2026
→ Plan nie gültig
```

---

## Fehlerbehebung

### Problem: "Plan wird nicht gefunden"

**Symptom**: Verkaufszeile zeigt kein Lieferdatum

**Mögliche Ursachen**:

1. ☑️ **Status inaktiv**
   - Lösung: Plan auf "Aktiv" setzen

2. ☑️ **Gültigkeitszeitraum abgelaufen**
   - Lösung: Enddatum prüfen und anpassen

3. ☑️ **Hierarchie passt nicht**
   - Lösung: Manual Check verwenden und Kriterien anpassen

4. ☑️ **Kein Default-Plan vorhanden**
   - Lösung: Fallback-Plan mit allen Feldern leer anlegen

**Debugging**:
```
1. Manual Check öffnen
2. Kriterien der Verkaufszeile eingeben
3. "Calculate" → Zeigt ob und welcher Plan gefunden wird
4. Wenn nicht gefunden: Hierarchie-Tabelle prüfen
```

---

### Problem: "Veraltetes Datum bei periodischem Plan"

**Symptom**: Lieferdatum liegt in der Vergangenheit

**Mögliche Ursachen**:

1. ☑️ **Lieferrhythmus fehlt**
   ```
   Liefertyp: Periodisch
   Lieferrhythmus: (leer)
   → Gibt nur Erstes Lieferdatum zurück
   
   Lösung: Rhythmus eintragen (z.B. <+1W>)
   ```

2. ☑️ **Ungültiger Rhythmus**
   ```
   Lieferrhythmus: <-1W> (negativ)
   → Fehler
   
   Lösung: Positiven Rhythmus verwenden (<+1W>)
   ```

3. ☑️ **Erstes Lieferdatum zu alt**
   ```
   Erstes Lieferdatum: 01.01.2020
   Rhythmus: <+1M>
   → System muss viele Iterationen berechnen
   
   Lösung: Erstes Lieferdatum aktualisieren
   ```

**Debugging**:
```
1. Manual Check öffnen
2. Berechnetes Datum prüfen
3. Vergleich: "Erstes Lieferdatum" vs. "Berechnetes Lieferdatum"
4. Plan öffnen und Rhythmus korrigieren
```

---

### Problem: "Falscher Plan wird verwendet"

**Symptom**: System findet einen Plan, aber nicht den erwarteten

**Beispiel**:
```
Erwartung: Spezifischer Plan für SHIRT-100 + BLUE
Gefunden: Allgemeiner Plan für Warengruppe TEXTIL
```

**Lösung**:

1. **Manual Check verwenden**:
   - Zeigt welche Hierarchie-Stufe greift
   - Zeigt "Suchlevel" an

2. **Priorität prüfen**:
   - Ist der erwartete Plan spezifischer?
   - Ist Status = Aktiv?
   - Ist Gültigkeitszeitraum korrekt?

3. **Doppelte Pläne entfernen**:
   ```
   Plan A: Artikel SHIRT-100 → Priorität 4
   Plan B: Warengruppe TEXTIL → Priorität 6
   
   → Plan A sollte immer gewinnen
   → Wenn nicht: Plan A Status/Datum prüfen
   ```

---

### Problem: "Abteilung wird nicht automatisch gefüllt"

**Symptom**: Bei Auswahl der Warengruppe bleibt Abteilung leer

**Ursache**: Abteilung nicht in Warengruppe hinterlegt

**Lösung**:
1. Gehen Sie zur Warengruppen-Verwaltung
2. Öffnen Sie die Warengruppe
3. Füllen Sie Feld "BET FN Division"
4. Zurück zum Plan → Warengruppe erneut auswählen
5. Abteilung wird nun automatisch gefüllt

**Alternative**: Abteilung manuell eintragen (wird aber überschrieben wenn Warengruppe geändert wird)

---

### Problem: "Manual Check zeigt Plan, aber Verkaufszeile nicht"

**Symptom**: Manual Check findet Plan, aber in der Verkaufszeile wird kein Datum berechnet

**Mögliche Ursachen**:

1. ☑️ **Verkaufszeile verwendet andere Logik**
   - Manche Module haben eigene Verfügbarkeitsberechnung
   - Prüfen Sie Modul-spezifische Einstellungen

2. ☑️ **Datum wird überschrieben**
   - Prüfen Sie ob nachgelagerte Prozesse das Datum ändern
   - Z.B. Mindestdatum, Sicherheitspuffer

3. ☑️ **Cross-Company Szenario**
   - IC Drop Shipping verwendet andere Firma
   - Prüfen Sie ob Plan in richtiger Firma existiert

**Debugging**:
```
1. Manual Check in beiden Firmen testen
2. Verkaufszeilen-Trigger prüfen (Entwickler)
3. Verfügbarkeitsberechnung tracen (Entwickler)
```

---

## Anhang

### Schnellreferenz: Lieferrhythmen

| Rhythmus | Beschreibung | Beispiel |
|----------|--------------|----------|
| `<+1D>` | Täglich | Jeden Tag |
| `<+1W>` | Wöchentlich | Jede Woche |
| `<+2W>` | Bi-wöchentlich | Alle 2 Wochen |
| `<+1M>` | Monatlich | Jeden Monat |
| `<+3M>` | Quartalsweise | Alle 3 Monate |
| `<+1Y>` | Jährlich | Jedes Jahr |
| `<+CW>` | Nächste Kalenderwoche | Montag nächster Woche |
| `<+CM>` | Nächster Kalendermonat | 1. des nächsten Monats |

### Häufig verwendete Kombinationen

```
Wöchentliche Lieferung (Montag):
- Erstes Lieferdatum: (irgendein Montag)
- Rhythmus: <+1W>

Monatliche Lieferung (Monatserster):
- Erstes Lieferdatum: 01.XX.XXXX
- Rhythmus: <+1M>

Bi-wöchentliche Lieferung (Mittwoch):
- Erstes Lieferdatum: (irgendein Mittwoch)
- Rhythmus: <+2W>
```

---

### Wichtige Felder im Überblick

| Feld | Pflicht? | Typ | Beschreibung |
|------|----------|-----|--------------|
| **Entry No.** | Ja (Auto) | Integer | Eindeutige ID |
| **Status** | Ja | Aktiv/Inaktiv | Ob Plan aktiv ist |
| **Artikelnr.** | Nein | Code[20] | Spezifischer Artikel |
| **Farbcode** | Nein | Code[35] | Spezifische Farbe |
| **Lieferantennr.** | Nein | Code[20] | Spezifischer Lieferant |
| **Warengruppenkode** | Nein | Code[20] | Warengruppe |
| **Abteilungskode** | Nein | Code[10] | Abteilung (Auto-fill) |
| **Liefertyp** | Ja | Date/Periodisch | Art der Lieferung |
| **Erstes Lieferdatum** | Ja | Datum | Basis-Termin |
| **Lieferrhythmus** | Nein* | DateFormula | Nur bei Periodisch |
| **Startdatum** | Nein | Datum | Gültig ab |
| **Enddatum** | Nein | Datum | Gültig bis |

*) Pflicht wenn Liefertyp = Periodisch

---

### Support und weitere Hilfe

**Bei Fragen**:
1. Manual Check Tool verwenden
2. Vorgesetzte/Administratoren fragen
3. IT-Support kontaktieren

**Schulungsmaterial**:
- Diese Anwenderdokumentation
- Entwickler-Dokumentation (für IT)
- Interaktive Schulungen (bei Bedarf)

---

**Version**: 28.0  
**Letzte Aktualisierung**: Mai 2026  
**Erstellt für**: BE-Fashion Business Central Extension
