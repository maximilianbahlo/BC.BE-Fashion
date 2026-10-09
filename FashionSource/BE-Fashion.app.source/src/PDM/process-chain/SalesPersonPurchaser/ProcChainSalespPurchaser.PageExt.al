namespace BeTerna.PDM.ProcessChain.Team;
using BeTerna.PDM.ProcessChain.Calendar;
using BeTerna.PDM.ProcessChain.Matrix;
using Microsoft.CRM.Team;
/// <summary>
/// [PDM]
/// Modules: [ProcessChain] 
/// </summary>
pageextension 5079281 "Proc Chain Salesp/Purchaser" extends "Salespersons/Purchasers"
{
    AdditionalSearchTerms = 'Responsibilities Process Chain';
    layout
    {
        addafter("Coupled to Dataverse")
        {
            field("BET FN Process Chain Person"; Rec."BET FN Process Chain Person")
            {
                ApplicationArea = All;
            }
        }
    }

    actions
    {
        addafter("&Salesperson")
        {
            group("BET FN Process Chain")
            {
                Caption = 'Process Chain';

                action("BET FN Tasks by Calender")
                {
                    ApplicationArea = All;
                    Caption = 'Tasks by Calender';
                    ToolTip = '"Tasks by Calender"';
                    Image = Calendar;
                    trigger OnAction()
                    var
                        ProcessChainCalTask: Codeunit "Process Chain Cal Task";
                    begin
                        ProcessChainCalTask.OpenProcessChainCalenderForSalesPersonPurchaser(Rec.Code);
                    end;
                }
                action("BET FN Prcess Chain Task Matrix")
                {
                    ApplicationArea = All;
                    Caption = 'Process Chain Task Matrix';
                    ToolTip = 'Process Chain Tasks for Salespersons/Purchasers';
                    Image = Task;
                    trigger OnAction()
                    var
                        ProcessChainMatrix: Codeunit "Process Chain Matrix";
                    begin
                        ProcessChainMatrix.ShowProcessChainTasksbyResponsiblePerson(Rec.Code);
                    end;
                }
            }
        }
        addlast(Category_Category4)
        {
            actionref("BET FN Tasks by Calender Promoted"; "BET FN Tasks by Calender")
            {
            }
            actionref("BET FN Prcess Chain Task Matrix_Promoted"; "BET FN Prcess Chain Task Matrix")
            {
            }
#pragma warning disable AL0432
            actionref("BET FN Employees To Do List_Promoted1"; "BET FN Prcess Chain Task Matrix")
            {
                ObsoleteState = Pending;
                ObsoleteReason = 'Pending removal';
                ObsoleteTag = '28.5';
            }
#pragma warning restore AL0432
        }
    }
}