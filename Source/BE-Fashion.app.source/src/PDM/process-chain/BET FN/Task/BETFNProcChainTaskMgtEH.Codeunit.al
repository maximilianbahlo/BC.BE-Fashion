namespace BEFashion.app.source.BEFashion.app.source;
using BeTerna.PDM.ProcessChain.Task;

codeunit 5232685 "BET FN Proc Chain Task Mgt EH"
{
    Access = Internal;

    [EventSubscriber(ObjectType::Table, Database::"Process Chain Task", OnAfterValidateEvent, "Receiver Type", true, true)]
    local procedure OnAfterValidateReceiverType_ProcessChainTask(var Rec: Record "Process Chain Task"; var xRec: Record "Process Chain Task"; CurrFieldNo: Integer)
    begin
        Rec."BET FN Sample Type" := '';
    end;
}
