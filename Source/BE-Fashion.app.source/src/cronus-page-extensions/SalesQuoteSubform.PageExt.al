pageextension 5079206 "Sales Quote Subform Ext" extends "Sales Quote Subform"
{
    layout
    {
        addafter(Description)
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
            }
        }

        addafter("Line Discount %")
        {
            field("Suggested Retail Price"; "Suggested Retail Price")
            {
            }
        }

        addafter("Allow Item Charge Assignment")
        {
            field("Shipment Date"; "Shipment Date")
            {
            }
        }
    }

    actions
    {
        addafter("Select Nonstoc&k Items")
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
    }
}
