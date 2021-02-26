/// <summary>
/// [notification]
/// Modules: 
/// </summary>
page 5407544 "BET FN Notification Tmplt View"
{
    ApplicationArea = All;
    Caption = 'Notification Template View';
    CardPageID = "BET FN Notification Tmplt Crd";
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "BET FN Notification Tmplt Hdr";
    UsageCategory = Tasks;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Code"; Rec.Code)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Code.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field("No. of Receipents"; Rec."No. of Receipents")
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

