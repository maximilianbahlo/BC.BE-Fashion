/// <summary>
/// [be-commerce]
/// Modules: 
/// </summary>
page 5407601 "BET FN Http Request Commands"
{
    // [be-commerce]

    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'HTTP Request Commands';
    PageType = List;
    SourceTable = "BET FN Http Request Command";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Request; Request)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Request.';
                }
                field("Request Command"; "Request Command")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Request Command.';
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

