/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407890 "BET FN Rlsd Prod Ord Lns Ext" extends "Released Prod. Order Lines"
{
    layout
    {
        addafter("Description 2")
        {
            field("BET FN Colour"; Rec."BET FN Colour")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Colour.';
                Visible = UseFNProductionHandling;
            }
            field("BET FN Size Run"; Rec."BET FN Size Run")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Size Run.';
                Visible = UseFNProductionHandling;
            }
            field("BET FN Size"; Rec."BET FN Size")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Size.';
                Visible = UseFNProductionHandling;
            }
        }
    }

    var
        UseFNProductionHandling: Boolean;

    trigger OnOpenPage()
    var
        BETFNProdHelpers: Codeunit "BET FN Prod Helpers";
    begin
        UseFNProductionHandling := BETFNProdHelpers.SetUseFNProductionHandling();
    end;
}
