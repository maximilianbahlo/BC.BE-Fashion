/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407869 "BET FN Production BOM List Ext" extends "Production BOM List"
{
    layout
    {
        addafter("No.")
        {
            field("BET FN Model No"; Rec."BET FN Model No")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Model No.';
                Visible = UseFNProductionHandling;
            }
            field("BET FN Model No 2"; Rec."BET FN Model No 2")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Model No. 2.';
                Visible = UseFNProductionHandling;
            }
        }

        addafter("Description 2")
        {
            field("BET FN Season"; Rec."BET FN Season")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Season.';
                Visible = UseFNProductionHandling;
            }
        }

        addfirst(factboxes)
        {
            part("BET FN Item Picture Part"; "BET FN Item Picture Part")
            {
                ApplicationArea = All;
                SubPageLink = "No." = field("BET FN Model No");
            }
            part("BET FN Model Assgd Colrs FactB"; "BET FN Model Assgd Colrs FactB")
            {
                ApplicationArea = All;
                SubPageLink = "Item No." = field("BET FN Model No");
                Visible = UseFNProductionHandling;
            }
            part("BET FN Model Variants FactB"; "BET FN Model Variants FactB")
            {
                ApplicationArea = All;
                SubPageLink = "No." = field("BET FN Model No");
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
