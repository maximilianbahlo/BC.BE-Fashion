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
        area(content)
        {
            repeater(Group)
            {
                field("Code"; Code)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Code.';
                }
                field("Type of Use"; "Type of Use")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Type of Use.';
                }
                field("Notification Template Code"; "Notification Template Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Notification Template Code.';
                }
                field("Notification Template Desc."; "Notification Template Desc.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Notification Template Description.';
                }
                field(Active; Active)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the notification is active.';
                }
                field("Typ of Sending"; "Typ of Sending")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Typ of Sending.';
                }
                field("No. of Receipents"; "No. of Receipents")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of Receipents.';
                }
                field("Page No. to Show Rec in NAV"; "Page No. to Show Rec in NAV")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Page No. to Show Rec in NAV.';
                }
                field("Sender User ID"; "Sender User ID")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sender User ID.';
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
        area(navigation)
        {
            group(Documents)
            {
                Caption = 'Documents';
                Image = Documents;
                action("NOT Template Document")
                {
                    ApplicationArea = All;
                    Caption = 'NOT Template Document';
                    Tooltip = 'NOT Template Document';
                    Image = Shipment;
                    RunObject = Page "BET FN Notification Tmplt Crd";
                    RunPageLink = Code = FIELD("Notification Template Code");
                    RunPageView = SORTING(Code);
                }
            }
        }
    }
}

