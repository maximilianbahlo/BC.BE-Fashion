/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407867 "BET FN Production BOM Ext" extends "Production BOM"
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

        addafter("Unit of Measure Code")
        {
            field("BET FN Vendor No"; Rec."BET FN Vendor No")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Vendor No.';
                Visible = UseFNProductionHandling;
            }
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

    actions
    {
        addafter("Where-used")
        {
            action("BET FN Detail BOM")
            {
                ApplicationArea = All;
                Caption = 'Detail BOM';
                ToolTip = 'Detail BOM';
                Image = BOM;
                RunObject = page "BET FN Prod BOM Variant";
                RunPageLink = "No." = field("No.");
                Visible = UseFNProductionHandling;
            }
            action("BET FN Colour Variants")
            {
                ApplicationArea = All;
                Caption = 'Colour Variants';
                ToolTip = 'Colour Variants';
                Image = CopyDimensions;
                RunObject = page "BET FN Prod BOM Colour Vrnts";
                RunPageLink = "No." = field("No.");
                Visible = UseFNProductionHandling;
            }
        }
        addfirst(Category_Process)
        {
            actionref("BET FN Detail BOM_Promoted"; "BET FN Detail BOM")
            {
            }
            actionref("BET FN Colour Variants_Promoted"; "BET FN Colour Variants")
            {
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
