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
            field("Model No."; Rec."BET FN Model No")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Model No.';
            }
            field("Model No. 2"; Rec."BET FN Model No 2")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Model No. 2.';
            }
        }

        addafter("Unit of Measure Code")
        {
            field("Vendor No."; Rec."BET FN Vendor No")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Vendor No.';
            }
            field(Season; Rec."BET FN Season")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Season.';
            }
        }

        addfirst(factboxes)
        {
            part(Control5079205; "BET FN Item Picture Part")
            {
                ApplicationArea = All;
                SubPageLink = "No." = FIELD("BET FN Model No");
            }
            part(Control5079206; "BET FN Model Assgd Colrs FactB")
            {
                ApplicationArea = All;
                SubPageLink = "Item No." = FIELD("BET FN Model No");
                Visible = true;
            }
            part(Control5079207; "BET FN Model Variants FactB")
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
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                RunObject = Page "BET FN Prod BOM Variant";
                RunPageLink = "No." = FIELD("No.");
            }
            action("BET FN Colour Variants")
            {
                ApplicationArea = All;
                Caption = 'Colour Variants';
                Tooltip = 'Colour Variants';
                Image = CopyDimensions;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                RunObject = Page "BET FN Prod BOM Colour Vrnts";
                RunPageLink = "No." = FIELD("No.");
            }
        }
    }
}
