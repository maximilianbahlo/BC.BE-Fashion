page 5079437 "Control Lines FICO"
{
    // #807 BE.Terna FL 20.03.17 - Objekt NEU

    Caption = 'Control Lines FICO';
    Editable = false;
    PageType = List;
    SourceTable = "Control Line";
    UsageCategory = Tasks;
    SourceTableTemporary = true;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Company; Company)
                {
                }
                field("Allow Posting From"; "Allow Posting From")
                {
                }
                field("Allow Posting To"; "Allow Posting To")
                {
                }
                field("Last Open Inv. Period Name"; "Last Open Inv. Period Name")
                {
                }
                field("Last Open Inv. Period End Date"; "Last Open Inv. Period End Date")
                {
                }
            }
        }
        area(factboxes)
        {
            systempart(Control5079206; Links)
            {
                Visible = false;
            }
            systempart(Control5079207; Notes)
            {
                Visible = false;
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("Update View")
            {
                Caption = 'Update View';
                Image = Recalculate;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    CreateFICOControlLines(Rec, true);
                end;
            }
        }
        area(navigation)
        {
            action("Controll Line Company Setup")
            {
                Caption = 'Controll Line Company Setup';
                Image = SetupLines;
                //The property 'PromotedIsBig' can only be set if the property 'Promoted' is set to 'true'
                //PromotedIsBig = true;
                RunObject = Page "Control Line Company Setup";
            }
        }
    }

    trigger OnOpenPage()
    begin
        CreateFICOControlLines(Rec, true);
    end;
}

