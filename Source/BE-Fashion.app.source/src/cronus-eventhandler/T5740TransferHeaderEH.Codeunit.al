codeunit 5407844 T_5740_TransferHeader_EH
{

    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Table, 5740, 'OnAfterValidateEvent', 'Transfer-from Code', false, false)]
    local procedure OnAfterValidateTransferFromCode_FN(var Rec: Record "Transfer Header"; var xRec: Record "Transfer Header"; CurrFieldNo: Integer)
    var
        TransferHeaderFunctions_LC: Codeunit "Transfer Header Functions";
    begin
        // "Direkte Umlagerung" automatisch setzen, wenn kein Transitlagerort angegeben ist
        TransferHeaderFunctions_LC.CheckDirectTransfer(Rec);
    end;

    [EventSubscriber(ObjectType::Table, 5740, 'OnAfterValidateEvent', 'Transfer-to Code', false, false)]
    local procedure OnAfterValidateTransferToCode_FN(var Rec: Record "Transfer Header"; var xRec: Record "Transfer Header"; CurrFieldNo: Integer)
    var
        TransferHeaderFunctions_LC: Codeunit "Transfer Header Functions";
    begin
        // "Direkte Umlagerung" automatisch setzen, wenn kein Transitlagerort angegeben ist
        TransferHeaderFunctions_LC.CheckDirectTransfer(Rec);
    end;

    [EventSubscriber(ObjectType::Table, 5740, 'OnAfterValidateEvent', 'In-Transit Code', false, false)]
    local procedure OnAfterValidateInTransitCode_FN(var Rec: Record "Transfer Header"; var xRec: Record "Transfer Header"; CurrFieldNo: Integer)
    var
        TransferHeaderFunctions_LC: Codeunit "Transfer Header Functions";
    begin
        // beterna SKe 25.07.2019
        // "Direkte Umlagerung" deaktivieren, wenn ein Transitlagerort angegeben ist
        TransferHeaderFunctions_LC.DisableDirectTransfer(Rec);
    end;

    [EventSubscriber(ObjectType::Table, 5740, 'OnBeforeValidateEvent', 'Transfer-from Code', false, false)]
    local procedure OnBeforeValidateTransferFromCode_FN(var Rec: Record "Transfer Header"; var xRec: Record "Transfer Header"; CurrFieldNo: Integer)
    var
        WHSGoodDataMgt_LC: Codeunit "WHS Good Data Mgt.";
    begin
        // beterna SKe 26.07.2019
        // Fashion WHS Wenn bereits Zeilen erfasst wurden ist keine Änderun mehr erlaubt.
        WHSGoodDataMgt_LC.TransferHeaderCheckLinesExist(Rec);
    end;

    [EventSubscriber(ObjectType::Table, 5740, 'OnBeforeValidateEvent', 'Transfer-to Code', false, false)]
    local procedure OnBeforeValidateTransferToCode_FN(var Rec: Record "Transfer Header"; var xRec: Record "Transfer Header"; CurrFieldNo: Integer)
    var
        WHSGoodDataMgt_LC: Codeunit "WHS Good Data Mgt.";
    begin
        // beterna SKe 26.07.2019
        // Fashion WHS Wenn bereits Zeilen erfasst wurden ist keine Änderun mehr erlaubt.
        WHSGoodDataMgt_LC.TransferHeaderCheckLinesExist(Rec);
    end;

    [EventSubscriber(ObjectType::Table, 5740, 'OnBeforeValidateEvent', 'In-Transit Code', false, false)]
    local procedure OnBeforeValidateInTransitCode_FN(var Rec: Record "Transfer Header"; var xRec: Record "Transfer Header"; CurrFieldNo: Integer)
    var
        WHSGoodDataMgt_LC: Codeunit "WHS Good Data Mgt.";
    begin
        // beterna SKe 26.07.2019
        // Fashion WHS Wenn bereits Zeilen erfasst wurden ist keine Änderun mehr erlaubt.
        WHSGoodDataMgt_LC.TransferHeaderCheckLinesExist(Rec);
    end;

    [EventSubscriber(ObjectType::Table, 5740, 'OnAfterInitRecord', '', false, false)]
    local procedure OnAfterInitRecord_FN(var TransferHeader: Record "Transfer Header")
    var
        TransferHeaderFunctions_LC: Codeunit "Transfer Header Functions";
    begin
        // beterna SKe 26.07.2019
        // FN Felder füllen bei InitRecord()
        TransferHeaderFunctions_LC.FillFNFieldsOnInitRecord(TransferHeader);
    end;

    [EventSubscriber(ObjectType::Table, 5740, 'OnUpdateTransLines', '', false, false)]
    local procedure OnUpdateTransLines_FN(var TransferLine: Record "Transfer Line"; TransferHeader: Record "Transfer Header"; FieldID: Integer)
    var
        TransferHeaderFunctions_LC: Codeunit "Transfer Header Functions";
    begin
        // beterna SKe 26.07.2019
        // Geschäftsbuchungsgruppe auf Zeilen aktualisieren
        TransferHeaderFunctions_LC.UpdateGenBusPostingGroupInLines(TransferLine, TransferHeader, FieldID);
    end;

    [EventSubscriber(ObjectType::Table, 5740, 'OnBeforeShouldDeleteOneTransferOrder', '', false, false)]
    local procedure OnBeforeShouldDeleteOneTransferOrder(var TransferLine: Record "Transfer Line"; var ShouldDelete: Boolean; var IsHandled: Boolean)
    var
        TransferHeaderFunctions_LC: Codeunit "Transfer Header Functions";
    begin
        // beterna KWE 28.01.2020
        TransferHeaderFunctions_LC.OnBeforeShouldDeleteOneTransferOrder_FN(TransferLine, ShouldDelete, IsHandled);
    end;
}

