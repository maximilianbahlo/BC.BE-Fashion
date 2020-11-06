/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407869 "Production BOM List Ext" extends "Production BOM List"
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

        addafter("Description 2")
        {
            field(Season; Season)
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Season.';
            }
        }

        addfirst(factboxes)
        {
            part(Control5079202; "Item Picture Part")
            {
                ApplicationArea = All;
                SubPageLink = "No." = FIELD("Model No.");
            }
            part(Control5079201; "Model Assigned Colours FactBox")
            {
                ApplicationArea = All;
                SubPageLink = "Item No." = FIELD("Model No.");
                Visible = true;
            }
            part(Control5079204; "Model Variants FactBox")
            {
                ApplicationArea = All;
                SubPageLink = "No." = FIELD("Model No.");
                Visible = true;
            }
        }
    }
}
