page 5407566 "BET FN IN EDI Message Setup"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = None;
    SourceTable = "BET FN IN EDI Message Setup";

    layout
    {
        area(Content)
        {
            repeater(List)
            {
                field("IN EDI Message Name"; Rec."IN EDI Message Name")
                {
                    ToolTip = 'Specifies the value of the IN EDI Message Name field.';
                }
                field("IN EDI Message Implementation"; Rec."IN EDI Message Implementation")
                {
                    ToolTip = 'Specifies the value of the IN EDI Message Implementation field.';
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
                Caption = 'Initialize IN EDI Message Implentations';
                Image = Setup;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                PromotedOnly = true;
                ToolTip = 'Initialize IN EDI Message Implentations';
                trigger OnAction()
                var
                    ConfirmManagement: Codeunit "Confirm Management";
                    ReallyInitSetupQst: Label 'Really init the implementations of the IN EDI Message Interface? (existing setups are not overwritten)';
                begin
                    if not ConfirmManagement.GetResponse(ReallyInitSetupQst, false) then
                        exit;

                    Rec.InsertEDIINInterfaceImplementations();
                end;
            }
        }
    }
}