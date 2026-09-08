/// <summary>
/// Codeunit contains event subscribers for table 5108 "Sales Line Archive".
/// Modules: [commission]
/// </summary>
codeunit 5232649 "BET FN T5108SalesLineArchiveEH"
{
    Access = Public;

    // SKe 31.08.2021 - #15537 added RunTrigger and IsTemporary to OnDelete-subscribers.

    [EventSubscriber(ObjectType::Table, Database::"Sales Line Archive", OnAfterDeleteEvent, '', false, false)]
    local procedure SalesLineArchive_OnAfterDeleteEvent(var Rec: Record "Sales Line Archive"; RunTrigger: Boolean)
    var
        CommissionMgt_LC: Codeunit "BET FN Commission Mgt";
    begin
        if RunTrigger and not Rec.IsTemporary() then
            // [commission] Delete archived commission lines.
            CommissionMgt_LC.DeleteArchivedSalesCommissionLinesForSalesLine(Rec);
    end;
}

