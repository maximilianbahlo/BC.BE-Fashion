/// <summary>
/// Codeunit contains event subscribers for codeunit 5510 "Production Journal Mgt".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5407885 "BET FN C5510ProductionJnlMgtEH"
{
    Access = Public;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Production Journal Mgt", OnBeforeInsertConsumptionJnlLine, '', false, false)]
    local procedure ProductionJournalMgt_OnBeforeInsertConsumptionJnlLine(var ItemJournalLine: Record "Item Journal Line"; ProdOrderComp: Record "Prod. Order Component"; ProdOrderLine: Record "Prod. Order Line"; Level: Integer)
    var
        ProductionJournalMgtFcts_LC: Codeunit "BET FN Prod Jnl Mgt Funcs";
    begin
        // [cronus-object-functions]Fill fashion fields inCOD5510 Production Journal Mgt InsertConsumptionJnlLine().
        ProductionJournalMgtFcts_LC.FillFNFieldsInInsertConsumptionJnlLine(ItemJournalLine, ProdOrderComp, ProdOrderLine, Level);
    end;
}

