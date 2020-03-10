pageextension 5407896 "Sales Cr. Memo Subform Ext" extends "Sales Cr. Memo Subform"
{
    layout
    {
        addafter("Variant Code")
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
            field("EAN-Code"; "EAN-Code")
            {
            }
        }

        addafter("Return Reason Code")
        {
            field("Return Reason Description"; "Return Reason Description")
            {
            }
        }
    }

    actions
    {
        addlast("F&unctions")
        {
            action("Matrix Input")
            {
                Caption = 'Matrix Input';
                Image = CalculateLines;
                ShortCutKey = 'Alt+F7';

                trigger OnAction()
                var
                    SalesLineFunctions_LC: Codeunit "Sales Line Functions";
                begin
                    SalesLineFunctions_LC.MatrixOpenPrefacing_FN(Rec);
                end;
            }
        }

        addafter(ItemTrackingLines)
        {
            action(DocCommissionLines)
            {
                Caption = 'Commission Lines';
                RunObject = Page "Document Commission Lines";
                RunPageLink = Type = CONST(Sale),
                                  "Document Type" = FIELD("Document Type"),
                                  "Document No." = FIELD("Document No."),
                                  "Document Line No." = FIELD("Line No.");
                RunPageMode = View;
            }
        }
    }
}
