/// <summary>
/// [redistribution]
/// Modules: 
/// </summary>
page 5079271 "BET FN Redistribution Rank"
{
    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Redistribution Rank';
    DataCaptionFields = "Document No.", "Item No.";
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Redistribution Ranking";

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Item No."; "Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';
                }
                field("Location Code"; "Location Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Code.';
                }
                field("Sales Total"; "Sales Total")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sales Total.';
                }
                field("Inventory Total"; "Inventory Total")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Inventory Total.';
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

