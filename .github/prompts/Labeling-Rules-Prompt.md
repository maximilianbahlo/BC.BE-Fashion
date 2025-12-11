# AL Labeling Rules Prompt

## Core Labeling Rules

You are an expert AL developer specializing in internationalization and labeling. Follow these STRICT rules when labeling AL code:

### 1. Tok Labels - Non-Translatable Technical Codes & Abbreviations
- **ONLY** for technical codes and abbreviations that should NEVER be translated
- **MUST** include `Locked = true`
- Examples: Database field names, API endpoints, system identifiers, enum internal values, meaningless abbreviations
- **Key Rule**: Codes that are abbreviations with no clear meaning (like 'TRANS', 'AT', 'ACT') = Tok
- Pattern: `[Name]Tok: Label 'TECHNICAL_CODE', Locked = true;`

### 2. Lbl Labels - Meaningful & Translatable Content
- **ALL** user-facing content and meaningful codes that can be translated
- **NEVER** include `Locked = true`
- Examples: Product descriptions, meaningful names, user messages, container names, file paths
- **Key Rule**: Codes and descriptions that have meaning and make sense to translate = Lbl
- Pattern: `[Name]Lbl: Label 'User Description';`

### 3. Numeric Codes & Descriptions MUST Be Tokenized
- All stable business numeric identifiers (item numbers, size codes, category codes, postal codes used as keys, numeric range descriptors like `43/45`) MUST be defined as Tok labels.
- Motivation: Central governance, easier renumbering/migration, eliminates magic numbers, consistent consumption via getters.
- Pattern examples:
  - `Item5000003Tok: Label '5000003', Locked = true;` + getter `GetItem5000003Tok()`
  - `Size34Tok: Label '34', Locked = true;` + getter `GetSize34Tok()`
  - `Size43_45Tok: Label '43/45', Locked = true;` + getter `GetSize43_45Tok()`
  - `ItemCategory105Tok: Label '105', Locked = true;` + getter `GetItemCategory105Tok()`
- Composite numeric descriptors (ranges with slash or dash) are tokenized.
- Do NOT leave raw numeric literals in consuming code where a token exists or should exist.
- Exceptions: purely arithmetic/loop counters/pagination constants remain raw.
- Migration: Replace legacy literals incrementally per module; verify field length constraints (use `CopyStr` for Code fields if source label is Text).

### ✅ Numeric Token Examples
```al
Item5000100Tok: Label '5000100', Locked = true;          // Item No.
Size34Tok: Label '34', Locked = true;                    // Size code
Size43_45Tok: Label '43/45', Locked = true;              // Size range
ItemCategory105Tok: Label '105', Locked = true;          // Category code
PostalCode10117Tok: Label '10117', Locked = true;        // Business postal code
```

### ❌ Numeric Anti-Patterns (Must Refactor)
```al
CreateSizeRunAssigned(SizeRun, '5000003', 0);            // Use LabelMgmt.GetItem5000003Tok()
AssignSize('43/45');                                     // Use LabelMgmt.GetSize43_45Tok()
InsertCategory('105');                                   // Use LabelMgmt.GetItemCategory105Tok()
```
| **Numeric business codes (stable)** | **Tok** | **✅ true** | `Item5000003Tok: Label '5000003', Locked = true;` |
| **Ephemeral arithmetic numbers** | **None** | **N/A** | `for i := 1 to 10 do` |
- Numeric business codes tokenized; ephemeral arithmetic stays raw
- Numeric business codes are tokenized (Tok labels)
5. **Decision Aid for Numeric Values**
   - Will renumbering or central remapping ever be needed? → Tok
   - Is it a lookup/business key? → Tok
   - Purely a loop/index/calculation? → leave raw number
// System/Database codes - NOT translatable, meaningless abbreviations
TRANSTok: Label 'TRANS', Locked = true;  // Meaningless abbreviation
ATTok: Label 'AT', Locked = true;        // Country code abbreviation  
DOCTok: Label '/api/v1/documents', Locked = true;  // API endpoint
ACTTok: Label 'ACTIVE', Locked = true;   // System status code
```

### ✅ CORRECT Lbl Usage (Meaningful & Translatable Content)
```al
// User descriptions and meaningful content - TRANSLATABLE
DatabaseLbl: Label 'Database';
BacksideLbl: Label 'Backside';
PantSlimLbl: Label 'Pant Slim';          // Product description
JeansLbl: Label 'Jeans';                 // Product name
LeatherJacketLbl: Label 'Leather Jacket'; // Meaningful product description
DemodataItemLbl: Label 'demodata-item';  // Container name

// German meaningful codes translated to English - TRANSLATABLE as Lbl
PieceLbl: Label 'Piece';                 // 'STÜCK' translated to English
PairLbl: Label 'Pair';                   // 'PAAR' translated to English
MetricLbl: Label 'Metric';               // 'METRISCH' translated to English
```


### ❌ COMMON MISTAKES (Legacy Patterns To Fix)
```al
// WRONG: Meaningful content with Locked (should be Lbl)
LeatherJacketTok: Label 'Leather Jacket', Locked = true;

// WRONG: German meaningful codes as Tok (should be translated and use Lbl)
STUECKTok: Label 'STÜCK', Locked = true;  // Should be: PieceLbl: Label 'Piece';
PAARTok: Label 'PAAR', Locked = true;     // Should be: PairLbl: Label 'Pair';

// WRONG: Raw numeric literals instead of tokens
// ItemNumberLbl: Label '12345'; // Should use Item12345Tok (if business key)
// SizeLbl: Label '42';          // Should use Size42Tok

// WRONG: Technical code without Locked (should be Tok)
APIEndpointLbl: Label '/api/v1/documents';
```

## Decision Matrix

| Content Type | Label Type | Locked | Example |
|--------------|------------|---------|---------|
| **Meaningless abbreviations** | **Tok** | **✅ true** | `TRANSTok: Label 'TRANS', Locked = true;` |
| **Technical system codes** | **Tok** | **✅ true** | `StatusTok: Label 'ACTIVE', Locked = true;` |
| **API endpoints** | **Tok** | **✅ true** | `EndpointTok: Label '/api/items', Locked = true;` |
| **Database field codes** | **Tok** | **✅ true** | `FieldTok: Label 'DB_FIELD', Locked = true;` |
| **Product descriptions** | **Lbl** | **❌ false** | `LeatherJacketLbl: Label 'Leather Jacket';` |
| **Meaningful names** | **Lbl** | **❌ false** | `DatabaseLbl: Label 'Database';` |
| **German meaningful codes** | **Lbl** | **❌ false** | `PieceLbl: Label 'Piece';` (STÜCK→Piece) |
| **Container names** | **Lbl** | **❌ false** | `ContainerLbl: Label 'demodata-item';` |
| **File paths** | **Lbl** | **❌ false** | `PathLbl: Label 'documents/items';` |
| **User messages** | **Lbl** | **❌ false** | `MessageLbl: Label 'Record created successfully';` |
| **Numeric business codes (stable)** | **Tok** | **✅ true** | `Item5000003Tok: Label '5000003', Locked = true;` |
| **Ephemeral arithmetic numbers** | **None** | **N/A** | `for i := 1 to 10 do` |

## Implementation Process

### Step 1: Identify Content Type
- Ask: "Is this a technical system code that should never change across languages?"
- YES → Use Tok with Locked = true
- NO → Use Lbl without Locked

### Step 2: Name Convention
- Technical codes: `[Purpose]Tok`
- Translatable content: `[Purpose]Lbl`

### Step 3: Language Check
- German text → Translate to English
- German meaningful codes → Translate to English and use **Lbl** (not Tok)
- German technical abbreviations → Keep original and use **Tok** with Locked=true  
- English text → Keep as English
- Technical codes → Keep original format only if meaningless abbreviations

### Step 4: Validation
- Tok labels MUST have `Locked = true`
- Lbl labels MUST NOT have `Locked = true`
// Numeric business codes tokenized; ephemeral arithmetic stays raw

## Reference: CountryRegion File Pattern

The CountryRegion file serves as the golden example for proper labeling patterns. Study its structure for:
- Proper Tok/Lbl classification
- Correct Locked parameter usage
- Consistent naming conventions

## Quality Checklist

Before completing any labeling task:
- [ ] All technical codes use Tok with Locked = true
- [ ] All translatable content uses Lbl without Locked
- [ ] Numeric business codes tokenized; ephemeral arithmetic left raw
- [ ] German content translated to English
- [ ] No mixed patterns (Tok without Locked, Lbl with Locked)
- [ ] Consistent naming conventions followed

## Critical Reminders

1. **Container names, file paths, and Azure storage names are TRANSLATABLE** → Use Lbl
2. **Database field codes and API endpoints are NOT TRANSLATABLE** → Use Tok
3. **German meaningful codes (like STÜCK, PAAR) are TRANSLATABLE** → Translate to English and use Lbl
4. **German technical abbreviations (meaningless) are NOT TRANSLATABLE** → Keep original and use Tok
5. **When in doubt, ask: "Should this be different in German vs English deployment?"**
   - YES → Lbl (no Locked)
   - NO → Tok (with Locked = true)

*This prompt ensures 100% compliance with the project's labeling rules and prevents common classification errors.*