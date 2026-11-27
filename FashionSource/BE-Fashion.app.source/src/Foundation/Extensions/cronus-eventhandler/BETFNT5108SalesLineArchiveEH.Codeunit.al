/// <summary>
/// Codeunit contains event subscribers for table 5108 "Sales Line Archive".
/// Modules: [commission]
/// </summary>
codeunit 5232649 "BET FN T5108SalesLineArchiveEH"
{
    Access = Public;
    ObsoleteState = Pending;
    ObsoleteReason = '#36047 Pending removal - moved to BE-terna Fashion Commission app (will be removed in 31.0)';
    ObsoleteTag = '29.0';

    // SKe 31.08.2021 - #15537 added RunTrigger and IsTemporary to OnDelete-subscribers.

    [EventSubscriber(ObjectType::Table, Database::"Sales Line Archive", OnAfterDeleteEvent, '', false, false)]
    local procedure SalesLineArchive_OnAfterDeleteEvent(var Rec: Record "Sales Line Archive"; RunTrigger: Boolean)
    var
#pragma warning disable AL0432
        CommissionMgt_LC: Codeunit "BET FN Commission Mgt";
#pragma warning restore AL0432
    begin
        if RunTrigger and not Rec.IsTemporary() then
            // [commission] Delete archived commission lines.
            CommissionMgt_LC.DeleteArchivedSalesCommissionLinesForSalesLine(Rec);
    end;
}
