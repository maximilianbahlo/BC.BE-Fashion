namespace BeTerna.Fashion.Inventory.Lot.Document;

using Microsoft.Inventory.Item;
using BeTerna.Fashion.Inventory.Lot;


table 5079212 "BET FN Lot Line"
{

    Caption = 'Lot Line';
    DataCaptionFields = "Item No.", "Lot Code";
    DrillDownPageId = "BET FN Lot Line Subpage";
    LookupPageId = "BET FN Lot Line Subpage";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;

    fields
    {
        field(3; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            ToolTip = 'Specifies the Item No.';
            NotBlank = true;
            TableRelation = Item;
        }
        field(4; "Line No."; Integer)
        {
            Caption = 'Line No.';
            ToolTip = 'Specifies the Line No.';
            NotBlank = true;
        }
        field(5; "Line Type"; Option)
        {
            Caption = 'Line Type';
            ToolTip = 'Specifies the Line Type.';
            OptionCaption = 'Colour,Size';
            OptionMembers = Colour,Size;
        }
        field(6; Colour; Code[35])
        {
            Caption = 'Colour Code';
            ToolTip = 'Specifies the Colour Code.';
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));
        }
        field(7; "Packing Units"; Decimal)
        {
            Caption = 'Packing Units';
            ToolTip = 'Specifies the Packing Units.';
        }
        field(8; "Lot Code"; Code[10])
        {
            Caption = 'Lot Code';
            ToolTip = 'Specifies the Lot Code.';
            TableRelation = "BET FN Lot Header"."Lot Code" where("Item No." = field("Item No."));
            NotBlank = true;
        }
        field(9; "Size Run"; Code[10])
        {
            Caption = 'Size Run Code';
            ToolTip = 'Specifies the Size Run.';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" where("Item No." = field("Item No."));
        }
        field(10; Text; Text[50])
        {
            Caption = 'Text';
            ToolTip = 'Specifies the Text.';
        }
        field(11; "Unit Cost"; Decimal)
        {
            Caption = 'Unit Cost';
        }
        field(12; "Gross Sales Price"; Decimal)
        {
            AutoFormatType = 2;
            Caption = 'Gross Sales Price';
        }
        field(13; "Vendor Item No."; Code[35])
        {
            Caption = 'Vendor Item No.';
            ObsoleteState = Removed;
            ObsoleteReason = '#29271 Removed - field will be replaced with field Vendor Item No 50';
            ObsoleteTag = '23.1';
        }
        field(14; "Vendor Item No. 50"; Code[50])
        {
            Caption = 'Vendor Item No.';
        }
        field(15; "Size Line No."; Integer)
        {
            Caption = 'Variant Size Run Colour Loc';
        }
        field(16; "Item Lot Line Type"; Enum "Item Lot Line Type")
        {
            Caption = 'Item Lot Line Type';
            ToolTip = 'Specifies the Item Lot Line Type.';
        }
        field(17; "Size Run Type Code"; Code[10])
        {
            Caption = 'Size Run Type Code';
            ToolTip = 'Specifies the size run type code.';
            TableRelation = "BET FN Lot Header"."Size Run Type Code";
        }
        field(60; "Qty. per Lot Colour"; Decimal)
        {
            Caption = 'Qty. per Lot Colour';
            DecimalPlaces = 0 : 3;
        }
        field(61; "Quantity per Lot"; Decimal)
        {

            CalcFormula = sum("BET FN Lot Line"."Qty. per Lot Colour" where("Item No." = field("Item No."),
                                                                      "Lot Code" = field("Lot Code"),
                                                                      "Line Type" = const(Colour)));
            Caption = 'Quantity per Lot';
            DecimalPlaces = 0 : 3;
            Editable = false;
            FieldClass = FlowField;
        }
        field(62; "Amount per Lot Colour"; Decimal)
        {
            AutoFormatType = 2;
            Caption = 'Amount per Lot Colour';
        }
        field(63; "Sales Amount per Lot"; Decimal)
        {

            AutoFormatType = 2;
            BlankZero = true;
            CalcFormula = sum("BET FN Lot Line"."Amount per Lot Colour" where("Item No." = field("Item No."),
                                                                        "Lot Code" = field("Lot Code"),
                                                                        "Line Type" = const(Colour)));
            Caption = 'Sales Amount per Lot';
            Editable = false;
            FieldClass = FlowField;
        }
        field(65; "Total Quantity (Colour,Base)"; Decimal)
        {
            BlankZero = true;
            Caption = 'Total Quantity';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies the Total Quantity (Colour,Base).';
        }
        field(66; "Sales Amount (Colour,Base)"; Decimal)
        {
            AutoFormatType = 1;
            Caption = 'Sales Amount (Colour,Base)';
        }
        field(68; "Purchase Amount (Colour,Base)"; Decimal)
        {
            AutoFormatType = 1;
            Caption = 'Purchase Amount (Colour,Base)';
        }
        field(72; "Unit Price"; Decimal)
        {
            AutoFormatType = 2;
            Caption = 'Unit Price';
        }
        field(101; "Field 1"; Code[10])
        {
            Caption = 'Size 1';
            ToolTip = 'Specifies the Size 1.';
        }
        field(102; "Field 2"; Code[10])
        {
            Caption = 'Size 2';
            ToolTip = 'Specifies the Size 2.';
        }
        field(103; "Field 3"; Code[10])
        {
            Caption = 'Size 3';
            ToolTip = 'Specifies the Size 3.';
        }
        field(104; "Field 4"; Code[10])
        {
            Caption = 'Size 4';
            ToolTip = 'Specifies the Size 4.';
        }
        field(105; "Field 5"; Code[10])
        {
            Caption = 'Size 5';
            ToolTip = 'Specifies the Size 5.';
        }
        field(106; "Field 6"; Code[10])
        {
            Caption = 'Size 6';
            ToolTip = 'Specifies the Size 6.';
        }
        field(107; "Field 7"; Code[10])
        {
            Caption = 'Size 7';
            ToolTip = 'Specifies the Size 7.';
        }
        field(108; "Field 8"; Code[10])
        {
            Caption = 'Size 8';
            ToolTip = 'Specifies the Size 8.';
        }
        field(109; "Field 9"; Code[10])
        {
            Caption = 'Size 9';
            ToolTip = 'Specifies the Size 9.';
        }
        field(110; "Field 10"; Code[10])
        {
            Caption = 'Size 10';
            ToolTip = 'Specifies the Size 10.';
        }
        field(111; "Field 11"; Code[10])
        {
            Caption = 'Size 11';
            ToolTip = 'Specifies the Size 11.';
        }
        field(112; "Field 12"; Code[10])
        {
            Caption = 'Size 12';
            ToolTip = 'Specifies the Size 12.';
        }
        field(113; "Field 13"; Code[10])
        {
            Caption = 'Size 13';
            ToolTip = 'Specifies the Size 13.';
        }
        field(114; "Field 14"; Code[10])
        {
            Caption = 'Size 14';
            ToolTip = 'Specifies the Size 14.';
        }
        field(115; "Field 15"; Code[10])
        {
            Caption = 'Size 15';
            ToolTip = 'Specifies the Size 15.';
        }
        field(116; "Field 16"; Code[10])
        {
            Caption = 'Size 16';
            ToolTip = 'Specifies the Size 16.';
        }
        field(117; "Field 17"; Code[10])
        {
            Caption = 'Size 17';
            ToolTip = 'Specifies the Size 17.';
        }
        field(118; "Field 18"; Code[10])
        {
            Caption = 'Size 18';
            ToolTip = 'Specifies the Size 18.';
        }
        field(119; "Field 19"; Code[10])
        {
            Caption = 'Size 19';
            ToolTip = 'Specifies the Size 19.';
        }
        field(120; "Field 20"; Code[10])
        {
            Caption = 'Size 20';
            ToolTip = 'Specifies the Size 20.';
        }
        field(121; "Field 21"; Code[10])
        {
            Caption = 'Size 21';
            ToolTip = 'Specifies the Size 21.';
        }
        field(122; "Field 22"; Code[10])
        {
            Caption = 'Size 22';
            ToolTip = 'Specifies the Size 22.';
        }
        field(123; "Field 23"; Code[10])
        {
            Caption = 'Size 23';
            ToolTip = 'Specifies the Size 23.';
        }
        field(124; "Field 24"; Code[10])
        {
            Caption = 'Size 24';
            ToolTip = 'Specifies the Size 24.';
        }
        field(125; "Field 25"; Code[10])
        {
            Caption = 'Size 25';
            ToolTip = 'Specifies the Size 25.';
        }
        field(126; "Field 26"; Code[10])
        {
            Caption = 'Size 26';
            ToolTip = 'Specifies the Size 26.';
        }
        field(127; "Field 27"; Code[10])
        {
            Caption = 'Size 27';
            ToolTip = 'Specifies the Size 27.';
        }
        field(128; "Field 28"; Code[10])
        {
            Caption = 'Size 28';
            ToolTip = 'Specifies the Size 28.';
        }
        field(129; "Field 29"; Code[10])
        {
            Caption = 'Size 29';
            ToolTip = 'Specifies the Size 29.';
        }
        field(130; "Field 30"; Code[10])
        {
            Caption = 'Size 30';
            ToolTip = 'Specifies the Size 30.';
        }
        field(131; "Field 31"; Code[10])
        {
            Caption = 'Size 31';
            ToolTip = 'Specifies the Size 31.';
        }
        field(132; "Field 32"; Code[10])
        {
            Caption = 'Size 32';
            ToolTip = 'Specifies the Size 32.';
        }
        field(133; "Field 33"; Code[10])
        {
            Caption = 'Size 33';
            ToolTip = 'Specifies the Size 33.';
        }
        field(134; "Field 34"; Code[10])
        {
            Caption = 'Size 34';
            ToolTip = 'Specifies the Size 34.';
        }
        field(135; "Field 35"; Code[10])
        {
            Caption = 'Size 35';
            ToolTip = 'Specifies the Size 35.';
        }
        field(136; "Field 36"; Code[10])
        {
            Caption = 'Size 36';
            ToolTip = 'Specifies the Size 36.';
        }
        field(137; "Field 37"; Code[10])
        {
            Caption = 'Size 37';
            ToolTip = 'Specifies the Size 37.';
        }
        field(138; "Field 38"; Code[10])
        {
            Caption = 'Size 38';
            ToolTip = 'Specifies the Size 38.';
        }
        field(139; "Field 39"; Code[10])
        {
            Caption = 'Size 39';
            ToolTip = 'Specifies the Size 39.';
        }
        field(140; "Field 40"; Code[10])
        {
            Caption = 'Size 40';
            ToolTip = 'Specifies the Size 40.';
        }
        field(1000; "Lot Quantity"; Decimal)
        {
            Caption = 'Lot Quantity';
            ToolTip = 'Specifies the lot quantity.';
            FieldClass = FlowField;
            CalcFormula = sum("BET FN Lot Detail Line".Quantity where("Item No." = field("Item No."),
                                                                      "Lot Code" = field("Lot Code"),
                                                                      Colour = field(Colour),
                                                                      "Size Run" = field("Size Run")));
            Editable = false;
            DecimalPlaces = 0 : 5;
            BlankZero = true;
        }

    }

    keys
    {
        key(Key1; "Item No.", "Lot Code", "Line No.")
        {
            Clustered = true;
        }
        key(Key2; "Item No.", "Line Type", "Lot Code", Colour, "Size Run")
        {
            IncludedFields = "Packing Units", "Qty. per Lot Colour", "Amount per Lot Colour", "Total Quantity (Colour,Base)", "Sales Amount (Colour,Base)";
        }
    }

    fieldgroups
    {
    }
}

