codeunit 5232684 "BET FN Proc Chain Tmpl Mgt EH "
{
    Access = Internal;

    [EventSubscriber(ObjectType::Table, Database::"Process Chain Templ Ln", OnAfterValidateEvent, "Receiver Type", true, true)]
    local procedure ProcessChainTemplLn_OnAfterValidateEvent_ReceiverType(var Rec: Record "Process Chain Templ Ln")
    begin
        Rec."BET FN Sample Type" := '';
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Process Chain Tmpl Mgt", OnAfterGetTaskValuesForProcessChainTmplLine, '', true, true)]
    local procedure ProcessChainTmplMgt_OnAfterGetTaskValuesForProcessChainTmplLine(var ProcessChainTemplLn: Record "Process Chain Templ Ln"; ProcessChainTask: Record "Process Chain Task")
    var
        BETFNProcChainTmplMgt: Codeunit "BET FN Proc Chain Tmpl Mgt";
    begin
        BETFNProcChainTmplMgt.GetTaskValuesForProcessChainTmplLine(ProcessChainTemplLn, ProcessChainTask);
    end;

}
