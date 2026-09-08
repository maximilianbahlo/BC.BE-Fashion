codeunit 5232682 "BET FN Process Chain Ln EH"
{
    Access = Internal;


    [EventSubscriber(ObjectType::Table, Database::"Process Chain Ln", OnAfterValidateEvent, "Receiver Type", true, true)]
    local procedure ProcessChainLn_OnAfterValidateEvent_ReceiverType(var Rec: Record "Process Chain Ln")
    begin
        Rec."BET FN Sample Type" := '';
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Process Chain Ln Mgt", OnAfterGetProcessChainTemplateLinesForProcessChain, '', true, true)]
    local procedure ProcessChainLnMgt_OnAfterGetProcessChainTemplateLinesForProcessChain(var ProcessChainLn: Record "Process Chain Ln"; ProcessChainTemplLn: Record "Process Chain Templ Ln")
    var
        BETFNProcessChainLnMgt: Codeunit "BET FN Process Chain Ln Mgt";
    begin
        BETFNProcessChainLnMgt.GetProcessChainTemplateLinesForProcessChain(ProcessChainLn, ProcessChainTemplLn);
    end;




}
