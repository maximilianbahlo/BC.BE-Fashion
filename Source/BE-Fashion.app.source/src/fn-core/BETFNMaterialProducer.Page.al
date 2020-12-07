/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
page 5138718 "BET FN Material Producer"
{
    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Material Producer';
    PageType = List;
    SourceTable = "BET FN Material Producer";

    layout
    {
        area(content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field("Start Date"; "Start Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Start Date.';
                }
                field("Search Name"; "Search Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Search Name.';
                }
                field("Buy-From Vendor No."; "Buy-From Vendor No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Buy-From Vendor No.';
                }
                field("Buy-From Vendor Name"; "Buy-From Vendor Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Buy-From Vendor Name.';
                }
                field("Vendor Item No."; "Vendor Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor Item No.';
                }
                field("Item No."; "Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';
                }
                field(Comment; Comment)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Comment.';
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

