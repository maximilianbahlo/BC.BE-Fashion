pageextension 5407904 "Sales Order Archive Subf. Ext" extends "Sales Order Archive Subform"
{
    layout
    {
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
        addafter("Document &Line Tracking")
        {
            action(DocCommissionLines)
            {
                Caption = 'Commission Lines';
                RunObject = Page "Doc. Commission Lines Archive";
                RunPageLink = Type = CONST(Sale),
                                  "Document Type" = FIELD("Document Type"),
                                  "Document No." = FIELD("Document No."),
                                  "Document Line No." = FIELD("Line No."),
                                  "Doc. No. Occurrence" = FIELD("Doc. No. Occurrence"),
                                  "Version No." = FIELD("Version No.");
                RunPageMode = View;
            }
        }
    }
}
