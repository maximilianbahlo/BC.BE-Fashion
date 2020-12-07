/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407881 "BET FN Purchase Quote Subp Ext" extends "Purchase Quote Subform"
{
    layout
    {
        addafter(Description)
        {
            field(Colour; "BET FN Colour")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Colour.';
            }
            field("Size Run"; "BET FN Size Run")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Size Run.';
            }
            field(Size; "BET FN Size")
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
            action("BET FN Matrix Input")
            {
                ApplicationArea = All;
                Caption = 'Matrix Input';
                Tooltip = 'Matrix Input';
                Image = CalculateLines;
                ShortCutKey = 'Alt+F7';

                trigger OnAction()
                var
                    PurchaseLineFunctions_LC: Codeunit "BET FN Purchase Line Functions";
                begin
                    PurchaseLineFunctions_LC.MatrixOpenPrefacing_FN(Rec);
                end;
            }
        }
    }
}
