pageextension 5407877 "Purchase Order Arch. Subf. Ext" extends "Purchase Order Archive Subform"
{
    layout
    {
        addafter("Variant Code")
        {
            field(Colour; Colour)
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
        addafter("Document &LineTracking")
        {
            action(DocCommissionLines)
            {
                Caption = 'Commission Lines';
                RunObject = Page "Doc. Commission Lines Archive";
                RunPageLink = Type = CONST(Purchase),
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
