page 5407754 "EDI Error Codes"
{
    Caption = 'EDI Error Codes';
    PageType = List;
    SourceTable = "EDI Error Codes";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Error Code"; "Error Code")
                {
                }
                field("Message Type"; "Message Type")
                {
                }
                field("Error Description"; "Error Description")
                {
                }
            }
        }
        area(factboxes)
        {
            systempart(Control71506; Notes)
            {
            }
            systempart(Control71507; Links)
            {
            }
        }
    }

    actions
    {
        area(navigation)
        {
            action("EDI Fehlercodes Einrichtung")
            {
                Image = Setup;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                RunObject = Page "EDI Error Codes Setup";
            }
        }
        area(creation)
        {
            action("EDI Fehlercodes initialisieren")
            {
                Image = Default;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    CreateEdiErrorCodes();
                end;
            }
        }
    }
}

