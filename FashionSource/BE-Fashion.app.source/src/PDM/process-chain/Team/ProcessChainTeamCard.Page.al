namespace BeTerna.PDM.ProcessChain.Team;
using Microsoft.CRM.Team;
/// <summary>
/// [PDM]
/// Modules: [ProcessChain] 
/// </summary>
page 5407746 "Process Chain Team Card"
{
    ApplicationArea = All;
    Caption = 'Process Chain Team';
    PageType = Card;
    SourceTable = Team;
    SourceTableView = where("BET FN Process Chain Team" = const(true));
    UsageCategory = None;
    Extensible = true;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

                field("Code"; Rec."Code")
                {
                    ToolTip = 'Code';
                }
                field(Name; Rec.Name)
                {
                    ToolTip = 'Name';
                }
                field("BET FN Process Chain Main Team"; Rec."BET FN Process Chain Team")
                {
                    Editable = false;
                }
            }
            part(Lines; "Process Team Member Sub")
            {
                Caption = 'Lines';
                SubPageLink = "Team Code" = field(Code);
            }
        }
    }
    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        Rec."BET FN Process Chain Team" := true;
    end;
}
