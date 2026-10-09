/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5079296 "BET FN Pstd Phys Invt OrdL Ext" extends "Pstd. Phys. Invt. Order Line"
{
    // Fashion [consignment]
    // 

    fields
    {
        field(5079204; "BET FN Identification Nos Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Ident Numbers Type';
            OptionCaption = 'Default,Single Ident,Group Ident,EAN';
            OptionMembers = Default,"Single Ident","Group Ident",EAN;
            ObsoleteState = Pending;
            ObsoleteReason = 'Replaced by BET FN Ident Nos Type Enum (field 5079206). Use the new Enum field for extensibility.';
            ObsoleteTag = '27.0';

            trigger OnValidate()
            var
                IdentNosTypeEnum: Enum "BET FN Identification Nos Type";
            begin
                // Sync old Option field to new Enum field for backward compatibility
#pragma warning disable AL0432
                IdentNosTypeEnum := Enum::"BET FN Identification Nos Type".FromInteger("BET FN Identification Nos Type");
#pragma warning restore AL0432
                "BET FN Ident Nos Type Enum" := IdentNosTypeEnum;
            end;
        }
        field(5079206; "BET FN Ident Nos Type Enum"; Enum "BET FN Identification Nos Type")
        {
            DataClassification = CustomerContent;
            Caption = 'Ident Numbers Type';
            AllowInCustomizations = AsReadWrite;

            trigger OnValidate()
            begin
                // Sync new Enum field back to old Option field for backward compatibility
#pragma warning disable AL0432
                "BET FN Identification Nos Type" := "BET FN Ident Nos Type Enum".AsInteger();
#pragma warning restore AL0432
            end;
        }
        field(5079205; "BET FN Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Run Code';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" where("Item No." = field("Item No."));
        }
        field(5079207; "BET FN Size"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Code';
            TableRelation = "BET FN Sizes Assigned".Size where("Size Run" = field("BET FN Size Run"));
        }
        field(5079208; "BET FN Cost Amount"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Cost Amount';
        }
        field(5079209; "BET FN No 2"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'No. 2';
            TableRelation = Item where("No. 2" = field("BET FN No 2"));
            ToolTip = 'Specifies the No. 2.';
        }
        field(5079215; "BET FN Colour"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Code';
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));
        }
        field(5079217; "BET FN Statistic Colour Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Statistic Colour Code';
            Editable = false;
            TableRelation = "BET FN Statistic Colour";
        }
        field(5079220; "BET FN EAN Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'EAN Code';
            TableRelation = if ("Item No." = filter(<> '')) "BET FN EAN".Code where("Item No." = field("Item No."))
            else
            if ("Item No." = filter(= '')) "BET FN EAN".Code;
            ValidateTableRelation = false;
            ObsoleteState = Removed;
            ObsoleteReason = '#38558: replaced by BET FN GTIN Code. Switch to the new field immediately.';
            ObsoleteTag = '26.3';
        }
        field(5079221; "BET FN GTIN Code"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'GTIN';
            TableRelation = if ("Item No." = filter(<> '')) "Item Reference"."Reference No." where("Item No." = field("Item No."), "Reference Type" = filter("BET FN GTIN" | "BET FN Lot GTIN"))
            else if ("Item No." = filter(= '')) "Item Reference"."Reference No." where("Reference Type" = filter("BET FN GTIN" | "BET FN Lot GTIN"));
            ValidateTableRelation = false;
        }
        field(5079230; "BET FN Season"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Season Code';
            TableRelation = "BET FN Season";
        }
        field(5079265; "BET FN Brand"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Brand Code';
        }
        field(5079280; "BET FN Division"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Division Code';
            Editable = false;
            TableRelation = "BET FN Division";
        }
        field(5079281; "BET FN Main Waregroup"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Main Waregroup Code';
            Editable = false;
            TableRelation = "BET FN Main Waregroup";
        }
        field(5079310; "BET FN Label Price"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatType = 2;
            Caption = 'Label Price';
        }
        field(5079315; "BET FN Gross Sales Price LCY"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatType = 2;
            Caption = 'Gross Sales Price (LCY)';
        }
        field(5407700; "BET FN Retail Consignment Type"; Enum "BET FN Retail Consignment Type")
        {
            DataClassification = CustomerContent;
            Caption = 'Retail Consignment Type';
        }
    }

    keys
    {
        // Alte Fashion Keys: 
        // TK 24.090.21 Kann so nicht angelegt werden - bei Beadrf muss die Belgnummer geklont werden und darauf der Sift
        // key(Key1; "Document No.", "Line No.")
        // {
        //     Clustered = true;
        //     SumIndexFields = "Cost Amount";
        // }
    }
}
