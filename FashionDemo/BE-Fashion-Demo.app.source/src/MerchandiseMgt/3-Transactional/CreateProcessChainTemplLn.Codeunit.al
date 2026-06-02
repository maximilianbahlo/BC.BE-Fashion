namespace BeTerna.Fashion.Demo.MerchandiseMgt;

using BeTerna.PDM.ProcessChain.TargetDocument;
using BeTerna.PDM.ProcessChain.Task;
using BeTerna.PDM.ProcessChain.Template;

codeunit 5399172 "Create Process Chain Templ Ln"
{
    Access = Internal;
    Permissions = tabledata "Process Chain Templ Ln" = ri;

    var
        ProcessChainTemplLn: Record "Process Chain Templ Ln";
        ProcessChainLabels: Codeunit "Process Chain Labels";

    trigger OnRun()
    begin
        CreateRecord1();
        CreateRecord2();
        CreateRecord3();
    end;

    local procedure CreateRecord1()
    begin
        if not ProcessChainTemplLn.Get(ProcessChainLabels.GetTempl001Tok(), 1) then begin
            ProcessChainTemplLn.Init();
            ProcessChainTemplLn.Code := ProcessChainLabels.GetTempl001Tok();
            ProcessChainTemplLn."Line No." := 1;
            ProcessChainTemplLn."Task Code" := ProcessChainLabels.GetTask001Tok();
            ProcessChainTemplLn."Task Description" := 'Template Task 1 Description';
            ProcessChainTemplLn."Task Description 2" := 'Additional Info';
            Evaluate(ProcessChainTemplLn.Duration, '<1W>');
            ProcessChainTemplLn."Update Due Date Direction" := ProcessChainTemplLn."Update Due Date Direction"::Allways;
            ProcessChainTemplLn.Insert(true);
        end;
    end;

    local procedure CreateRecord2()
    begin
        if not ProcessChainTemplLn.Get(ProcessChainLabels.GetTempl002Tok(), 1) then begin
            ProcessChainTemplLn.Init();
            ProcessChainTemplLn.Code := ProcessChainLabels.GetTempl002Tok();
            ProcessChainTemplLn."Line No." := 1;
            ProcessChainTemplLn."Task Code" := ProcessChainLabels.GetTask002Tok();
            ProcessChainTemplLn."Task Description" := 'Template Task 2 Description';
            ProcessChainTemplLn."Task Description 2" := 'Additional Info';
            Evaluate(ProcessChainTemplLn.Duration, '<2W>');
            ProcessChainTemplLn."Update Due Date Direction" := ProcessChainTemplLn."Update Due Date Direction"::OnlyIfConfirmedDateIsEarlier;
            ProcessChainTemplLn.Insert(true);
        end;
    end;

    local procedure CreateRecord3()
    begin
        if not ProcessChainTemplLn.Get(ProcessChainLabels.GetTempl003Tok(), 1) then begin
            ProcessChainTemplLn.Init();
            ProcessChainTemplLn.Code := ProcessChainLabels.GetTempl003Tok();
            ProcessChainTemplLn."Line No." := 1;
            ProcessChainTemplLn."Task Code" := ProcessChainLabels.GetTask003Tok();
            ProcessChainTemplLn."Task Description" := 'Template Task 3 Description';
            ProcessChainTemplLn."Task Description 2" := 'Additional Info';
            Evaluate(ProcessChainTemplLn.Duration, '<3W>');
            ProcessChainTemplLn."Update Due Date Direction" := ProcessChainTemplLn."Update Due Date Direction"::OnlyIfConfirmedDateIsLater;
            ProcessChainTemplLn.Insert(true);
        end;
    end;
}