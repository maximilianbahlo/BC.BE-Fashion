codeunit 5407757 C_23_ItemJnlPostBatch_EH
{
    // beterna CLI 23.04.19 Objekt angelegt


    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Item Jnl.-Post Batch", 'OnBeforeCheckLines', '', false, false)]
    local procedure OnBeforeCheckLines_FN(var ItemJnlLine: Record "Item Journal Line")
    var
        WHSGoodDataMgt_LC: Codeunit "WHS Good Data Mgt.";
    begin
        // beterna SKe 06.05.2019
        // FN Prüfung auf Lagerplatzpflicht
        WHSGoodDataMgt_LC.CheckBinForItemJnlLine(ItemJnlLine, true);
    end;
}

