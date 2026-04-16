namespace BeTerna.PDM.ProcessChain.Team;
using Microsoft.CRM.Team;
using System.Security.User;
/// <summary>
/// [PDM]
/// Modules: [ProcessChain] 
/// </summary>
tableextension 5079218 "Process Chain Us. Setup" extends "User Setup"
{
    fields
    {
        field(5079300; "BET FN Proc Chain Resp Person"; Code[20])
        {
            Caption = 'Process Chain Responsible Person';
            ToolTip = 'Assign a Process Chain Responsible Person';
            DataClassification = CustomerContent;
            TableRelation = "Salesperson/Purchaser" where(Blocked = const(false), "BET FN Process Chain Person" = const(true));
            AllowInCustomizations = AsReadOnly;
        }
    }
}
