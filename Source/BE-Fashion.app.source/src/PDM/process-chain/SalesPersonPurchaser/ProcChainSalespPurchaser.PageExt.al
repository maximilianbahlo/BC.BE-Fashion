namespace BeTerna.PDM.ProcessChain.Team;
using Microsoft.CRM.Team;
using BeTerna.PDM.ProcessChain.Calendar;
using BeTerna.PDM.ProcessChain.Matrix;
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
                action("BET FN Model Status Matrix1")
                {
                    ObsoleteState = Pending;
                    ObsoleteReason = '#37157 Pending - Moved to Process Chain Update';
                    ObsoleteTag = '26.0';
                    ApplicationArea = All;
                    Caption = 'Model Status Matrix';
                    ToolTip = 'Model Status Matrix';
                    Image = Status;
                    Visible = false;
                    RunObject = page "BET FN Model Status Matrix";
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
            actionref("BET FN Employees To Do List_Promoted1"; "BET FN Employees To Do List")
            {
            }
            actionref("BET FN Model Status Matrix_Promoted1"; "BET FN Model Status Matrix1")
            {
                ObsoleteState = Pending;
                ObsoleteReason = '#37157 Pending - Moved to Process Chain Update';
                ObsoleteTag = '26.0';

            }
#pragma warning restore AL0432
        }
    }
}