/// <summary>
/// [replenishment]
/// Modules: 
/// </summary>
table 5079395 "BET FN Keep In Stock Qties"
{
    Caption = 'Keep in Stock Quantities';
    DrillDownPageId = "BET FN Keep In Stock Qty Lt";
    LookupPageId = "BET FN Keep In Stock Qty Lt";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "BET FN Keep In Stock Qties" = rm,
        tabledata "Item" = r,
        tabledata "Item Variant" = r;

    fields
    {
        field(1; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item;
            ToolTip = 'Specifies the Item No.';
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
            ToolTip = 'Specifies the Variant Code.';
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
            ToolTip = 'Specifies the Lagerortcode.';
        }
        field(4; "Starting Date"; Date)
        {
            Caption = 'Starting Date';
            ToolTip = 'Specifies the Starting Date.';
        }
        field(5; "Ending Date"; Date)
        {
            Caption = 'Ending Date';
            ToolTip = 'Specifies the Ending Date.';
        }
        field(10; "Size Run"; Code[10])
        {
            Caption = 'Size Run Code';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Size Run.';
        }
        field(11; Size; Code[10])
        {
            Caption = 'Size Code';
            TableRelation = "BET FN Sizes Assigned".Size where("Size Run" = field("Size Run"));
            ToolTip = 'Specifies the Size.';
        }
        field(12; Colour; Code[35])
        {
            Caption = 'Colour Code';
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Colour.';
        }
        field(13; "Colour Desription"; Text[50])
        {

            CalcFormula = lookup("BET FN Colours Assigned"."Colour Description" where("Item No." = field("Item No."),
                                                                                "Colour Code" = field(Colour)));
            Caption = 'Colour Description';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Colour Description.';
        }
        field(50; "Keep in Stock Quantity"; Decimal)
        {
            BlankZero = true;
            Caption = 'Keep in Stock Quantity';
            DecimalPlaces = 0 : 3;
            ToolTip = 'Specifies the Keep in Stock Quantity.';
        }
        field(51; "Min. Keep in Stock Qty."; Decimal)
        {
            BlankZero = true;
            Caption = 'Minimum Keep in Stock Quantity';
            MinValue = 0;
            DecimalPlaces = 0 : 3;
            ToolTip = 'Specifies the minimum inventory for this SKU. If the inventory is less than this minimum quantity, the replenishment to refill up to the "Keep In Stock Quantity" will be triggered.';
        }
        field(59; "Unit of Measure"; Code[10])
        {
            Caption = 'Unit of Measure';
        }
        field(60; "Source Type"; Enum "Keep In Stock Source Type")
        {
            Caption = 'Source Type';
            ToolTip = 'Specifies the Source Type of the keep in stock quantity.';
        }
        field(61; "Source No."; Code[20])
        {
            Caption = 'Source No.';
            ToolTip = 'Specifies the Source No. of the keep in stock quantity.';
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
        key(Key5; "Item No.", "Location Code", "Starting Date", "Ending Date")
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
        if Item."BET FN Ident Nos Type Enum" <> Item."BET FN Ident Nos Type Enum"::Default then begin
            if "Variant Code" = '' then
                Error(FieldMustBeFilledErr, Rec.FieldCaption("Variant Code"));
            if Item."BET FN NOS Order Limit Qty" <> 0 then
                "Min. Keep in Stock Qty." := Item."BET FN NOS Order Limit Qty";

            if ItemVariant.Get("Item No.", "Variant Code") then begin
                Colour := ItemVariant."BET FN Colour";
                Size := ItemVariant."BET FN Size";
                "Size Run" := ItemVariant."BET FN Size Run";
                if ItemVariant."BET FN NOS Order Limit Qty" <> 0 then
                    "Min. Keep in Stock Qty." := ItemVariant."BET FN NOS Order Limit Qty";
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

