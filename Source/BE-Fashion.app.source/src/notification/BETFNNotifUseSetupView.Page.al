/// <summary>
/// [notification]
/// Modules: 
/// </summary>
page 5407547 "BET FN Notif Use Setup View"
{
    ApplicationArea = All;
    Caption = 'Notification Use Setup';
    PageType = List;
    SourceTable = "BET FN Notification Use Setup";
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
                field("Type of Use"; Rec."Type of Use")
                {
                    ToolTip = 'Specifies the Type of Use.';
                }
                field("Notification Template Code"; Rec."Notification Template Code")
                {
                    ToolTip = 'Specifies the Notification Template Code.';
                }
                field("Notification Template Desc."; Rec."Notification Template Desc.")
                {
                    ToolTip = 'Specifies the Notification Template Description.';
                }
                field(Active; Rec.Active)
                {
                    ToolTip = 'Specifies if the notification is active.';
                }
                field("Typ of Sending"; Rec."Typ of Sending")
                {
                    ToolTip = 'Specifies the Typ of Sending.';
                }
                field("No. of Receipents"; Rec."No. of Receipents")
                {
                    ToolTip = 'Specifies the number of Receipents.';
                }
                field("Page No. to Show Rec in NAV"; Rec."Page No. to Show Rec in NAV")
                {
                    ToolTip = 'Specifies the Page No. to Show Rec in NAV.';
                }
                field("Sender User ID"; Rec."Sender User ID")
                {
                    ToolTip = 'Specifies the Sender User ID.';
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
        area(Navigation)
        {
            group(Documents)
            {
                Caption = 'Documents';
                Image = Documents;
                action("NOT Template Document")
                {
                    Caption = 'NOT Template Document';
                    ToolTip = 'NOT Template Document';
                    Image = Shipment;
                    RunObject = page "BET FN Notification Tmplt Crd";
                    RunPageLink = Code = field("Notification Template Code");
                    RunPageView = sorting(Code);
                }
            }
        }
    }
}

