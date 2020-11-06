/// <summary>
/// [stocktaking]
/// Modules: 
/// </summary>
page 5079287 "Stockt. Shelf Pr. Header List"
{
    ApplicationArea = All;
    Caption = 'Stockt. Shelf Pr. Header List';
    CardPageID = "Stockt. Shelf Protocol";
    Editable = false;
    PageType = List;
    SourceTable = "Stockt. Shelf Protocol Header";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field("No."; "No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No.';
                }
                field(Description; Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field("Creation Date"; "Creation Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Creation Date.';
                }
            }
        }
        area(factboxes)
        {
            systempart(Control1900383207; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control1905767507; Notes)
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

