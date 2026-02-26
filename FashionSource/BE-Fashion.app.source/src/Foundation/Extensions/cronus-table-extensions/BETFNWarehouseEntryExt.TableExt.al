/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5232684 "BET FN Warehouse Entry Ext" extends "Warehouse Entry"
{
    fields
    {
        field(5232650; "BET FN Vendor Item No"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor Item No.';
            TableRelation = Item."Vendor Item No.";
            ObsoleteState = Removed;
            ObsoleteReason = '#29271 Pending removal - field will be replaced with field BET FN Vendor Item No 50';
            ObsoleteTag = '23.1';
        }
        field(5232673; "BET FN Vendor Item No 50"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor Item No.';
            TableRelation = Item."Vendor Item No.";
        }
        field(5232651; "BET FN EAN Code"; Code[20])
        {

            CalcFormula = lookup("BET FN EAN".Code where("Item No." = field("Item No."),
                                                 "Variant Code" = field("Variant Code")));
            Caption = 'EAN Code';
            Editable = false;
            FieldClass = FlowField;
            ObsoleteState = Pending;
            ObsoleteReason = '#38558: replaced by BET FN GTIN Code. Switch to the new field immediately.';
            ObsoleteTag = '26.3';
        }
        field(5232663; "BET FN GTIN Code"; Code[50])
        {

            CalcFormula = lookup("Item Reference"."Reference No." where("Item No." = field("Item No."), "Variant Code" = field("Variant Code"), "Reference Type" = filter("BET FN GTIN" | "BET FN Lot GTIN")));
            Caption = 'GTIN';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5232652; "BET FN Item No 2"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No. 2';
            ToolTip = 'Specifies the Item No. 2.';
        }
        field(5232653; "BET FN Item Category Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item Category Code';
            TableRelation = "Item Category";
        }
        field(5232654; "BET FN Item Ledger Entry No"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Item Ledger Entry No.';
        }
        field(5232655; "BET FN Open"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Offen';
            ToolTip = 'Specifies if the entry is open.';
            ObsoleteState = Pending;
            ObsoleteReason = '#47924 - Not useful anymore since BC14';
            ObsoleteTag = '27.4';
        }
        field(5232656; "BET FN Positive"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Positive';
            ToolTip = 'Specifies if the entry is positive.';
            ObsoleteState = Pending;
            ObsoleteReason = '#47924 - Not useful anymore since BC14';
            ObsoleteTag = '27.4';
        }
        field(5232657; "BET FN Closed By Entry No"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Closed by Entry No.';
            ObsoleteState = Pending;
            ObsoleteReason = '#47924 - Not useful anymore since BC14';
            ObsoleteTag = '27.4';
        }
        field(5232658; "BET FN Remaining Quantity"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Remaining Quantity';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies the Remaining Quantity.';
            ObsoleteState = Pending;
            ObsoleteReason = '#47924 - Not useful anymore since BC14';
            ObsoleteTag = '27.4';
        }
        field(5232659; "BET FN Remaining Quantity Base"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Remaining Quantity (Base)';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies the Remaining Quantity (Base).';
            ObsoleteState = Pending;
            ObsoleteReason = '#47924 - Not useful anymore since BC14';
            ObsoleteTag = '27.4';
        }
        field(5232660; "BET FN Source Type Name"; Text[30])
        {

            CalcFormula = lookup(AllObjWithCaption."Object Name" where("Object Type" = const(Table),
                                                    "Object ID" = field("Source Type")));
            Caption = 'Source Type Name';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Source Type Name.';
        }
        field(5232661; "BET FN To Location Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'To Location Code';
            TableRelation = Location;
            ToolTip = 'Specifies the To Location Code.';
        }
        field(5232662; "BET FN Registering Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Registering Time';
            ToolTip = 'Specifies the Registering Time.';
        }
        field(5232670; "BET FN Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Run Code';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Size Run.';
        }
        field(5232671; "BET FN Size"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Code';
            TableRelation = "BET FN Sizes Assigned".Size where("Size Run" = field("BET FN Size Run"));
            ToolTip = 'Specifies the Size.';
        }
        field(5232672; "BET FN Colour"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Code';
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Colour.';
        }
    }

    keys
    {
        key(BETFN_ItemBinVarLoc; "Item No.", "Bin Code", "Variant Code", "Location Code", "Unit of Measure Code")
        {
            IncludedFields = "Qty. (Base)";
        }

    }
}
