namespace BeTerna.Fashion.Foundation;

using Microsoft.Inventory.Transfer;

/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5079260 "Direct Trans. Header" extends "Direct Trans. Header"
{
    fields
    {
        field(5407541; "BET FN Source Type"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Type';
            Editable = false;
            ToolTip = 'Specifies the Source Type.';
        }
        field(5079200; "BET FN Source Type2"; Enum "BET FN Trans Order Source Type")
        {
            DataClassification = CustomerContent;
            Caption = 'Source Type';
            Editable = false;
            ToolTip = 'Specifies the Source Type.';
        }
        field(5407542; "BET FN Source Subtype"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Subtype';
            Editable = false;
            ToolTip = 'Specifies the Source Subtype.';
        }
        field(5407543; "BET FN Source No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Source No.';
            Editable = false;
            ToolTip = 'Specifies the Source No.';
        }
    }
}
