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
                Visible = false;
                Enabled = false;
                ObsoleteState = Pending;
                ObsoleteReason = '#22603 Pending removal - action will be replaced by new action EDI Error Codes Setup';
                ObsoleteTag = '21.3';
            }
            action("EDI Error Codes Setup")
            {
                ApplicationArea = All;
                Caption = 'EDI Error Codes Setup';
                ToolTip = 'EDI ErrorCodes Setup';
                Image = Setup;
                RunObject = Page "BET FN EDI Error Codes Setup";
            }
        }
        area(creation)
        {
            action("EDI Fehlercodes initialisieren")
            {
                ApplicationArea = All;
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
                ApplicationArea = All;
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