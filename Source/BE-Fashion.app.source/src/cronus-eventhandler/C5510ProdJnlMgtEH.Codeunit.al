/// <summary>
/// Codeunit contains event subscribers for codeunit 5510 "Production Journal Mgt".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5407885 C_5510_ProdJnlMgt_EH
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Production Journal Mgt", 'OnBeforeInsertConsumptionJnlLine', '', false, false)]
    local procedure OnBeforeInsertConsumptionJnlLine(var ItemJournalLine: Record "Item Journal Line"; ProdOrderComp: Record "Prod. Order Component"; ProdOrderLine: Record "Prod. Order Line"; Level: Integer)
    var
        ProductionJournalMgtFcts_LC: Codeunit "Production Journal Mgt. Fcts";
    begin
        // [cronus-object-functions] FN-Felder füllen in COD5510 Production Journal Mgt InsertConsumptionJnlLine().
        ProductionJournalMgtFcts_LC.FillFNFieldsInInsertConsumptionJnlLine(ItemJournalLine, ProdOrderComp, ProdOrderLine, Level);
    end;
}

