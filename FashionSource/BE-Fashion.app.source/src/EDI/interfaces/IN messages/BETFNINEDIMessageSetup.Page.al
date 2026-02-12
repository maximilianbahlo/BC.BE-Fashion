page 5407566 "BET FN IN EDI Message Setup"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = None;
    SourceTable = "BET FN IN EDI Message Setup";
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(List)
            {
                field("IN EDI Message Name"; Rec."IN EDI Message Name")
                {
                }
                field("IN EDI Message Implementation"; Rec."IN EDI Message Implementation")
                {
                }
                field("OUT EDI Message Implementation"; Rec."OUT EDI Message Implementation")
                {
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(InitSetup)
            {
                Caption = 'Initialize EDI Message Implementations';
                Image = Setup;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                PromotedOnly = true;
                ToolTip = 'Initialize EDI Message Implementations';
                trigger OnAction()
                var
                    ConfirmManagement: Codeunit "Confirm Management";
                    ReallyInitSetupQst: Label 'Really init the implementations of the EDI Message Interfaces? (existing setups are not overwritten)';
                begin
                    if not ConfirmManagement.GetResponse(ReallyInitSetupQst, false) then
                        exit;

                    Rec.InsertEDIINInterfaceImplementations();
                end;
            }
        }
    }
}