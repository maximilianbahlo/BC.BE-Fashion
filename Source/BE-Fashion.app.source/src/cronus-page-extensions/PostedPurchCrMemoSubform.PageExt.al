pageextension 5407748 "Pstd. Purch. Cr. Memo Sub. Ext" extends "Posted Purch. Cr. Memo Subform"
{
    layout
    {
        addafter("No.")
        {
            field("No. 2"; "No. 2")
            {
                Visible = false;
            }
        }

        addafter("Return Reason Code")
        {
            field(Colour; Colour)
            {
            }
            field("Colour Description"; "Colour Description")
            {
            }
            field("Size Run"; "Size Run")
            {
            }
            field(Size; Size)
            {
            }
        }
    }

    actions
    {
        addafter(DocumentLineTracking)
        {
            action(DocCommissionLines)
            {
                Caption = 'Commission Lines';
                RunObject = Page "Posted Doc. Commission Lines";
                RunPageLink = Type = CONST(Purchase),
                                  "Posted Document No." = FIELD("Document No."),
                                  "Posted Document Line No." = FIELD("Line No.");
                RunPageMode = View;
            }
        }
    }
}
