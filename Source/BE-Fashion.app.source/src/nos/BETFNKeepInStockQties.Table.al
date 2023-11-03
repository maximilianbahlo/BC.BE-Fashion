/// <summary>
/// [nos]
/// Modules: 
/// </summary>
table 5079395 "BET FN Keep In Stock Qties"
{
    // Fashion NOS
    // 
    // BEDAV USC 18.06.14 OnValidate-Trigger von Item No. und Variant Code
    // BEDAV USC 05.03.14 globale Variablen auf lokal geändert
    //                    OnInsert-Trigger überarbeitet
    // BEDAV USC 29.10.15 Anpassung an neues Farbdatenmodell

    Caption = 'Keep in Stock Quantities';
    DrillDownPageID = "BET FN Keep In Stock Qty Lt";
    LookupPageID = "BET FN Keep In Stock Qty Lt";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Item No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No.';
            TableRelation = Item;

            trigger OnValidate()
            var
                Item_LT: Record Item;
            begin
                // BEDAV USC 18.06.14..
                if Item_LT.Get("Item No.") then
                    Validate("Unit of Measure", Item_LT."Base Unit of Measure");
                // ..BEDAV USC 18.06.14
            end;
        }
        field(2; "Variant Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Variant Code';
            TableRelation = "Item Variant".Code where("Item No." = field("Item No."));

            trigger OnValidate()
            var
                ItemVariant_LT: Record "Item Variant";
            begin
                // BEDAV USC 18.06.14..
                if ItemVariant_LT.Get("Item No.", "Variant Code") then begin
                    Validate("Size Run", ItemVariant_LT."BET FN Size Run");
                    Validate(Size, ItemVariant_LT."BET FN Size");
                    Validate(Colour, ItemVariant_LT."BET FN Colour");
                end;
                // ..BEDAV USC 18.06.14
            end;
        }
        field(3; "Location Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Location Code';
            TableRelation = Location;
        }
        field(4; "Starting Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Starting Date';
        }
        field(5; "Ending Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Ending Date';
        }
        field(10; "Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Run Code';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" where("Item No." = field("Item No."));
        }
        field(11; Size; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Code';
            TableRelation = "BET FN Sizes Assigned".Size where("Size Run" = field("Size Run"));
        }
        field(12; Colour; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Code';
            Description = 'BEDAV USC 29.10.15 Code10 => Code35';
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));
        }
        field(13; "Colour Desription"; Text[50])
        {

            CalcFormula = lookup("BET FN Colours Assigned"."Colour Description" where("Item No." = field("Item No."),
                                                                                "Colour Code" = field(Colour)));
            Caption = 'Colour Description';
            Description = 'beterna MTH 15.02.17';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50; "Keep in Stock Quantity"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Keep in Stock Quantity';
            DecimalPlaces = 0 : 3;
        }
        field(59; "Unit of Measure"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Unit of Measure';
        }
    }

    keys
    {
        key(Key1; "Item No.", "Variant Code", "Location Code", "Starting Date")
        {
            Clustered = true;
        }
        key(Key2; "Item No.", Colour, "Location Code")
        {
        }
        key(Key3; "Variant Code", "Item No.")
        {
        }
        key(Key4; "Item No.", Colour, "Size Run", Size, "Starting Date")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnInsert()
    var
        Item_LT: Record Item;
        ItemVariant_LT: Record "Item Variant";
    begin
        TestField("Item No.");
        Item_LT.Get("Item No.");

        TestField("Location Code");

        if Item_LT."BET FN Identification Nos Type" <> Item_LT."BET FN Identification Nos Type"::Default then begin
            TestField("Variant Code");
            if ItemVariant_LT.Get("Item No.", "Variant Code") then begin
                Colour := ItemVariant_LT."BET FN Colour";
                Size := ItemVariant_LT."BET FN Size";
                "Size Run" := ItemVariant_LT."BET FN Size Run";
            end;
        end;
    end;

    trigger OnModify()
    var
        Item_LT: Record Item;
    begin
        TestField("Item No.");
        Item_LT.Get("Item No.");
        TestField("Variant Code");
        TestField("Location Code");
    end;

    trigger OnRename()
    var
        RenameNotAllowedErr: Label 'Rename is not allowed.';
    begin
        Error(RenameNotAllowedErr);
    end;
}

