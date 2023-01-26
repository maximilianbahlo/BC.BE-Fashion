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
                Tooltip = 'Specifies the Model No.';
            }
            field("BET FN Model No 2"; Rec."BET FN Model No 2")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Model No. 2.';
            }
        }

        addafter("Unit of Measure Code")
        {
            field("BET FN Vendor No"; Rec."BET FN Vendor No")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Vendor No.';
            }
            field("BET FN Season"; Rec."BET FN Season")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Season.';
            }
        }

        addfirst(factboxes)
        {
            part("BET FN Item Picture Part"; "BET FN Item Picture Part")
            {
                ApplicationArea = All;
                SubPageLink = "No." = FIELD("BET FN Model No");
            }
            part("BET FN Model Assgd Colrs FactB"; "BET FN Model Assgd Colrs FactB")
            {
                ApplicationArea = All;
                SubPageLink = "Item No." = FIELD("BET FN Model No");
                Visible = true;
            }
            part("BET FN Model Variants FactB"; "BET FN Model Variants FactB")
            {
                ApplicationArea = All;
                SubPageLink = "No." = FIELD("BET FN Model No");
                Visible = true;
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
                Tooltip = 'Detail BOM';
                Image = BOM;
                RunObject = Page "BET FN Prod BOM Variant";
                RunPageLink = "No." = FIELD("No.");
            }
            action("BET FN Colour Variants")
            {
                ApplicationArea = All;
                Caption = 'Colour Variants';
                Tooltip = 'Colour Variants';
                Image = CopyDimensions;
                RunObject = Page "BET FN Prod BOM Colour Vrnts";
                RunPageLink = "No." = FIELD("No.");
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
}
