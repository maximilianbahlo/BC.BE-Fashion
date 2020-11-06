/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407748 "Pstd. Purch. Cr. Memo Sub. Ext" extends "Posted Purch. Cr. Memo Subform"
{
    layout
    {
        addafter("No.")
        {
            field("No. 2"; "No. 2")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the No. 2.';
                Visible = false;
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
                RunPageLink = Type = CONST(Purchase),
                                  "Posted Document No." = FIELD("Document No."),
                                  "Posted Document Line No." = FIELD("Line No.");
                RunPageMode = View;
            }
        }
    }
}
