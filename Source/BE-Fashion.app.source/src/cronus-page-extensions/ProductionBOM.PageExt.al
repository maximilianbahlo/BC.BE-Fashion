pageextension 5407867 "Production BOM Ext" extends "Production BOM"
{
    layout
    {
        addafter("No.")
        {
            field("Model No."; "Model No.")
            {
            }
            field("Model No. 2"; "Model No. 2")
            {
            }
        }

        addafter("Unit of Measure Code")
        {
            field("Vendor No."; "Vendor No.")
            {
            }
            field(Season; Season)
            {
            }
        }

        addfirst(factboxes)
        {
            part(Control5079205; "Item Picture Part")
            {
                SubPageLink = "No." = FIELD("Model No.");
            }
            part(Control5079206; "Model Assigned Colours FactBox")
            {
                SubPageLink = "Item No." = FIELD("Model No.");
                Visible = true;
            }
            part(Control5079207; "Model Variants FactBox")
            {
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
                Caption = 'Detail BOM';
                Image = BOM;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                RunObject = Page "Prod. BOM Variant";
                RunPageLink = "No." = FIELD("No.");
            }
            action("Colour Variants")
            {
                Caption = 'Colour Variants';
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
