/// <summary>
/// [be-commerce]
/// Modules: 
/// </summary>
page 5407602 "BET FN HTTP Request Entries"
{
    ApplicationArea = All;
    UsageCategory = History;
    PageType = List;
    SourceTable = "BET FN HTTP Request Entry";
    Caption = 'HTTP Request Entries';
    Editable = false;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Entry No."; "Entry No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Entry No.';
                }
                field("WS Change Queue Entry No."; "WS Change Queue Entry No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the webshop change queue entry no.';
                }
                field("URL"; "URL")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the requested URL.';
                }
                field("HTTP Status Code"; "HTTP Status Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the received HTTP status code.';
                }
                field("HTTP Status Successful"; "HTTP Status Successful")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the HTTP status code is succesfull.';
                }
                field("Response"; "Endpoint Response")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the received response.';
                }
                field(SystemCreatedAt; SystemCreatedAt)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the creation timestamp.';
                }
                field(SystemCreatedBy; SystemCreatedBy)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the creating user.';
                    Visible = false;
                }
            }
        }
        area(factboxes)
        {
            systempart(Control5079201; Notes)
            {
                ApplicationArea = All;
            }
            systempart(Control5079200; Links)
            {
                ApplicationArea = All;
            }
        }
    }

    actions
    {
    }
}

