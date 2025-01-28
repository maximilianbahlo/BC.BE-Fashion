/// <summary>
/// [sales-bonus]
/// Modules: 
/// </summary>
table 5079348 "BET FN Sales Bonus Item"
{

    Caption = 'Sales Bonus Items';
    DataClassification = CustomerContent;
    LookupPageId = "BET FN Sales Bonus Item";
    DrillDownPageId = "BET FN Sales Bonus Item";

    fields
    {
        field(1; Type; Option)
        {
            Caption = 'Type';
            OptionCaption = 'Item,Brand,Vendor,Sales Person';
            OptionMembers = Item,Brand,Vendor,"Sales Person";
            ToolTip = 'Specifies the Type.';
        }
        field(2; "Code"; Code[20])
        {
            Caption = 'Code';
            TableRelation = if (Type = const(Item)) Item
            else
            if (Type = const(Brand)) "BET FN Brand"
            else
            if (Type = const(Vendor)) Vendor
            else
            if (Type = const("Sales Person")) "Salesperson/Purchaser";
            ToolTip = 'Specifies the Code.';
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
            Caption = 'Variant Code';
            TableRelation = "Item Variant".Code where("Item No." = field(Code));
            ToolTip = 'Specifies the Item Variant.';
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
            Caption = 'Colour Code';
            Description = 'BEDAV USC 27.10.15 Code10 => Code35';
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field(Code));
            ToolTip = 'Specifies the Colour.';
            trigger OnValidate()
            begin
                FashionGetVariant(Rec);
            end;
        }
        field(5; "Size Run"; Code[10])
        {
            Caption = 'Size Run Code';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" where("Item No." = field(Code));
            ToolTip = 'Specifies the Size Run.';
            trigger OnValidate()
            begin
                FashionGetVariant(Rec);
            end;
        }
        field(6; Size; Code[10])
        {
            Caption = 'Size Code';
            TableRelation = "BET FN Sizes Assigned".Size where("Size Run" = field("Size Run"));
            ToolTip = 'Specifies the Size.';
            trigger OnValidate()
            begin
                FashionGetVariant(Rec);
            end;
        }
        field(7; Subtype; Option)
        {
            Caption = 'Subtype';
            OptionCaption = ' ,Division,Main Waregroup,Item Category';
            OptionMembers = " ",Division,"Main Waregroup","Item Category";
            ToolTip = 'Specifies the Subtype.';
            trigger OnValidate()
            begin
                if Subtype = Subtype::" " then
                    "Sub Code" := '';
            end;
        }
        field(8; "Sub Code"; Code[20])
        {
            Caption = 'Sub Code';
            TableRelation = if (Subtype = const(Division)) "BET FN Division"
            else
            if (Subtype = const("Main Waregroup")) "BET FN Main Waregroup"
            else
            if (Subtype = const("Item Category")) "Item Category";
            ToolTip = 'Specifies the Sub Code.';
        }
        field(10; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
            TableRelation = Location;
            ToolTip = 'Specifies the Location Code.';
        }
        field(12; "Bonus Code"; Code[10])
        {
            Caption = 'Bonus Code';
            TableRelation = "BET FN Sales Bonus";
            ToolTip = 'Specifies the Bonus Code.';
        }
        field(13; "Bonus Amount"; Decimal)
        {

            CalcFormula = lookup("BET FN Sales Bonus".Amount where(Code = field("Bonus Code")));
            Caption = 'Bonus Amount';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Bonus Amount.';
        }
        field(14; "Start Date"; Date)
        {
            Caption = 'Start Date';
            ToolTip = 'Specifies the Start Date.';
        }
        field(15; "End Date"; Date)
        {
            Caption = 'End Date';
            ToolTip = 'Specifies the End Date.';
        }
        field(16; "Bonus Type"; Option)
        {
            // CalcFormula = Lookup("BET FN Sales Bonus".Type WHERE(Code = FIELD("Bonus Code")));
            Caption = 'Bonus Type';
            Editable = false;
            FieldClass = FlowField;
            OptionCaption = 'Amount,Percent';
            OptionMembers = Amount,Percent;
            ObsoleteState = Removed;
            ObsoleteReason = 'Removed';
            ObsoleteTag = '23.0';
        }
        field(17; "Sales Bonus Type"; Enum "BET FN Sales Bonus Type")
        {
            CalcFormula = lookup("BET FN Sales Bonus"."Sales Bonus Type" where(Code = field("Bonus Code")));
            Caption = 'Sales Bonus Type';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Bonus Type.';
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

    procedure FashionGetVariant(var BETFNSalesBonusItem: Record "BET FN Sales Bonus Item")
    var
        ItemVariant: Record "Item Variant";
    begin
        if (BETFNSalesBonusItem.Code <> '') then
            if (BETFNSalesBonusItem.Colour = '') or (BETFNSalesBonusItem."Size Run" = '') or (BETFNSalesBonusItem.Size = '') then begin
                if BETFNSalesBonusItem."Item Variant" <> '' then
                    BETFNSalesBonusItem."Item Variant" := '';
            end else
                if BETFNSalesBonusItem."Item Variant" <> '' then begin
                    ItemVariant.Get(Code, BETFNSalesBonusItem."Item Variant");
                    BETFNSalesBonusItem.TestField(Colour, ItemVariant."BET FN Colour");
                    BETFNSalesBonusItem.TestField("Size Run", ItemVariant."BET FN Size Run");
                    BETFNSalesBonusItem.TestField(Size, ItemVariant."BET FN Size");
                end else begin
                    ItemVariant.SetRange("Item No.", BETFNSalesBonusItem.Code);
                    ItemVariant.SetRange("BET FN Colour", BETFNSalesBonusItem.Colour);
                    ItemVariant.SetRange("BET FN Size Run", BETFNSalesBonusItem."Size Run");
                    ItemVariant.SetRange("BET FN Size", BETFNSalesBonusItem.Size);
                    ItemVariant.FindFirst();
                    BETFNSalesBonusItem."Item Variant" := ItemVariant.Code
                end;
    end;
}

