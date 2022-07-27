/// <summary>
/// [sales-bonus]
/// Modules: 
/// </summary>
table 5079348 "BET FN Sales Bonus Item"
{
    // BEDAV USC 27.10.15 Anpassung an neues Farbdatenmodell

    Caption = 'Sales Bonus Items';
    DataClassification = CustomerContent;

    fields
    {
        field(1; Type; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Type';
            OptionCaption = 'Item,Brand,Vendor,Sales Person';
            OptionMembers = Item,Brand,Vendor,"Sales Person";
        }
        field(2; "Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Code';
            TableRelation = if (Type = CONST(Item)) Item
            else
            if (Type = CONST(Brand)) "BET FN Brand"
            else
            if (Type = CONST(Vendor)) Vendor
            else
            if (Type = CONST("Sales Person")) "Salesperson/Purchaser";

            trigger OnValidate()
            begin
                if Type = Type::Item then begin
                    Subtype := Subtype::" ";
                    "Sub Code" := '';
                end else begin
                    "Item Variant" := '';
                    Colour := '';
                    "Size Run" := '';
                    Size := '';
                end;
            end;
        }
        field(3; "Item Variant"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Variant Code';
            TableRelation = "Item Variant".Code WHERE("Item No." = FIELD(Code));

            trigger OnValidate()
            var
                ItemVariant_LT: Record "Item Variant";
            begin
                if "Item Variant" <> '' then begin
                    ItemVariant_LT.Get(Code, "Item Variant");
                    Validate(Colour, ItemVariant_LT."BET FN Colour");
                    Validate("Size Run", ItemVariant_LT."BET FN Size Run");
                    Validate(Size, ItemVariant_LT."BET FN Size");
                end;
            end;
        }
        field(4; Colour; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Code';
            Description = 'BEDAV USC 27.10.15 Code10 => Code35';
            TableRelation = "BET FN Colours Assigned"."Colour Code" WHERE("Item No." = FIELD(Code));

            trigger OnValidate()
            begin
                FashionGetVariant(Rec);
            end;
        }
        field(5; "Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Run Code';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" WHERE("Item No." = FIELD(Code));

            trigger OnValidate()
            begin
                FashionGetVariant(Rec);
            end;
        }
        field(6; Size; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Code';
            TableRelation = "BET FN Sizes Assigned".Size WHERE("Size Run" = FIELD("Size Run"));

            trigger OnValidate()
            begin
                FashionGetVariant(Rec);
            end;
        }
        field(7; Subtype; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Subtype';
            OptionCaption = ' ,Division,Main Waregroup,Item Category';
            OptionMembers = " ",Division,"Main Waregroup","Item Category";

            trigger OnValidate()
            begin
                if Subtype = Subtype::" " then
                    "Sub Code" := '';
            end;
        }
        field(8; "Sub Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Sub Code';
            TableRelation = if (Subtype = CONST(Division)) "BET FN Division"
            else
            if (Subtype = CONST("Main Waregroup")) "BET FN Main Waregroup"
            else
            if (Subtype = CONST("Item Category")) "Item Category";
        }
        field(10; "Location Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Location Code';
            TableRelation = Location;
        }
        field(12; "Bonus Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Bonus Code';
            TableRelation = "BET FN Sales Bonus";
        }
        field(13; "Bonus Amount"; Decimal)
        {

            CalcFormula = Lookup("BET FN Sales Bonus".Amount WHERE(Code = FIELD("Bonus Code")));
            Caption = 'Bonus Amount';
            Editable = false;
            FieldClass = FlowField;
        }
        field(14; "Start Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Start Date';
        }
        field(15; "End Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'End Date';
        }
        field(16; "Bonus Type"; Option)
        {
            CalcFormula = Lookup("BET FN Sales Bonus".Type WHERE(Code = FIELD("Bonus Code")));
            Caption = 'Bonus Type';
            Editable = false;
            FieldClass = FlowField;
            OptionCaption = 'Amount,Percent';
            OptionMembers = Amount,Percent;
            ObsoleteState = Pending;
            ObsoleteReason = 'v20 #18473 field will be replaced by new field Sales Bonus Type';
            ObsoleteTag = '20.2';
        }
        field(17; "Sales Bonus Type"; Enum "BET FN Sales Bonus Type")
        {
            CalcFormula = Lookup("BET FN Sales Bonus"."Sales Bonus Type" WHERE(Code = FIELD("Bonus Code")));
            Caption = 'Sales Bonus Type';
            Editable = false;
            FieldClass = FlowField;
        }
    }

    keys
    {
        key(Key1; Type, "Code", "Item Variant", Colour, "Size Run", Size, Subtype, "Sub Code", "Location Code", "Start Date")
        {
            Clustered = true;
        }
        key(Key2; "Bonus Code", "Start Date")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnRename()
    var
        RenameNotAllowedErr: Label 'Rename is not allowed.';
    begin
        Error(RenameNotAllowedErr);
    end;

    procedure FashionGetVariant(var SalesBonusItem_PT: Record "BET FN Sales Bonus Item")
    var
        ItemVariant_LT: Record "Item Variant";
    begin
        if (SalesBonusItem_PT.Code <> '') then
            if (SalesBonusItem_PT.Colour = '') or (SalesBonusItem_PT."Size Run" = '') or (SalesBonusItem_PT.Size = '') then begin
                if SalesBonusItem_PT."Item Variant" <> '' then
                    SalesBonusItem_PT."Item Variant" := '';
            end else
                if SalesBonusItem_PT."Item Variant" <> '' then begin
                    ItemVariant_LT.Get(Code, SalesBonusItem_PT."Item Variant");
                    SalesBonusItem_PT.TestField(Colour, ItemVariant_LT."BET FN Colour");
                    SalesBonusItem_PT.TestField("Size Run", ItemVariant_LT."BET FN Size Run");
                    SalesBonusItem_PT.TestField(Size, ItemVariant_LT."BET FN Size");
                end else begin
                    ItemVariant_LT.SetRange("Item No.", SalesBonusItem_PT.Code);
                    ItemVariant_LT.SetRange("BET FN Colour", SalesBonusItem_PT.Colour);
                    ItemVariant_LT.SetRange("BET FN Size Run", SalesBonusItem_PT."Size Run");
                    ItemVariant_LT.SetRange("BET FN Size", SalesBonusItem_PT.Size);
                    ItemVariant_LT.Find('-');
                    SalesBonusItem_PT."Item Variant" := ItemVariant_LT.Code
                end;
    end;
}

