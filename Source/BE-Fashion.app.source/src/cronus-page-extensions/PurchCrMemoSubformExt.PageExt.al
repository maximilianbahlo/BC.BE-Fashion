/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407884 "Purch. Cr. Memo Subform Ext" extends "Purch. Cr. Memo Subform"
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
            field("EAN-Code"; "EAN-Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the EAN-Code.';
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
                ApplicationArea = All;
                Caption = 'Matri&x Input';
                Tooltip = 'Matri&x Input';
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
                ApplicationArea = All;
                Caption = 'Commission Lines';
                Tooltip = 'Commission Lines';
                Image = LineDiscount;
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
