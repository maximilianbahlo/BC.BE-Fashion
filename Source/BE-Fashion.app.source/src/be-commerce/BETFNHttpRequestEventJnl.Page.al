/// <summary>
/// [be-commerce]
/// Modules: 
/// </summary>
page 5407602 "BET FN Http Request Event Jnl"
{
    // [be-commerce]

    ApplicationArea = All;
    UsageCategory = Administration;
    PageType = List;
    SourceTable = "BET FN Http Request Event Jnl";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Event No."; "Event No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Event No.';
                }
                field("Event Date"; "Event Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Event Date.';
                }
                field("Event Time"; "Event Time")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Event Time.';
                }
                field("HTTP-Request Command"; "HTTP-Request Command")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the HTTP-Request Command.';
                }
                field(Parameter; Parameter)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Parameter.';
                }
                field("Nos. Sent"; "Nos. Sent")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Nos. Sent.';
                }
                field(Request; Request)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Request.';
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

