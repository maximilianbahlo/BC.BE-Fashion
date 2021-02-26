/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407865 "BET FN Pstd Whse Shpt Subp Ext" extends "Posted Whse. Shipment Subform"
{
    layout
    {
        addafter("Shelf No.")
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
        }

        addafter("Unit of Measure Code")
        {
            field("Unit Price"; Rec."BET FN Unit Price")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Unit Price.';
            }
            field("Line Discount %"; Rec."BET FN Line Discount Pctg")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Line Discount %.';
            }
            field(Amount; Rec."BET FN Amount")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Amount.';
            }
            field("Amount (LCY)"; Rec."BET FN Amount LCY")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Amount (LCY).';
            }
        }
    }
}
