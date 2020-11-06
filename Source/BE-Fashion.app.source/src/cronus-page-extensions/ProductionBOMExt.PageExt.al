/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407867 "Production BOM Ext" extends "Production BOM"
{
    layout
    {
        addafter("No.")
        {
            field("Model No."; "Model No.")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Model No.';
            }
            field("Model No. 2"; "Model No. 2")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Model No. 2.';
            }
        }

        addafter("Unit of Measure Code")
        {
            field("Vendor No."; "Vendor No.")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Vendor No.';
            }
            field(Season; Season)
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Season.';
            }
        }

        addfirst(factboxes)
        {
            part(Control5079205; "Item Picture Part")
            {
                ApplicationArea = All;
                SubPageLink = "No." = FIELD("Model No.");
            }
            part(Control5079206; "Model Assigned Colours FactBox")
            {
                ApplicationArea = All;
                SubPageLink = "Item No." = FIELD("Model No.");
                Visible = true;
            }
            part(Control5079207; "Model Variants FactBox")
            {
                ApplicationArea = All;
                SubPageLink = "No." = FIELD("Model No.");
                Visible = true;
            }
        }
    }

    actions
    {
        addafter("Where-used")
        {
            action("Detail BOM")
            {
                ApplicationArea = All;
                Caption = 'Detail BOM';
                Tooltip = 'Detail BOM';
                Image = BOM;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                RunObject = Page "Prod. BOM Variant";
                RunPageLink = "No." = FIELD("No.");
            }
            action("Colour Variants")
            {
                ApplicationArea = All;
                Caption = 'Colour Variants';
                Tooltip = 'Colour Variants';
                Image = CopyDimensions;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                RunObject = Page "Prod. BOM Colour Variants";
                RunPageLink = "No." = FIELD("No.");
            }
        }
    }
}
