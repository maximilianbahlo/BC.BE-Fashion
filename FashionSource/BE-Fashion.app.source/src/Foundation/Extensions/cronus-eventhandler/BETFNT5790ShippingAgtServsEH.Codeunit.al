/// <summary>
/// Codeunit contains event subscribers for table 5790 "Shipping Agent Services".
/// Modules: [cronus-object-functions] 
/// </summary>
codeunit 5232645 "BET FN T5790ShippingAgtServsEH"
{
    Access = Public;
    ObsoleteState = Pending;
    ObsoleteReason = '#Pending removal - not used anymore (will be removed on version 29)';
    ObsoleteTag = '26.5';


    [Obsolete('Pending removal - not used anymore (will be removed on version 29)', '26.5')]
    [EventSubscriber(ObjectType::Table, Database::"Shipping Agent Services", OnBeforeDeleteEvent, '', false, false)]
    local procedure OnBeforeDelete(var Rec: Record "Shipping Agent Services"; RunTrigger: Boolean)
    var
        ShippingAgentServicesFcts_LC: Codeunit "BET FN Shpg Agt Servs Funcs";
    begin
        if RunTrigger then
            // [cronus-object-functions] Check if deletion is allowed.
#pragma warning disable AL0432
            ShippingAgentServicesFcts_LC.CheckIfDeletionIsAllowed(Rec);
#pragma warning restore AL0432
    end;
}

