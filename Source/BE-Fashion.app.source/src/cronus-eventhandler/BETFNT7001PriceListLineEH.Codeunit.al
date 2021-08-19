/// <summary>
/// Codeunit contains event subscribers for table 7001 "Price List Line".
/// Modules: [be-commerce]
/// </summary>
codeunit 5079270 "BET FN T7001PriceListLineEH"
{


    [EventSubscriber(ObjectType::Table, Database::"Price List Line", 'OnAfterModifyEvent', '', false, false)]
    local procedure OnAfterModify_FN(var Rec: Record "Price List Line"; var xRec: Record "Price List Line"; RunTrigger: Boolean)
    var
        BETFNWSDailySalesPrMgt: Codeunit "BET FN WS Daily Sales Pr Mgt";
    begin
        // [be-commerce] Ping webshop price.
        // Da ActivateDraftLines() mit Modify(false) ausgeführt wird, muss die price calculation leider immer getriggert werden
        if not Rec.IsTemporary then
            BETFNWSDailySalesPrMgt.WebshopCalculateSingleItemV16(Rec, xRec);
    end;
}
