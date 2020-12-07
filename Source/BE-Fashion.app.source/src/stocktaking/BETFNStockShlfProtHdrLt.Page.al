/// <summary>
/// [stocktaking]
/// Modules: 
/// </summary>
page 5079287 "BET FN Stock Shlf Prot Hdr Lt"
{
    ApplicationArea = All;
    Caption = 'Stockt. Shelf Pr. Header List';
    CardPageID = "BET FN Stocktaking Shelf Prot";
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Stock Shlf Prot Hdr";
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

