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
    DrillDownPageId = "BET FN Keep In Stock Qty Lt";
    LookupPageId = "BET FN Keep In Stock Qty Lt";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item;

            trigger OnValidate()
            var
                Item: Record Item;
            begin
                if Item.Get("Item No.") then
                    Validate("Unit of Measure", Item."Base Unit of Measure");
            end;
        }
        field(2; "Variant Code"; Code[10])
        {
            Caption = 'Variant Code';
            TableRelation = "Item Variant".Code where("Item No." = field("Item No."));

            trigger OnValidate()
            var
                ItemVariant: Record "Item Variant";
            begin
                if ItemVariant.Get("Item No.", "Variant Code") then begin
                    Validate("Size Run", ItemVariant."BET FN Size Run");
                    Validate(Size, ItemVariant."BET FN Size");
                    Validate(Colour, ItemVariant."BET FN Colour");
                end;
            end;
        }
        field(3; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
            TableRelation = Location;
        }
        field(4; "Starting Date"; Date)
        {
            Caption = 'Starting Date';
        }
        field(5; "Ending Date"; Date)
        {
            Caption = 'Ending Date';
        }
        field(10; "Size Run"; Code[10])
        {
            Caption = 'Size Run Code';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" where("Item No." = field("Item No."));
        }
        field(11; Size; Code[10])
        {
            Caption = 'Size Code';
            TableRelation = "BET FN Sizes Assigned".Size where("Size Run" = field("Size Run"));
        }
        field(12; Colour; Code[35])
        {
            Caption = 'Colour Code';
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));
        }
        field(13; "Colour Desription"; Text[50])
        {

            CalcFormula = lookup("BET FN Colours Assigned"."Colour Description" where("Item No." = field("Item No."),
                                                                                "Colour Code" = field(Colour)));
            Caption = 'Colour Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50; "Keep in Stock Quantity"; Decimal)
        {
            BlankZero = true;
            Caption = 'Keep in Stock Quantity';
            DecimalPlaces = 0 : 3;
        }
        field(59; "Unit of Measure"; Code[10])
        {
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
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        FieldMustBeFilledErr: Label 'The field %1 must be filled.', Comment = '%1 Fieldcaption';
    begin
        if "Item No." = '' then
            Error(FieldMustBeFilledErr, Rec.FieldCaption("Item No."));
        if "Location Code" = '' then
            Error(FieldMustBeFilledErr, Rec.FieldCaption("Location Code"));

        Item.Get("Item No.");
        if Item."BET FN Identification Nos Type" <> Item."BET FN Identification Nos Type"::Default then begin
            if "Variant Code" = '' then
                Error(FieldMustBeFilledErr, Rec.FieldCaption("Variant Code"));

            if ItemVariant.Get("Item No.", "Variant Code") then begin
                Colour := ItemVariant."BET FN Colour";
                Size := ItemVariant."BET FN Size";
                "Size Run" := ItemVariant."BET FN Size Run";
            end;
        end;

        CheckMultipleApplicableStartingDates()
    end;

    trigger OnModify()
    var
        FieldMustBeFilledErr: Label 'The field %1 must be filled.', Comment = '%1 Fieldcaption';
    begin
        if "Item No." = '' then
            Error(FieldMustBeFilledErr, Rec.FieldCaption("Item No."));
        if "Variant Code" = '' then
            Error(FieldMustBeFilledErr, Rec.FieldCaption("Variant Code"));
        if "Location Code" = '' then
            Error(FieldMustBeFilledErr, Rec.FieldCaption("Location Code"));
    end;

    trigger OnRename()
    var
        RenameNotAllowedErr: Label 'Rename is not allowed.';
    begin
        Error(RenameNotAllowedErr);
    end;

    /// <summary>
    /// Checks if the item variant on the current line has multiple applicable lines with different starting dates. 
    /// If this is the case set an ending date = starting date - 1 for all lines with a starting date earlier than the current one. 
    /// </summary>
    local procedure CheckMultipleApplicableStartingDates()
    var
        BETFNKeepInStockQties: Record "BET FN Keep In Stock Qties";
    begin
        if Rec."Starting Date" = 0D then
            exit;

        BETFNKeepInStockQties.Reset();
        BETFNKeepInStockQties.SetCurrentKey("Item No.", "Variant Code", "Location Code", "Starting Date");
        BETFNKeepInStockQties.SetRange("Item No.", Rec."Item No.");
        BETFNKeepInStockQties.SetRange("Variant Code", Rec."Variant Code");
        BETFNKeepInStockQties.SetRange("Location Code", Rec."Location Code");
        BETFNKeepInStockQties.SetFilter("Starting Date", '<%1&<>%2', Rec."Starting Date", 0D);
        BETFNKeepInStockQties.SetRange("Ending Date", 0D);
        if BETFNKeepInStockQties.IsEmpty() then
            exit;

        BETFNKeepInStockQties.ModifyAll("Ending Date", Rec."Starting Date" - 1);
    end;
}

