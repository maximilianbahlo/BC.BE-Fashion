namespace BEFashion.app.source.BEFashion.app.source;
using BeTerna.PDM.ProcessChain.Template;
using BeTerna.PDM.ProcessChain.Task;

codeunit 5232684 "BET FN Proc Chain Tmpl Mgt EH "
{
    Access = Internal;

    [EventSubscriber(ObjectType::Table, Database::"Process Chain Templ Ln", OnAfterValidateEvent, "Receiver Type", true, true)]
    local procedure OnAfterValidateReceiverType_ProcessChainTemplLn(var Rec: Record "Process Chain Templ Ln"; var xRec: Record "Process Chain Templ Ln"; CurrFieldNo: Integer)
    begin
        Rec."BET FN Sample Type" := '';
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Process Chain Tmpl Mgt", OnAfterGetTaskValuesForProcessChainTmplLine, '', true, true)]
    local procedure OnAfterGetTaskValuesForProcessChainTmplLine(var ProcessChainTemplLn: Record "Process Chain Templ Ln"; ProcessChainTask: Record "Process Chain Task"; var IsHandled: Boolean)
    var
        BETFNProcChainTmplMgt: Codeunit "BET FN Proc Chain Tmpl Mgt";
    begin
        BETFNProcChainTmplMgt.GetTaskValuesForProcessChainTmplLine(ProcessChainTemplLn, ProcessChainTask);
    end;

}
