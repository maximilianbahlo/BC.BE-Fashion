/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407728 "BET FN Posted Assembly Ord Ext" extends "Posted Assembly Order"
{
    layout
    {
        addafter("Item No.")
        {
            field("Item No. 2"; Rec."BET FN Item No 2")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Item No. 2.';
            }
        }

        addafter("Variant Code")
        {
            field(Colour; Rec."BET FN Colour")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Colour.';
            }
            field("Colour Description"; Rec."BET FN Colour Description")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Colour Description.';
            }
            field("Size Run"; Rec."BET FN Size Run")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Size Run.';
            }
            field(Size; Rec."BET FN Size")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Size.';
            }
            field("EAN-Code"; Rec."BET FN EAN Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the EAN-Code.';
            }
        }
    }
}
