/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407904 "Sales Order Archive Subf. Ext" extends "Sales Order Archive Subform"
{
    layout
    {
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
        addafter("Document &Line Tracking")
        {
            action(DocCommissionLines)
            {
                ApplicationArea = All;
                Caption = 'Commission Lines';
                Tooltip = 'Commission Lines';
                Image = LineDiscount;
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
