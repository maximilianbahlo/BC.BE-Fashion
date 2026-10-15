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
        CreateProcessChainHdr: Codeunit "Create Process Chain Hdr";
        ProcessChainLabels: Codeunit "Process Chain Labels";

    trigger OnRun()
    begin
        CreateRecord(CreateProcessChainHdr.CreateRecord1(), ProcessChainLabels.GetTempl001Tok(), ProcessChainLabels.GetTask001Tok());
        CreateRecord(CreateProcessChainHdr.CreateRecord2(), ProcessChainLabels.GetTempl002Tok(), ProcessChainLabels.GetTask002Tok());
        CreateRecord(CreateProcessChainHdr.CreateRecord3(), ProcessChainLabels.GetTempl003Tok(), ProcessChainLabels.GetTask003Tok());
    end;

    local procedure CreateRecord(DocumentNo: Code[20]; TemplateCode: Code[10]; TaskCode: Code[10])
    var
        ProcessChainLn: Record "Process Chain Ln";
        ProcessChainTask: Record "Process Chain Task";
    begin
        if ProcessChainLn.Get(DocumentNo, 10000) then
            exit;
        ProcessChainTask.SetLoadFields(Code, "Description 2", Duration, "Update Due Date Direction", "Receiver Type");
        if not ProcessChainTask.Get(TaskCode) then
            exit;
        ProcessChainLn.Init();
        ProcessChainLn."Document No." := DocumentNo;
        ProcessChainLn."Line No." := 10000;
        ProcessChainLn."Process Chain Tmpl Code" := TemplateCode;
        ProcessChainLn."Task Code" := ProcessChainTask.Code;
        ProcessChainLn."Task Description" := ProcessChainTask."Description 2";
        ProcessChainLn.Duration := ProcessChainTask.Duration;
        ProcessChainLn."Update Due Date Direction" := ProcessChainTask."Update Due Date Direction";
        ProcessChainLn."Receiver Type" := ProcessChainTask."Receiver Type";
        ProcessChainLn."Start Date" := Today();
        ProcessChainLn."Due Date" := CalcDate(ProcessChainTask.Duration, Today());
        ProcessChainLn.Insert(true);
    end;
}