/// <summary>
/// [sanction]
/// Modules: 
/// </summary>
page 5407670 "BET FN Sanction Task"
{
    ApplicationArea = All;
    Caption = 'Sanction Task';
    PageType = List;
    SourceTable = "BET FN Sanction Task";
    UsageCategory = Administration;

    layout
    {
        area(content)
        {
            repeater(Control5079208)
            {
                ShowCaption = false;
                field("Code"; Code)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Code.';
                }
                field(Description; Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field("Description 2"; "Description 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description 2.';
                }
                field("Base Quantity"; "Base Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Base Quantity.';
                }
                field("Price (LCY)"; "Price (LCY)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Price (LCY).';
                }
            }
        }
        area(factboxes)
        {
            systempart(Control5079201; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control5079200; Notes)
            {
                ApplicationArea = All;
                Visible = true;
            }
        }
    }

    actions
    {
    }
}

