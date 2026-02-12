/// <summary>
/// [production]
/// Modules: 
/// </summary>
codeunit 5138685 "BET FN Prod Jnl Mgt Funcs"
{
    Access = Public;
    Permissions = tabledata "BET FN Fashion Setup" = r;

    procedure FillFNFieldsInInsertConsumptionJnlLine(var ItemJournalLine_PT: Record "Item Journal Line"; ProdOrderComp_PT: Record "Prod. Order Component"; ProdOrderLine_PT: Record "Prod. Order Line"; Level_P: Integer)
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        BETFNFashionSetup.Get();
        if not BETFNFashionSetup."Use FN Production Handling" then
            exit;
        //Fill fashion fields inInsertConsumptionJnlLine().
        ItemJournalLine_PT.Validate("Variant Code", ProdOrderComp_PT."Variant Code");
    end;
}