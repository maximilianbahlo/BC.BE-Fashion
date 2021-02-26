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

        addafter("Description 2")
        {
            field(Season; Rec."BET FN Season")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Season.';
            }
        }

        addfirst(factboxes)
        {
            part(Control5079202; "BET FN Item Picture Part")
            {
                ApplicationArea = All;
                SubPageLink = "No." = FIELD("BET FN Model No");
            }
            part(Control5079201; "BET FN Model Assgd Colrs FactB")
            {
                ApplicationArea = All;
                SubPageLink = "Item No." = FIELD("BET FN Model No");
                Visible = true;
            }
            part(Control5079204; "BET FN Model Variants FactB")
            {
                ApplicationArea = All;
                SubPageLink = "No." = FIELD("BET FN Model No");
                Visible = true;
            }
        }
    }
}
