/// <summary>
/// Codeunit contains event subscribers for table 5107 "Sales Header Archive".
/// Modules: [commission]
/// </summary>
codeunit 5407816 T_5107_SalesHeaderArchive_EH
{
    [EventSubscriber(ObjectType::Table, Database::"Sales Header Archive", 'OnAfterDeleteEvent', '', false, false)]
    local procedure OnAfterDelete(var Rec: Record "Sales Header Archive"; RunTrigger: Boolean)
    var
        CommissionMgt_LC: Codeunit "Commission Mgt.";
    begin
        if RunTrigger then
            // [commission] Delete archived commission lines.
            CommissionMgt_LC.DeleteArchivedSalesCommissionLines(Rec);
    end;
}

