codeunit 5232685 "BET FN Proc Chain Task Mgt EH"
{
    Access = Internal;

    [EventSubscriber(ObjectType::Table, Database::"Process Chain Task", OnAfterValidateEvent, "Receiver Type", true, true)]
    local procedure ProcessChainTask_OnAfterValidateEvent_ReceiverType(var Rec: Record "Process Chain Task")
    begin
        Rec."BET FN Sample Type" := '';
    end;
}
