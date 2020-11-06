/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407881 "Purchase Quote Subform Ext" extends "Purchase Quote Subform"
{
    layout
    {
        addafter(Description)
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
        addafter("Insert &Ext. Texts")
        {
            action("Matrix Input")
            {
                ApplicationArea = All;
                Caption = 'Matrix Input';
                Tooltip = 'Matrix Input';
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
    }
}
