namespace BeTerna.Fashion.Demo.MerchandiseMgt;

using BeTerna.PDM.ProcessChain.TargetDocument;
using BeTerna.PDM.ProcessChain.Task;

codeunit 5399168 "Create Process Chain Task"
{
    Access = Internal;
    Permissions = tabledata "Process Chain Task" = ri;

    var
        ProcessChainTask: Record "Process Chain Task";
        ProcessChainLabels: Codeunit "Process Chain Labels";

    trigger OnRun()
    begin
        CreateRecord1();
        CreateRecord2();
        CreateRecord3();
    end;

    local procedure CreateRecord1()
    begin
        if not ProcessChainTask.Get(ProcessChainLabels.GetTask001Tok()) then begin
            ProcessChainTask.Init();
            ProcessChainTask.Code := ProcessChainLabels.GetTask001Tok();
            ProcessChainTask."Description 2" := 'Task Description 1';
            Evaluate(ProcessChainTask.Duration, '<1W>');
            ProcessChainTask."Update Due Date Direction" := ProcessChainTask."Update Due Date Direction"::Allways;
            ProcessChainTask."Receiver Type" := ProcessChainTask."Receiver Type"::"Vendor Purchase Order";
            ProcessChainTask.Insert(true);
        end;
    end;

    local procedure CreateRecord2()
    begin
        if not ProcessChainTask.Get(ProcessChainLabels.GetTask002Tok()) then begin
            ProcessChainTask.Init();
            ProcessChainTask.Code := ProcessChainLabels.GetTask002Tok();
            ProcessChainTask."Description 2" := 'Task Description 2';
            Evaluate(ProcessChainTask.Duration, '<2W>');
            ProcessChainTask."Update Due Date Direction" := ProcessChainTask."Update Due Date Direction"::OnlyIfConfirmedDateIsEarlier;
            ProcessChainTask."Receiver Type" := ProcessChainTask."Receiver Type"::"Customer Sales Order";
            ProcessChainTask.Insert(true);
        end;
    end;

    local procedure CreateRecord3()
    begin
        if not ProcessChainTask.Get(ProcessChainLabels.GetTask003Tok()) then begin
            ProcessChainTask.Init();
            ProcessChainTask.Code := ProcessChainLabels.GetTask003Tok();
            ProcessChainTask."Description 2" := 'Task Description 3';
            Evaluate(ProcessChainTask.Duration, '<3W>');
            ProcessChainTask."Update Due Date Direction" := ProcessChainTask."Update Due Date Direction"::OnlyIfConfirmedDateIsLater;
            ProcessChainTask."Receiver Type" := ProcessChainTask."Receiver Type"::"Vendor Purchase Order";
            ProcessChainTask.Insert(true);
        end;
    end;
}