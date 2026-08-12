namespace BeTerna.PDM.ProcessChain.Team;
using Microsoft.CRM.Team;
/// <summary>
/// [PDM]
/// Modules: [ProcessChain] 
/// </summary>
page 5407745 "Process Chain Teams"
{
    AccessByPermission = tabledata Team = R;
    ApplicationArea = All;
    Caption = 'Process Chain Teams';
    PageType = List;
    SourceTable = Team;
    SourceTableView = where("BET FN Process Chain Team" = const(true));
    PopulateAllFields = true;
    CardPageId = "Process Chain Team Card";
    UsageCategory = Administration;
    Editable = false;
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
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
        }
    }
}
