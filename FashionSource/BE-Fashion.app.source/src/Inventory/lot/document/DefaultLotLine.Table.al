namespace BeTerna.Fashion.Inventory.Lot.Document;

using BeTerna.Fashion.Inventory.Lot;

table 5138726 "Default Lot Line"
{
    Caption = 'Lines';
    DataClassification = CustomerContent;
    TableType = Temporary;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;

    fields
    {
        field(1; "Default Lot No."; Code[20])
        {
            Caption = 'Default Lot Code';
            ToolTip = 'Specifies the default lot code.';
            TableRelation = "Default Lot Header";
        }
        field(2; "Line No."; Integer)
        {
            Caption = 'Line No.';
            ToolTip = 'Specifies the line number.';
        }
        field(3; "Default Lot Line Type"; Enum "Default Lot Line Type")
        {
            Caption = 'Default Lot Line Type';
            ToolTip = 'Specifies the type of the default lot line.';
        }
        field(4; "Size Run"; Code[10])
        {
            Caption = 'Size Run';
            ToolTip = 'Specifies the size run.';
            TableRelation = "BET FN Size Runs Total";
        }
        field(5; "Default Lot Source Code"; Code[10])
        {
            Caption = 'Source Code';
            ToolTip = 'Specifies the source code.';
            TableRelation = "Default Lot Header"."Source Code";
        }
        field(1000; "Default Lot Quantity"; Decimal)
        {
            Caption = 'Default Lot Quantity';
            ToolTip = 'Specifies the default lot quantity.';
            FieldClass = FlowField;
            CalcFormula = sum("Default Lot Detail Line".Quantity where("Default Lot No." = field("Default Lot No."),
                                                                      "Size Run" = field("Size Run")));
            Editable = false;
            DecimalPlaces = 0 : 5;
            BlankZero = true;
        }
    }
    keys
    {
        key(Key1; "Default Lot No.", "Line No.")
        {
            Clustered = true;
        }
    }
}
