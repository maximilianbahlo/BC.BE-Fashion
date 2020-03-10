page 5407547 "Notification Use Setup View"
{
    Caption = 'Notification Use Setup';
    PageType = List;
    SourceTable = "Notification Use Setup";
    UsageCategory = Tasks;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Code"; Code)
                {
                }
                field("Type of Use"; "Type of Use")
                {
                }
                field("Notification Template Code"; "Notification Template Code")
                {
                }
                field("Notification Template Desc."; "Notification Template Desc.")
                {
                }
                field(Active; Active)
                {
                }
                field("Typ of Sending"; "Typ of Sending")
                {
                }
                field("No. of Receipents"; "No. of Receipents")
                {
                }
                field("Page No. to Show Rec in NAV"; "Page No. to Show Rec in NAV")
                {
                }
                field("Sender User ID"; "Sender User ID")
                {
                }
            }
        }
        area(factboxes)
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
        area(navigation)
        {
            group(Documents)
            {
                Caption = 'Documents';
                Image = Documents;
                action("NOT Template Document")
                {
                    Caption = 'NOT Template Document';
                    Image = Shipment;
                    RunObject = Page "Notification Template Card";
                    RunPageLink = Code = FIELD("Notification Template Code");
                    RunPageView = SORTING(Code);
                }
            }
        }
    }
}

