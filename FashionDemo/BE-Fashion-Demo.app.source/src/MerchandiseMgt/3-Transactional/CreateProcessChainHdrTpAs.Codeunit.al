namespace BeTerna.Fashion.Demo.MerchandiseMgt;

using BeTerna.PDM.ProcessChain.Document;

codeunit 5399170 "Create Process Chain Hdr Tp As"
{
    Access = Internal;
    Permissions = tabledata "Process Chain Hdr Tp As" = ri;

    var
        CreateProcessChainHdr: Codeunit "Create Process Chain Hdr";
        ProcessChainLabels: Codeunit "Process Chain Labels";

    trigger OnRun()
    begin
        CreateRecord(CreateProcessChainHdr.CreateRecord1(), ProcessChainLabels.GetTempl001Tok());
        CreateRecord(CreateProcessChainHdr.CreateRecord2(), ProcessChainLabels.GetTempl002Tok());
        CreateRecord(CreateProcessChainHdr.CreateRecord3(), ProcessChainLabels.GetTempl003Tok());
    end;

    local procedure CreateRecord(DocumentNo: Code[20]; TemplateCode: Code[10])
    var
        ProcessChainHdrTpAs: Record "Process Chain Hdr Tp As";
    begin
        if ProcessChainHdrTpAs.Get(DocumentNo, 1) then
            exit;
        ProcessChainHdrTpAs.Init();
        ProcessChainHdrTpAs."Document No." := DocumentNo;
        ProcessChainHdrTpAs."Line No." := 1;
        ProcessChainHdrTpAs."Template Code" := TemplateCode;
        ProcessChainHdrTpAs.Insert(true);
    end;
}