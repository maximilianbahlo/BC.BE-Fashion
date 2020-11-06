/// <summary>
/// [production]
/// Modules: 
/// </summary>
codeunit 5138685 "Production Journal Mgt. Fcts"
{
    // beterna KWE 15.07.2019 - angelegt


    trigger OnRun()
    begin
    end;

    [Scope('OnPrem')]
    procedure FillFNFieldsInInsertConsumptionJnlLine(var ItemJournalLine_PT: Record "Item Journal Line"; ProdOrderComp_PT: Record "Prod. Order Component"; ProdOrderLine_PT: Record "Prod. Order Line"; Level_P: Integer)
    begin
        // beterna KWE 15.07.2019
        // FN-Felder füllen in InsertConsumptionJnlLine().
        ItemJournalLine_PT.Validate("Variant Code", ProdOrderComp_PT."Variant Code");
    end;
}

