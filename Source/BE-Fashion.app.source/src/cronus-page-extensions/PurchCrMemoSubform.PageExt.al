pageextension 5407884 "Purch. Cr. Memo Subform Ext" extends "Purch. Cr. Memo Subform"
{
    layout
    {
        addafter("No.")
        {
            field("No. 2"; "No. 2")
            {
            }
        }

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
            field("EAN-Code"; "EAN-Code")
            {
                Visible = false;
            }
        }
    }

    actions
    {
        addafter(GetReturnShipmentLines)
        {
            action("Matri&x Input")
            {
                Caption = 'Matri&x Input';
                Image = CalculateLines;
                ShortCutKey = 'Alt+F7';

                trigger OnAction()
                var
                    PurchaseLineFunctions_LC: Codeunit "Purchase Line Functions";
                begin
                    PurchaseLineFunctions_LC.MatrixOpenPrefacing_FN(Rec);
                end;
            }
        }

        addafter("Item &Tracking Lines")
        {
            action(DocCommissionLines)
            {
                Caption = 'Commission Lines';
                RunObject = Page "Document Commission Lines";
                RunPageLink = Type = CONST(Purchase),
                                  "Document Type" = FIELD("Document Type"),
                                  "Document No." = FIELD("Document No."),
                                  "Document Line No." = FIELD("Line No.");
                RunPageMode = View;
            }
        }
    }
}
