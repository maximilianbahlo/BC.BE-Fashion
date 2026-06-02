namespace BeTerna.Fashion.Demo.MerchandiseMgt;

using BeTerna.PDM.ProcessChain.Document;
using BeTerna.PDM.ProcessChain.Task;

codeunit 5399171 "Create Process Chain Ln"
{
    Access = Internal;
    Permissions =
        tabledata "Process Chain Ln" = ri,
        tabledata "Process Chain Task" = r;

    var
        ProcessChainLn: Record "Process Chain Ln";
        ProcessChainLabels: Codeunit "Process Chain Labels";

    trigger OnRun()
    begin
        CreateRecord1();
        CreateRecord2();
        CreateRecord3();
    end;

    local procedure CreateRecord1()
    var
        ProcessChainTask: Record "Process Chain Task";
    begin
        if not ProcessChainLn.Get(ProcessChainLabels.GetPcHdr001Tok(), 10000) then begin
            ProcessChainTask.SetLoadFields(Code, "Description 2", Duration, "Update Due Date Direction", "Receiver Type");
            if not ProcessChainTask.Get(ProcessChainLabels.GetTask001Tok()) then
                exit;
            ProcessChainLn.Init();
            ProcessChainLn."Document No." := ProcessChainLabels.GetPcHdr001Tok();
            ProcessChainLn."Line No." := 10000;
            ProcessChainLn."Process Chain Tmpl Code" := ProcessChainLabels.GetTempl001Tok();
            ProcessChainLn."Task Code" := ProcessChainTask.Code;
            ProcessChainLn."Task Description" := ProcessChainTask."Description 2";
            ProcessChainLn.Duration := ProcessChainTask.Duration;
            ProcessChainLn."Update Due Date Direction" := ProcessChainTask."Update Due Date Direction";
            ProcessChainLn."Receiver Type" := ProcessChainTask."Receiver Type";
            ProcessChainLn."Start Date" := Today();
            ProcessChainLn."Due Date" := CalcDate(ProcessChainTask.Duration, Today());
            ProcessChainLn.Insert(true);
        end;
    end;

    local procedure CreateRecord2()
    var
        ProcessChainTask: Record "Process Chain Task";
    begin
        if not ProcessChainLn.Get(ProcessChainLabels.GetPcHdr002Tok(), 10000) then begin
            ProcessChainTask.SetLoadFields(Code, "Description 2", Duration, "Update Due Date Direction", "Receiver Type");
            if not ProcessChainTask.Get(ProcessChainLabels.GetTask002Tok()) then
                exit;
            ProcessChainLn.Init();
            ProcessChainLn."Document No." := ProcessChainLabels.GetPcHdr002Tok();
            ProcessChainLn."Line No." := 10000;
            ProcessChainLn."Process Chain Tmpl Code" := ProcessChainLabels.GetTempl002Tok();
            ProcessChainLn."Task Code" := ProcessChainTask.Code;
            ProcessChainLn."Task Description" := ProcessChainTask."Description 2";
            ProcessChainLn.Duration := ProcessChainTask.Duration;
            ProcessChainLn."Update Due Date Direction" := ProcessChainTask."Update Due Date Direction";
            ProcessChainLn."Receiver Type" := ProcessChainTask."Receiver Type";
            ProcessChainLn."Start Date" := Today();
            ProcessChainLn."Due Date" := CalcDate(ProcessChainTask.Duration, Today());
            ProcessChainLn.Insert(true);
        end;
    end;

    local procedure CreateRecord3()
    var
        ProcessChainTask: Record "Process Chain Task";
    begin
        if not ProcessChainLn.Get(ProcessChainLabels.GetPcHdr003Tok(), 10000) then begin
            ProcessChainTask.SetLoadFields(Code, "Description 2", Duration, "Update Due Date Direction", "Receiver Type");
            if not ProcessChainTask.Get(ProcessChainLabels.GetTask003Tok()) then
                exit;
            ProcessChainLn.Init();
            ProcessChainLn."Document No." := ProcessChainLabels.GetPcHdr003Tok();
            ProcessChainLn."Line No." := 10000;
            ProcessChainLn."Process Chain Tmpl Code" := ProcessChainLabels.GetTempl003Tok();
            ProcessChainLn."Task Code" := ProcessChainTask.Code;
            ProcessChainLn."Task Description" := ProcessChainTask."Description 2";
            ProcessChainLn.Duration := ProcessChainTask.Duration;
            ProcessChainLn."Update Due Date Direction" := ProcessChainTask."Update Due Date Direction";
            ProcessChainLn."Receiver Type" := ProcessChainTask."Receiver Type";
            ProcessChainLn."Start Date" := Today();
            ProcessChainLn."Due Date" := CalcDate(ProcessChainTask.Duration, Today());
            ProcessChainLn.Insert(true);
        end;
    end;
}