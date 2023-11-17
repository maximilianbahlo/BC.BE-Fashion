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
        area(Content)
        {
            repeater(Group)
            {
                field("Error Code"; Rec."Error Code")
                {
                    ToolTip = 'Specifies the Error Code.';
                }
                field("Message Type"; Rec."Message Type")
                {
                    ToolTip = 'Specifies the Message Type.';
                }
                field("Error Description"; Rec."Error Description")
                {
                    ToolTip = 'Specifies the Error Description.';
                }
            }
        }
        area(FactBoxes)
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
        area(Navigation)
        {
            action("EDI Fehlercodes Einrichtung")
            {
                Image = Setup;
                RunObject = page "BET FN EDI Error Codes Setup";
                ToolTip = 'EDI Fehlercodes Einrichtung';
                Visible = false;
                Enabled = false;
                ObsoleteState = Pending;
                ObsoleteReason = '#22603 Pending removal - action will be replaced by new action EDI Error Codes Setup';
                ObsoleteTag = '21.3';
            }
            action("EDI Error Codes Setup")
            {
                Caption = 'EDI Error Codes Setup';
                ToolTip = 'EDI ErrorCodes Setup';
                Image = Setup;
                RunObject = page "BET FN EDI Error Codes Setup";
            }
        }
        area(Creation)
        {
            action("EDI Fehlercodes initialisieren")
            {
                Image = Default;
                ToolTip = 'EDI Fehlercodes initialisieren';
                Visible = false;
                Enabled = false;
                ObsoleteState = Pending;
                ObsoleteReason = '#22603 Pending removal - action will be replaced by new action Init EDI Error Codes';
                ObsoleteTag = '21.3';

                trigger OnAction()
                begin
                    Rec.CreateEdiErrorCodes();
                end;
            }
            action("Init EDI Error Codes")
            {
                Image = Default;
                Caption = 'Init EDI Error Codes';
                ToolTip = 'Init EDI Error Codes';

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

#pragma warning disable AL0432
                actionref("EDI Fehlercodes initialisieren_Promoted"; "EDI Fehlercodes initialisieren")
                {
                    ObsoleteState = Pending;
                    ObsoleteReason = '#22603 Pending removal - action will be replaced by new action Init EDI Error Codes';
                    ObsoleteTag = '21.3';
                }
#pragma warning restore AL0432
                actionref("Init EDI Error Codes_Promoted"; "Init EDI Error Codes")
                {
                }
#pragma warning disable AL0432
                actionref("EDI Fehlercodes Einrichtung_Promoted"; "EDI Fehlercodes Einrichtung")
                {
                    ObsoleteState = Pending;
                    ObsoleteReason = '#22603 Pending removal - action will be replaced by new action EDI Error Codes Setup';
                    ObsoleteTag = '21.3';
                }
#pragma warning restore AL0432
                actionref("EDI Error Codes Setup_Promoted"; "EDI Error Codes Setup")
                {
                }
            }
        }
    }
}