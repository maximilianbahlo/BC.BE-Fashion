/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407877 "Purchase Order Arch. Subf. Ext" extends "Purchase Order Archive Subform"
{
    layout
    {
        addafter("Variant Code")
        {
            field(Colour; Colour)
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Colour.';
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
        addafter("Document &LineTracking")
        {
            action(DocCommissionLines)
            {
                ApplicationArea = All;
                Caption = 'Commission Lines';
                Tooltip = 'Commission Lines';
                Image = LineDiscount;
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
