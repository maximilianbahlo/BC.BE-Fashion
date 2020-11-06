/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407817 "Posted Sales Invoice Subf. Ext" extends "Posted Sales Invoice Subform"
{
    layout
    {
        addafter("No.")
        {
            field("No. 2"; "No. 2")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the No. 2.';
            }
        }

        addafter("Return Reason Code")
        {
            field(Colour; Colour)
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Colour.';
            }
            field("Colour Description"; "Colour Description")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Colour Description.';
            }
            field("Size Run"; "Size Run")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Size Run.';
            }
            field(Size; Size)
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Size.';
            }
        }

        addafter("Shortcut Dimension 2 Code")
        {
            field("No. of Commission Lines"; "No. of Commission Lines")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the number of Commission Lines.';
                Visible = false;
            }
        }
    }

    actions
    {
        addafter(DocumentLineTracking)
        {
            action(DocCommissionLines)
            {
                ApplicationArea = All;
                Caption = 'Commission Lines';
                Tooltip = 'Commission Lines';
                Image = LineDiscount;
                RunObject = Page "Posted Doc. Commission Lines";
                RunPageLink = Type = CONST(Sale),
                                  "Posted Document No." = FIELD("Document No."),
                                  "Posted Document Line No." = FIELD("Line No.");
                RunPageMode = View;
            }
        }
    }
}
