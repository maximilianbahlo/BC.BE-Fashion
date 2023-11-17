/// <summary>
/// [notification]
/// Modules: 
/// </summary>
page 5407544 "BET FN Notification Tmplt View"
{
    ApplicationArea = All;
    Caption = 'Notification Template View';
    CardPageId = "BET FN Notification Tmplt Crd";
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "BET FN Notification Tmplt Hdr";
    UsageCategory = Tasks;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Code"; Rec.Code)
                {
                    ToolTip = 'Specifies the Code.';
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the Description.';
                }
                field("No. of Receipents"; Rec."No. of Receipents")
                {
                    ToolTip = 'Specifies the number of Receipents.';
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control5079201; Links)
            {
                Visible = false;
            }
            systempart(Control5079200; Notes)
            {
            }
        }
    }

    actions
    {
    }
}

