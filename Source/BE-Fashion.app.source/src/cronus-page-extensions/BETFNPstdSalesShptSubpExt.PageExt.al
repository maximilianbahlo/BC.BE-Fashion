/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407820 "BET FN Pstd SalesShpt Subp Ext" extends "Posted Sales Shpt. Subform"
{
    layout
    {
        addafter("No.")
        {
            field("No. 2"; "BET FN No 2")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the No. 2.';
                Visible = false;
            }
        }

        addafter(Description)
        {
            field(Colour; "BET FN Colour")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Colour.';
            }
            field("Colour Description"; "BET FN Colour Description")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Colour Description.';
            }
            field("Size Run"; "BET FN Size Run")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Size Run.';
            }
            field(Size; "BET FN Size")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Size.';
            }
        }

        addafter(Correction)
        {
            field("Amount (LCY)"; "BET FN Amount LCY")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Amount (LCY).';
                Editable = false;
            }
            field(Amount; "BET FN Amount")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Amount.';
            }
        }
    }
}
