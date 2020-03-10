pageextension 5407817 "Posted Sales Invoice Subf. Ext" extends "Posted Sales Invoice Subform"
{
    layout
    {
        addafter("No.")
        {
            field("No. 2"; "No. 2")
            {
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

        addafter("Shortcut Dimension 2 Code")
        {
            field("No. of Commission Lines"; "No. of Commission Lines")
            {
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
                Caption = 'Commission Lines';
                RunObject = Page "Posted Doc. Commission Lines";
                RunPageLink = Type = CONST(Sale),
                                  "Posted Document No." = FIELD("Document No."),
                                  "Posted Document Line No." = FIELD("Line No.");
                RunPageMode = View;
            }
        }
    }
}
