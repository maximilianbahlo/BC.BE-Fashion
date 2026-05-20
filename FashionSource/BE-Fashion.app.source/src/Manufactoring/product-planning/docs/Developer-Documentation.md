# Product Delivery Planning - Entwicklerdokumentation

## Inhaltsverzeichnis

1. [Übersicht](#übersicht)
2. [Architektur](#architektur)
3. [Datenmodell](#datenmodell)
4. [API-Referenz](#api-referenz)
5. [Such-Hierarchie](#such-hierarchie)
6. [Integration & Extensibility](#integration--extensibility)
7. [Migration von Legacy-System](#migration-von-legacy-system)
8. [Code-Beispiele](#code-beispiele)
9. [Best Practices](#best-practices)
10. [Troubleshooting](#troubleshooting)

---

## Übersicht

Das **Product Delivery Planning** Modul ist ein vollständig neu entwickeltes, erweiterbares System zur Verwaltung von Produktlieferplänen in der BE-Fashion Extension für Microsoft Dynamics 365 Business Central.

### Kernfunktionen

- **Hierarchische Suchlogik**: 11-stufige Prioritätenhierarchie für flexible Plansuche
- **Periodische Lieferungen**: Unterstützung für wiederkehrende Lieferrhythmen (z.B. wöchentlich, monatlich)
- **Cross-Company Support**: Firmenübergreifende Abfragen für IC Drop Shipping-Szenarien
- **ReferenceDate-Pattern**: Konsistente Datumsberechnung ohne `Today()`-Verwendung
- **Extensibility**: Events und `internal` Funktionen für Extensions
- **Manual Check Tool**: Entwickler-Tool zur Validierung der Suchlogik

### Versionshistorie

| Version | Datum | Änderungen |
|---------|-------|------------|
| 27.6+ | 2026 | Neues System eingeführt, ersetzt `BET FN Product Planning` |
| 28.0 | 2026 | API-Konsolidierung: `FindAndCalculateDeliveryDate` als Haupt-API |

---

## Architektur

### Komponenten-Übersicht

```
Product Delivery Planning Module
│
├── Table
│   └── ProductDeliveryPlanning.Table.al (5232599)
│       - Hauptdatentabelle
│       - Auto-fill Logic für Division/Item
│       - FlowFields für Beschreibungen
│
├── Enum
│   ├── DeliveryType.Enum.al
│   │   - Date: Statische Liefertermine
│   │   - Periodically: Wiederkehrende Rhythmen
│   └── ProdDelivPlanningStatus.Enum.al
│       - Active, Inactive
│
├── Codeunit
│   └── ProdDelivPlanningMgt.Codeunit.al (5594155)
│       - Zentrale Management-Funktionen
│       - Such- und Berechnungslogik
│       - Integration Events
│
├── Pages
│   ├── ProductDeliveryPlanningList.Page.al (5594148)
│   ├── ProductDeliveryPlanningCard.Page.al (5594149)
│   └── ProdDelivPlanManualCheck.Page.al (5594152)
│       - Entwickler-Tool zur Validierung
│
├── Permissions
│   ├── ProdPlanEdit.PermissionSet.al
│   └── ProdPlanView.PermissionSet.al
│
└── Obsolete (Backward Compatibility)
    ├── BETFNProductPlanning.Table.al
    └── Wrapper-Funktionen für alte Aufrufer
```

### Datenfluss

```mermaid
graph TD
    A[Caller] -->|FindAndCalculateDeliveryDate| B[ProdDelivPlanningMgt]
    B -->|1. Search| C[FindBestMatchCore]
    C -->|Hierarchical Search| D[TryFindExact x11]
    D -->|Found Plan| E[CalculateDeliveryDate]
    E -->|Date Type| F[Return First Delivery Date]
    E -->|Periodically| G[Calculate Next Occurrence]
    G -->|Loop: Date + Rhythm| H[Return Future Date]
```

---

## Datenmodell

### Tabelle: Product Delivery Planning (5232599)

#### Kern-Felder

| Feld | Typ | Beschreibung |
|------|-----|--------------|
| `Entry No.` | Integer | Auto-Increment Primärschlüssel |
| `Item No.` | Code[20] | Artikel (optional) |
| `Colour Code` | Code[35] | Farbe (optional) |
| `Vendor No.` | Code[20] | Lieferant (optional) |
| `Item Category Code` | Code[20] | Warengruppe (optional) |
| `Division Code` | Code[10] | Abteilung (optional, auto-fill von Category) |
| `Status` | Enum | Active/Inactive |
| `Start Date` | Date | Gültigkeitsbeginn |
| `End Date` | Date | Gültigkeitsende |

#### Liefer-Felder

| Feld | Typ | Beschreibung |
|------|-----|--------------|
| `Delivery Type` | Enum | Date oder Periodically |
| `First Delivery Date` | Date | Erster/statischer Liefertermin |
| `Delivery Rhythm` | DateFormula | Rhythmus für periodische Lieferungen |

#### Validierungslogik

```al
// Auto-fill Division von Item Category
field(26; "Item Category Code"; Code[20])
{
    trigger OnValidate()
    begin
        if "Item Category Code" <> '' then
            if ItemCategory.Get("Item Category Code") then
                Validate("Division Code", ItemCategory."BET FN Division");
        else
            Validate("Division Code", '');
    end;
}

// Auto-fill Category/Division/Vendor von Item
field(20; "Item No."; Code[20])
{
    trigger OnValidate()
    begin
        if Item.Get("Item No.") then begin
            Validate("Vendor No.", Item."Vendor No.");
            Validate("Item Category Code", Item."Item Category Code");
            Validate("Division Code", Item."BET FN Division");
        end;
    end;
}
```

---

## API-Referenz

### Haupt-API (Public)

#### `FindAndCalculateDeliveryDate`

**Zweck**: All-in-One Funktion für Suche und Berechnung (empfohlene Hauptmethode)

**Signatur**:
```al
procedure FindAndCalculateDeliveryDate(
    ItemNo: Code[20]; 
    ColourCode: Code[35]; 
    VendorNo: Code[20]; 
    ItemCategoryCode: Code[20]; 
    DivisionCode: Code[10]; 
    ReferenceDate: Date; 
    var PlanCode: Integer;
    var FoundPlan: Record "Product Delivery Planning"
) DeliveryDate: Date
```

**Überladung mit Cross-Company Support**:
```al
procedure FindAndCalculateDeliveryDate(
    CompanyName: Text[30];  // Leer = aktuelle Firma
    ItemNo: Code[20]; 
    ColourCode: Code[35]; 
    VendorNo: Code[20]; 
    ItemCategoryCode: Code[20]; 
    DivisionCode: Code[10]; 
    ReferenceDate: Date; 
    var PlanCode: Integer;
    var FoundPlan: Record "Product Delivery Planning"
) DeliveryDate: Date
```

**Parameter**:
- `CompanyName`: Firmenname für Cross-Company (leer = aktuelle Firma)
- `ItemNo`, `ColourCode`, `VendorNo`, `ItemCategoryCode`, `DivisionCode`: Suchkriterien
- `ReferenceDate`: Referenzdatum für Berechnung (verwende `WorkDate()` oder explizites Datum, **NIEMALS** `Today()`)
- `PlanCode`: **Output** - Entry No. des gefundenen Plans (0 = nicht gefunden)
- `FoundPlan`: **Output** - Kompletter gefundener Plan-Record (neu ab Version 28.0)

**Rückgabe**:
- Berechnetes Lieferdatum (0D wenn nicht gefunden)

**Beispiel**:
```al
local procedure CalculateAvailability()
var
    ProdDelivPlanningMgt: Codeunit "Prod Deliv Planning Mgt";
    FoundPlan: Record "Product Delivery Planning";
    PlanEntryNo: Integer;
    DeliveryDate: Date;
begin
    DeliveryDate := ProdDelivPlanningMgt.FindAndCalculateDeliveryDate(
        Item."No.",
        SalesLine."BET FN Colour",
        Item."Vendor No.",
        Item."Item Category Code",
        Item."BET FN Division",
        WorkDate(),  // WICHTIG: WorkDate() verwenden, nicht Today()
        PlanEntryNo,
        FoundPlan
    );
    
    if DeliveryDate <> 0D then begin
        // Plan gefunden
        Message('Liefertermin: %1, Typ: %2', DeliveryDate, FoundPlan."Delivery Type");
    end;
end;
```

---

### Internal Funktionen (für Extensions)

Diese Funktionen sind als `internal` markiert und nur innerhalb der Extension verfügbar.

#### `FindBestMatch`

**Zweck**: Nur Suche ohne Datumsberechnung (für Extensions mit eigener Berechnungslogik)

**Signatur**:
```al
internal procedure FindBestMatch(
    CompanyName: Text[30]; 
    ItemNo: Code[20]; 
    ColourCode: Code[35]; 
    VendorNo: Code[20]; 
    ItemCategoryCode: Code[20]; 
    DivisionCode: Code[10]; 
    ReferenceDate: Date; 
    var ProductDeliveryPlan: Record "Product Delivery Planning"
): Boolean
```

**Rückgabe**: `true` wenn Plan gefunden

#### `CalculateDeliveryDate`

**Zweck**: Nur Datumsberechnung aus vorhandenem Plan

**Signatur**:
```al
internal procedure CalculateDeliveryDate(
    ProductDeliveryPlan: Record "Product Delivery Planning"; 
    ReferenceDate: Date
) DeliveryDate: Date
```

**Logik**:
```al
case ProductDeliveryPlan."Delivery Type" of
    "Delivery Type"::Date:
        // Statischer Termin
        DeliveryDate := ProductDeliveryPlan."First Delivery Date";
        
    "Delivery Type"::Periodically:
        // Nächsten Termin berechnen: First Date + n * Rhythm >= ReferenceDate
        DeliveryDate := ProductDeliveryPlan."First Delivery Date";
        while DeliveryDate < ReferenceDate do
            DeliveryDate := CalcDate(ProductDeliveryPlan."Delivery Rhythm", DeliveryDate);
end;
```

#### `FindBestMatchCore`

**Zweck**: Erweiterbare Kernfunktion mit vollständigem Search Criteria Record

**Signatur**:
```al
internal procedure FindBestMatchCore(
    CompanyName: Text[30]; 
    var SearchCriteria: Record "Product Delivery Planning"; 
    ReferenceDate: Date; 
    var ProductDeliveryPlan: Record "Product Delivery Planning"
): Boolean
```

**Use Case**: Extensions können `SearchCriteria` Tabelle erweitern und eigene Felder in Suchlogik einbeziehen.

---

### Hilfsfunktionen (Public)

#### `SetStatusForMultiple`

**Zweck**: Massenstatus-Update mit Bestätigung

**Signatur**:
```al
procedure SetStatusForMultiple(
    var ProductDeliveryPlan: Record "Product Delivery Planning"; 
    NewStatus: Enum "Prod Deliv Planning Status"
)
```

#### `SetItemHierarchyFilter`

**Zweck**: Hierarchische Filter für Item-Kontext (zeigt spezifische + Fallback-Pläne)

**Signatur**:
```al
procedure SetItemHierarchyFilter(
    var ProductDeliveryPlan: Record "Product Delivery Planning"; 
    Item: Record Item
)
```

**Logik**:
```al
// Filter: Item No. = Value OR ''
ProductDeliveryPlan.SetFilter("Item No.", '%1|%2', Item."No.", '');
// Filter: Category = Value OR ''
ProductDeliveryPlan.SetFilter("Item Category Code", '%1|%2', Item."Item Category Code", '');
// Filter: Division = Value OR ''
ProductDeliveryPlan.SetFilter("Division Code", '%1|%2', Item."BET FN Division", '');
```

---

## Such-Hierarchie

### Hierarchie-Logik (11 Stufen)

Die Suche erfolgt in strikter Reihenfolge. Bei Treffer wird sofort abgebrochen.

#### **Stufen 1-4: Item-basiert**

**Regel**: Wenn `Item No.` gefüllt ist, werden `Category` und `Division` **NICHT** gefiltert (erlaubt beliebige Werte).

| Stufe | Item | Colour | Vendor | Category | Division | Beschreibung |
|-------|------|--------|--------|----------|----------|--------------|
| 1 | ✓ | ✓ | ✓ | - | - | Item + Farbe + Lieferant |
| 2 | ✓ | ✓ | ✗ | - | - | Item + Farbe |
| 3 | ✓ | ✗ | ✓ | - | - | Item + Lieferant |
| 4 | ✓ | ✗ | ✗ | - | - | Nur Item |

**Code**:
```al
// Level 1
if TryFindExact(CompanyName, ItemNo, ColourCode, VendorNo, '', '', ReferenceDate, Plan) then
    exit(true);

// Level 2
if TryFindExact(CompanyName, ItemNo, ColourCode, '', '', '', ReferenceDate, Plan) then
    exit(true);

// ...
```

#### **Stufen 5-10: Category/Division-basiert**

**Regel**: Nur wenn `Item No.` leer ist, werden `Category` und `Division` normal gefiltert.

| Stufe | Item | Category | Division | Vendor | Beschreibung |
|-------|------|----------|----------|--------|--------------|
| 5 | ✗ | ✓ | - | ✓ | Warengruppe + Lieferant |
| 6 | ✗ | ✓ | - | ✗ | Nur Warengruppe |
| 7 | ✗ | - | ✓ | ✓ | Abteilung + Lieferant |
| 8 | ✗ | - | ✓ | ✗ | Nur Abteilung |
| 9 | ✗ | - | - | ✓ | Nur Lieferant |
| 10 | ✗ | ✗ | ✗ | ✗ | Default-Plan (alle leer) |

#### **Stufe 11: Fallback-Logik**

**Regel**: Flexible OR-Filter (`Wert` ODER `leer`) für alle Kriterien.

```al
ProductDeliveryPlan.SetFilter("Item No.", '%1|%2', SearchCriteria."Item No.", '');
ProductDeliveryPlan.SetFilter("Colour Code", '%1|%2', SearchCriteria."Colour Code", '');
ProductDeliveryPlan.SetFilter("Vendor No.", '%1|%2', SearchCriteria."Vendor No.", '');
ProductDeliveryPlan.SetFilter("Item Category Code", '%1|%2', SearchCriteria."Item Category Code", '');
ProductDeliveryPlan.SetFilter("Division Code", '%1|%2', SearchCriteria."Division Code", '');
```

**Sortierung**: Nach `First Delivery Date`, frühester Termin zuerst.

---

### Filter-Logik in `TryFindExact`

```al
local procedure TryFindExact(
    CompanyName: Text[30]; 
    ItemValue: Code[20]; 
    ColourValue: Code[35]; 
    VendorValue: Code[20]; 
    CategoryValue: Code[20]; 
    DivisionValue: Code[10]; 
    ReferenceDate: Date;
    var ProductDeliveryPlan: Record "Product Delivery Planning"
): Boolean
var
    CalculatedDeliveryDate: Date;
begin
    // Cross-company
    if CompanyName <> '' then
        ProductDeliveryPlan.ChangeCompany(CompanyName);

    // Basis-Filter
    ProductDeliveryPlan.SetRange(Status, Status::Active);
    ProductDeliveryPlan.SetFilter("Start Date", '<=%1|=%2', ReferenceDate, 0D);
    ProductDeliveryPlan.SetFilter("End Date", '>=%1|=%2', ReferenceDate, 0D);

    // Wert-Filter (auch leer möglich)
    ProductDeliveryPlan.SetRange("Item No.", ItemValue);
    ProductDeliveryPlan.SetRange("Colour Code", ColourValue);
    ProductDeliveryPlan.SetRange("Vendor No.", VendorValue);

    // KRITISCH: Category/Division nur filtern wenn Item leer
    if ItemValue = '' then begin
        ProductDeliveryPlan.SetRange("Item Category Code", CategoryValue);
        ProductDeliveryPlan.SetRange("Division Code", DivisionValue);
    end;

    // Sortierung
    ProductDeliveryPlan.SetCurrentKey("First Delivery Date", Status);

    // Iteration: Finde ersten Plan mit gültigem zukünftigen Datum
    if not ProductDeliveryPlan.FindSet() then
        exit(false);

    repeat
        CalculatedDeliveryDate := CalculateDeliveryDate(ProductDeliveryPlan, ReferenceDate);
        if CalculatedDeliveryDate >= ReferenceDate then begin
            ProductDeliveryPlan := ProductDeliveryPlan;
            exit(true);
        end;
    until ProductDeliveryPlan.Next() = 0;

    exit(false);
end;
```

**Wichtig**: Die Funktion prüft nicht nur, ob ein Plan existiert, sondern ob das **berechnete Lieferdatum** >= `ReferenceDate` ist. Bei periodischen Plänen kann der nächste Termin in der Vergangenheit liegen!

---

## Integration & Extensibility

### Integration Events

Das Modul bietet mehrere Events für Extensions:

#### 1. `OnBeforeFindBestMatch`

**Zweck**: Komplette Übernahme der Suchlogik

```al
[IntegrationEvent(false, false)]
local procedure OnBeforeFindBestMatch(
    var SearchCriteria: Record "Product Delivery Planning"; 
    var ProductDeliveryPlan: Record "Product Delivery Planning"; 
    var IsHandled: Boolean; 
    var Found: Boolean
)
```

**Beispiel**:
```al
[EventSubscriber(ObjectType::Codeunit, Codeunit::"Prod Deliv Planning Mgt", 
    'OnBeforeFindBestMatch', '', false, false)]
local procedure MyCustomSearchLogic(
    var SearchCriteria: Record "Product Delivery Planning";
    var ProductDeliveryPlan: Record "Product Delivery Planning";
    var IsHandled: Boolean;
    var Found: Boolean)
begin
    // Eigene Logik
    if SearchCriteria."Item No." = 'SPECIAL' then begin
        // Custom search
        ProductDeliveryPlan.SetRange("Item No.", 'SPECIAL');
        Found := ProductDeliveryPlan.FindFirst();
        IsHandled := true;
    end;
end;
```

#### 2. `OnAfterFindBestMatch`

**Zweck**: Modifikation des Suchergebnisses

```al
[IntegrationEvent(false, false)]
local procedure OnAfterFindBestMatch(
    var SearchCriteria: Record "Product Delivery Planning"; 
    var ProductDeliveryPlan: Record "Product Delivery Planning"; 
    Found: Boolean
)
```

#### 3. `OnAfterApplyFallbackFilters`

**Zweck**: Zusätzliche Filter für Fallback-Logik

```al
[IntegrationEvent(false, false)]
local procedure OnAfterApplyFallbackFilters(
    var SearchCriteria: Record "Product Delivery Planning"; 
    var ProductDeliveryPlan: Record "Product Delivery Planning"
)
```

#### 4. `OnBeforeCalculateDeliveryDate` / `OnAfterCalculateDeliveryDate`

**Zweck**: Eigene Datumsberechnung

```al
[IntegrationEvent(false, false)]
local procedure OnBeforeCalculateDeliveryDate(
    ProductDeliveryPlan: Record "Product Delivery Planning"; 
    ReferenceDate: Date; 
    var DeliveryDate: Date; 
    var IsHandled: Boolean
)
```

#### 5. `OnBeforeFindAndCalculateDeliveryDate` / `OnAfterFindAndCalculateDeliveryDate`

**Zweck**: Komplette Übernahme der Haupt-API

---

### Table Extensions

Die `Product Delivery Planning` Tabelle ist als `Extensible = true` markiert.

**Beispiel Extension**:
```al
tableextension 50100 "My Product Plan Ext" extends "Product Delivery Planning"
{
    fields
    {
        field(50100; "My Custom Field"; Code[20])
        {
            Caption = 'My Custom Field';
        }
    }
}
```

**Verwendung in Search**:
```al
[EventSubscriber(ObjectType::Codeunit, Codeunit::"Prod Deliv Planning Mgt", 
    'OnAfterApplyFallbackFilters', '', false, false)]
local procedure AddCustomFilter(
    var SearchCriteria: Record "Product Delivery Planning";
    var ProductDeliveryPlan: Record "Product Delivery Planning")
begin
    if SearchCriteria."My Custom Field" <> '' then
        ProductDeliveryPlan.SetRange("My Custom Field", SearchCriteria."My Custom Field");
end;
```

---

## Migration von Legacy-System

### Altes System: `BET FN Product Planning`

Das alte System (`BETFNProductPlanning.Table.al`) ist als **obsolete** markiert:

```al
[Obsolete('Replaced by Product Delivery Planning', '27.6')]
table 50XXX "BET FN Product Planning"
```

### Wrapper-Funktion für Backward Compatibility

```al
[Obsolete('Use "Prod Deliv Planning Mgt" codeunit instead', '27.6')]
procedure FindProductPlan(...) FullAvailabDate: Date
var
    ProductDeliveryPlan: Record "Product Delivery Planning";
    ProdDelivPlanningMgt: Codeunit "Prod Deliv Planning Mgt";
    PlanningCodeInt: Integer;
begin
    // Intern ruft neue API auf
    FullAvailabDate := ProdDelivPlanningMgt.FindAndCalculateDeliveryDate(
        '', ItemNo, ColourCode, VendorNo, ItemCatCode, DivisCode, 
        WorkDate(), PlanningCodeInt, ProductDeliveryPlan);
    
    PlanningCode := Format(PlanningCodeInt);
end;
```

### Unterschiede Alt vs. Neu

| Feature | Alt | Neu |
|---------|-----|-----|
| **Primärschlüssel** | Code | Integer (Entry No.) |
| **Season-basiert** | Ja | Nein (flexibel durch Hierarchie) |
| **Periodische Lieferungen** | Nein | Ja |
| **Cross-Company** | Nein | Ja |
| **Extensibility** | Begrenzt | Vollständig (Events, Extensions) |
| **Hierarchie** | 6 Stufen | 11 Stufen |

---

## Code-Beispiele

### Beispiel 1: Standard-Aufruf für Sales Line

```al
local procedure GetProductPlanAvailability(SalesLine: Record "Sales Line")
var
    ProdDelivPlanningMgt: Codeunit "Prod Deliv Planning Mgt";
    FoundPlan: Record "Product Delivery Planning";
    PlanEntryNo: Integer;
    PlanAvailabilityDate: Date;
begin
    PlanAvailabilityDate := ProdDelivPlanningMgt.FindAndCalculateDeliveryDate(
        '',  // Aktuelle Firma
        SalesLine."No.",
        SalesLine."BET FN Colour",
        '',  // Vendor wird von Hierarchie ermittelt
        SalesLine."Item Category Code",
        SalesLine."BET FN Division",
        WorkDate(),  // WICHTIG: WorkDate() verwenden
        PlanEntryNo,
        FoundPlan
    );
    
    if PlanAvailabilityDate <> 0D then begin
        // Anpassung: Minus 2 Tage (Kalenderwoche)
        PlanAvailabilityDate := CalcDate('<+CW-2D>', PlanAvailabilityDate);
        
        // Validierung gegen Mindestdatum
        if PlanAvailabilityDate < DateForOverdueAdjustments then
            PlanAvailabilityDate := 0D;
    end;
end;
```

### Beispiel 2: Cross-Company Lookup (IC Drop Shipping)

```al
local procedure GetICSupplierDeliveryDate(
    ItemNo: Code[20]; 
    ColourCode: Code[35]; 
    ICCompanyName: Text[30]
) DeliveryDate: Date
var
    ProdDelivPlanningMgt: Codeunit "Prod Deliv Planning Mgt";
    FoundPlan: Record "Product Delivery Planning";
    PlanEntryNo: Integer;
begin
    DeliveryDate := ProdDelivPlanningMgt.FindAndCalculateDeliveryDate(
        ICCompanyName,  // Cross-Company Parameter
        ItemNo,
        ColourCode,
        '',  // Rest leer für breite Suche
        '',
        '',
        WorkDate(),
        PlanEntryNo,
        FoundPlan
    );
    
    if DeliveryDate <> 0D then
        Message('IC Lieferung von %1: %2', ICCompanyName, DeliveryDate);
end;
```

### Beispiel 3: Verwendung mit Extension-Events

```al
// Extension Codeunit
codeunit 50100 "My Product Plan Extension"
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Prod Deliv Planning Mgt", 
        'OnAfterFindBestMatch', '', false, false)]
    local procedure LogSearchResults(
        var SearchCriteria: Record "Product Delivery Planning";
        var ProductDeliveryPlan: Record "Product Delivery Planning";
        Found: Boolean)
    begin
        // Logging für Analyse
        if Found then
            LogInfo('Plan gefunden: Entry No. %1, Typ: %2', 
                ProductDeliveryPlan."Entry No.", 
                ProductDeliveryPlan."Delivery Type")
        else
            LogWarning('Kein Plan gefunden für Item: %1', SearchCriteria."Item No.");
    end;
    
    local procedure LogInfo(Message: Text; Param1: Variant; Param2: Variant)
    begin
        // Eigene Logging-Logik
    end;
}
```

### Beispiel 4: Manual Check Tool öffnen

```al
action(OpenManualCheck)
{
    Caption = 'Plan prüfen';
    
    trigger OnAction()
    var
        ManualCheckPage: Page "Prod Deliv Plan Manual Check";
    begin
        ManualCheckPage.SetSearchCriteriaFromRecord(Rec);
        ManualCheckPage.RunModal();
    end;
}
```

---

## Best Practices

### DO's ✅

1. **Immer `WorkDate()` oder explizites Datum verwenden**, niemals `Today()`
   ```al
   // RICHTIG
   DeliveryDate := ProdDelivPlanningMgt.FindAndCalculateDeliveryDate(
       ..., WorkDate(), ...);
   
   // FALSCH
   DeliveryDate := ProdDelivPlanningMgt.FindAndCalculateDeliveryDate(
       ..., Today(), ...);  // NIEMALS Today() verwenden!
   ```

2. **`FindAndCalculateDeliveryDate` als Haupt-API verwenden**
   ```al
   // RICHTIG: All-in-One
   DeliveryDate := Mgt.FindAndCalculateDeliveryDate(..., PlanNo, FoundPlan);
   
   // VERMEIDEN: Separate Aufrufe (nur für Spezialfälle)
   if Mgt.FindBestMatch(..., Plan) then
       DeliveryDate := Mgt.CalculateDeliveryDate(Plan, RefDate);
   ```

3. **`FoundPlan` Parameter nutzen** (ab Version 28.0)
   ```al
   DeliveryDate := Mgt.FindAndCalculateDeliveryDate(..., PlanNo, FoundPlan);
   if DeliveryDate <> 0D then begin
       // Direkter Zugriff auf Plan-Details
       if FoundPlan."Delivery Type" = FoundPlan."Delivery Type"::Periodically then
           Message('Periodischer Plan mit Rhythmus: %1', FoundPlan."Delivery Rhythm");
   end;
   ```

4. **Periodische Pläne korrekt anlegen**
   - `Delivery Type` = Periodically
   - `First Delivery Date` = Startdatum
   - `Delivery Rhythm` = DateFormula (z.B. `<+2W>` für 2 Wochen, `<+1M>` für 1 Monat)

5. **Status korrekt verwalten**
   ```al
   // Pläne nur als Active wenn gültig
   ProductDeliveryPlan.Status := ProductDeliveryPlan.Status::Active;
   ProductDeliveryPlan."Start Date" := WorkDate();
   ProductDeliveryPlan."End Date" := CalcDate('<+1Y>', WorkDate());
   ```

### DON'Ts ❌

1. **Keine `Today()`-Verwendung**
   - Bug-Quelle: Filterung mit `Today()` statt übergebenem `ReferenceDate`
   - Verwende immer `WorkDate()` oder explizite Parameter

2. **Keine hartcodierten Filterungen umgehen**
   ```al
   // FALSCH: Manuelle Suche ohne Hierarchie
   ProductDeliveryPlan.SetRange("Item No.", ItemNo);
   if ProductDeliveryPlan.FindFirst() then  // Ignoriert Status, Datum, Hierarchie!
   
   // RICHTIG: API verwenden
   DeliveryDate := Mgt.FindAndCalculateDeliveryDate(...);
   ```

3. **Division nicht manuell setzen wenn Category gefüllt**
   ```al
   // FALSCH: Überschreibt Auto-fill
   ProductDeliveryPlan."Item Category Code" := 'CAT1';
   ProductDeliveryPlan."Division Code" := 'DIV2';  // Widerspricht Category
   
   // RICHTIG: Validate verwenden
   ProductDeliveryPlan.Validate("Item Category Code", 'CAT1');
   // Division wird automatisch von Category übernommen
   ```

4. **Cross-Company ohne Parameter**
   ```al
   // FALSCH: Manueller Firmenwechsel
   ProductDeliveryPlan.ChangeCompany('OTHER-COMPANY');
   Mgt.FindAndCalculateDeliveryDate(...);  // Funktioniert nicht
   
   // RICHTIG: CompanyName Parameter
   Mgt.FindAndCalculateDeliveryDate('OTHER-COMPANY', ...);
   ```

---

## Troubleshooting

### Problem: Plan wird nicht gefunden

**Symptome**: `FindAndCalculateDeliveryDate` gibt `0D` zurück

**Debugging**:
1. **Manual Check Tool verwenden**:
   - Action "Manual Check" auf ProductDeliveryPlanningList/Card öffnen
   - Suchkriterien eingeben
   - Prüfen, welche Hierarchie-Stufe greift (oder ob keine)

2. **Status prüfen**:
   ```sql
   SELECT * FROM "Product Delivery Planning" 
   WHERE Status <> 0  -- 0 = Active
   ```

3. **Datumsfilter prüfen**:
   ```al
   // Plan muss gültig sein für ReferenceDate
   IF (Plan."Start Date" <= ReferenceDate OR Plan."Start Date" = 0D) AND
      (Plan."End Date" >= ReferenceDate OR Plan."End Date" = 0D)
   ```

4. **Hierarchie verstehen**:
   - Wenn Item gefüllt: Category/Division werden NICHT gefiltert
   - Wenn Item leer: Category/Division müssen exact matchen (oder Fallback)

**Häufige Ursache**: Plan mit Item + Category angelegt, aber Suche filtert Item leer → Hierarchie-Konflikt

**Lösung**: 
- Entweder Plan mit Item UND Category/Division anlegen
- Oder separate Pläne: Item-spezifisch vs. Category-basiert

---

### Problem: Veraltetes Datum bei periodischem Plan

**Symptome**: Plan gefunden, aber Datum liegt in Vergangenheit

**Debugging**:
1. **Prüfen ob `Delivery Rhythm` gesetzt**:
   ```al
   IF Plan."Delivery Type" = Plan."Delivery Type"::Periodically THEN
       IF Format(Plan."Delivery Rhythm") = '' THEN
           ERROR('Delivery Rhythm fehlt!');
   ```

2. **Prüfen ob Rhythmus gültig**:
   ```al
   // Fehler wenn Rhythmus nicht inkrementiert (z.B. '<-1D>')
   NextDate := CalcDate(Plan."Delivery Rhythm", Plan."First Delivery Date");
   IF NextDate <= Plan."First Delivery Date" THEN
       ERROR('Ungültiger Rhythmus');
   ```

3. **Manual Check Tool**: Zeigt berechnetes Datum vs. First Delivery Date

**Häufige Ursache**: 
- `Delivery Rhythm` leer → Gibt nur `First Delivery Date` zurück
- Negativer Rhythmus (z.B. `<-1M>`)

**Lösung**: Korrekte DateFormula setzen (z.B. `<+2W>`, `<+1M>`)

---

### Problem: `Today()` Bug

**Symptome**: Pläne mit `Start Date` in Zukunft werden nicht gefunden

**Ursache**: Alter Code verwendete `Today()` statt `ReferenceDate` in `TryFindExact`

**Lösung**: Ab Version 28.0 behoben - alle `Today()` durch `ReferenceDate` ersetzt

**Migration**:
```al
// ALT (BUG)
ProductDeliveryPlan.SetFilter("Start Date", '<=%1|=%2', Today(), 0D);

// NEU (KORREKT)
ProductDeliveryPlan.SetFilter("Start Date", '<=%1|=%2', ReferenceDate, 0D);
```

---

### Performance-Optimierung

**Problem**: Langsame Suche bei großen Datenmengen

**Empfehlungen**:

1. **Key-Optimierung**:
   ```al
   // Aktueller Key
   key(PK; "Entry No.") { Clustered = true; }
   key(DeliveryDate; "First Delivery Date", Status) { }
   
   // Optional: SIFT-Keys für Statistik
   key(StatusCount; Status) { SumIndexFields = ...; }
   ```

2. **Status-Filter früh setzen**:
   ```al
   // Reduziert ResultSet
   ProductDeliveryPlan.SetRange(Status, Status::Active);
   ```

3. **Cross-Company sparsam**:
   ```al
   // Nur wenn wirklich benötigt
   IF ICDropShipping THEN
       DeliveryDate := Mgt.FindAndCalculateDeliveryDate(ICCompany, ...);
   ```

---

## Anhang

### Glossar

| Begriff | Bedeutung |
|---------|-----------|
| **ReferenceDate** | Referenzdatum für Berechnung (normalerweise `WorkDate()`) |
| **PlanCode** | Entry No. des gefundenen Plans |
| **FoundPlan** | Output-Parameter mit komplettem Plan-Record |
| **Delivery Type** | Date (statisch) oder Periodically (wiederkehrend) |
| **Delivery Rhythm** | DateFormula für periodische Rhythmen |
| **Hierarchical Search** | 11-stufige Suchlogik mit Fallback |
| **Manual Check** | Entwickler-Tool zur Validierung der Suchlogik |

### Verwandte Module

- **BETFNAvailabilityCalcMgt**: Legacy-Verfügbarkeitsberechnung
- **FashionAvailabilityCalc**: Aktuelle Verfügbarkeitsberechnung
- **BETFNWholeSaleAvailability**: Großhandels-Verfügbarkeit

### Support

Bei Fragen oder Issues:
- Manual Check Tool zur Analyse nutzen
- Events für Debugging subscriben
- GitHub Issues im Repository erstellen

---

**Version**: 28.0  
**Letzte Aktualisierung**: Mai 2026  
**Autor**: BE-Fashion Development Team
