/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407887 "BET FN Regd Mvmt Subp Ext" extends "Registered Movement Subform"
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

        addafter("Description 2")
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

        addafter(Quantity)
        {
            field("Qty. (Base)"; Rec."Qty. (Base)")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Qty. (Base).';
                Visible = false;
            }
            field("Due Date"; Rec."Due Date")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Due Date.';
            }
        }

        addafter(Cubage)
        {
            field("Qty. per Unit of Measure"; Rec."Qty. per Unit of Measure")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Qty. per Unit of Measure.';
            }
        }
    }
}
