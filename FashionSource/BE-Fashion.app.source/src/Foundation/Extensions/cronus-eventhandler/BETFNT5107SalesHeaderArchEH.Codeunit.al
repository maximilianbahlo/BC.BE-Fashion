/// <summary>
/// Codeunit contains event subscribers for table 5107 "Sales Header Archive".
/// Modules: [commission]
/// </summary>
codeunit 5407816 "BET FN T5107SalesHeaderArchEH"
{
    Access = Public;

    // SKe 31.08.2021 - #15537 added RunTrigger and IsTemporary to OnDelete-subscribers.

    [EventSubscriber(ObjectType::Table, Database::"Sales Header Archive", OnAfterDeleteEvent, '', false, false)]
    local procedure SalesHeaderArchive_OnAfterDeleteEvent(var Rec: Record "Sales Header Archive"; RunTrigger: Boolean)
    var
        CommissionMgt_LC: Codeunit "BET FN Commission Mgt";
    begin
        if RunTrigger and not Rec.IsTemporary() then
            // [commission] Delete archived commission lines.
            CommissionMgt_LC.DeleteArchivedSalesCommissionLines(Rec);
    end;
}

