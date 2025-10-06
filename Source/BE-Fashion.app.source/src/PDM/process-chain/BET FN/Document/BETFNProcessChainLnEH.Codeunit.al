namespace BEFashion.app.source.BEFashion.app.source;

using BeTerna.PDM.ProcessChain.Document;
using BeTerna.PDM.ProcessChain.Template;

codeunit 5232682 "BET FN Process Chain Ln EH"
{
    Access = Internal;


    [EventSubscriber(ObjectType::Table, Database::"Process Chain Ln", OnAfterValidateEvent, "Receiver Type", true, true)]
    local procedure OnAfterValidateReceiverType_ProcessChainLn(var Rec: Record "Process Chain Ln"; var xRec: Record "Process Chain Ln"; CurrFieldNo: Integer)
    begin
        Rec."BET FN Sample Type" := '';
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Process Chain Ln Mgt", OnAfterGetProcessChainTemplateLinesForProcessChain, '', true, true)]
    local procedure OnAfterGetProcessChainTemplateLinesForProcessChain(var ProcessChainLn: Record "Process Chain Ln"; ProcessChainTemplLn: Record "Process Chain Templ Ln"; var IsHandled: Boolean)
    var
        BETFNProcessChainLnMgt: Codeunit "BET FN Process Chain Ln Mgt";
    begin
        BETFNProcessChainLnMgt.GetProcessChainTemplateLinesForProcessChain(ProcessChainLn, ProcessChainTemplLn);
    end;




}
