/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5407754 "BET FN EDI Error Codes"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'EDI Error Codes';
    PageType = List;
    SourceTable = "BET FN EDI Error Codes";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Error Code"; Rec."Error Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Error Code.';
                }
                field("Message Type"; Rec."Message Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Message Type.';
                }
                field("Error Description"; Rec."Error Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Error Description.';
                }
            }
        }
        area(factboxes)
        {
            systempart(Control71506; Notes)
            {
                ApplicationArea = All;
            }
            systempart(Control71507; Links)
            {
                ApplicationArea = All;
            }
        }
    }

    actions
    {
        area(navigation)
        {
            action("EDI Fehlercodes Einrichtung")
            {
                ApplicationArea = All;
                Image = Setup;
                RunObject = Page "BET FN EDI Error Codes Setup";
                ToolTip = 'EDI Fehlercodes Einrichtung';
            }
        }
        area(creation)
        {
            action("EDI Fehlercodes initialisieren")
            {
                ApplicationArea = All;
                Image = Default;
                ToolTip = 'EDI Fehlercodes initialisieren';

                trigger OnAction()
                begin
                    Rec.CreateEdiErrorCodes();
                end;
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref("EDI Fehlercodes initialisieren_Promoted"; "EDI Fehlercodes initialisieren")
                {
                }
                actionref("EDI Fehlercodes Einrichtung_Promoted"; "EDI Fehlercodes Einrichtung")
                {
                }
            }
        }
    }
}