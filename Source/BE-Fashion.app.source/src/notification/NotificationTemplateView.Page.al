/// <summary>
/// [notification]
/// Modules: 
/// </summary>
page 5407544 "Notification Template View"
{
    ApplicationArea = All;
    Caption = 'Notification Template View';
    CardPageID = "Notification Template Card";
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "Notification Template Header";
    UsageCategory = Tasks;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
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
                field("No. of Receipents"; "No. of Receipents")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of Receipents.';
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
            }
        }
    }

    actions
    {
    }
}

