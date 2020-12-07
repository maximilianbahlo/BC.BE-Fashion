/// <summary>
/// [redistribution]
/// Modules: 
/// </summary>
page 5079276 "BET FN Redistribution List"
{
    ApplicationArea = All;
    Caption = 'Redistribution List';
    CardPageID = "BET FN Redistribution Document";
    DataCaptionFields = "No.";
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Redistribution Document";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("No."; "No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No.';
                }
                field("Redistribution Date"; "Redistribution Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Redistribution Date.';
                }
                field(Status; Status)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Status.';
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

