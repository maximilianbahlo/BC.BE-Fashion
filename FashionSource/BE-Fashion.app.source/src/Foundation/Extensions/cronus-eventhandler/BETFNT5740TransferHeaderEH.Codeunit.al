/// <summary>
/// Codeunit contains event subscribers for table 5740 "Transfer Header".
/// Modules: [cronus-object-functions] [general-whs]
/// </summary>
codeunit 5407844 "BET FN T5740TransferHeaderEH"
{
    Access = Public;

    [EventSubscriber(ObjectType::Table, Database::"Transfer Header", OnAfterValidateEvent, "Transfer-from Code", false, false)]
    local procedure OnAfterValidateTransferFromCode_FN(var Rec: Record "Transfer Header"; var xRec: Record "Transfer Header"; CurrFieldNo: Integer)
    var
        TransferHeaderFunctions_LC: Codeunit "BET FN Transfer Header Funcs";
        BETFNICTransferOrder: Codeunit "BET FN IC Transfer Order";
    begin
        // [cronus-object-functions] "Direkte Umlagerung" automatisch setzen, wenn kein Transitlagerort angegeben ist-
        TransferHeaderFunctions_LC.CheckDirectTransfer(Rec);

        // [intercompany] Set direct Transfer if order is IC
        BETFNICTransferOrder.SetDirectTransfer(Rec, false);


        TransferHeaderFunctions_LC.CheckIfShadowTransfer(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Transfer Header", OnAfterValidateEvent, "Transfer-to Code", false, false)]
    local procedure OnAfterValidateTransferToCode_FN(var Rec: Record "Transfer Header"; var xRec: Record "Transfer Header"; CurrFieldNo: Integer)
    var
        TransferHeaderFunctions_LC: Codeunit "BET FN Transfer Header Funcs";
        BETFNICTransferOrder: Codeunit "BET FN IC Transfer Order";
    begin
        // [cronus-object-functions] "Direkte Umlagerung" automatisch setzen, wenn kein Transitlagerort angegeben ist-
        TransferHeaderFunctions_LC.CheckDirectTransfer(Rec);

        // [intercompany] Set direct Transfer if order is IC
        BETFNICTransferOrder.SetDirectTransfer(Rec, false);

        TransferHeaderFunctions_LC.CheckIfShadowTransfer(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Transfer Header", OnAfterValidateEvent, "In-Transit Code", false, false)]
    local procedure OnAfterValidateInTransitCode_FN(var Rec: Record "Transfer Header"; var xRec: Record "Transfer Header"; CurrFieldNo: Integer)
    var
        TransferHeaderFunctions_LC: Codeunit "BET FN Transfer Header Funcs";
    begin
        // [cronus-object-functions] "Direkte Umlagerung" deaktivieren, wenn ein Transitlagerort angegeben ist-
        TransferHeaderFunctions_LC.DisableDirectTransfer(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Transfer Header", OnBeforeValidateEvent, "Transfer-from Code", false, false)]
    local procedure OnBeforeValidateTransferFromCode_FN(var Rec: Record "Transfer Header"; var xRec: Record "Transfer Header"; CurrFieldNo: Integer)
    var
        WHSGoodDataMgt_LC: Codeunit "BET FN Whse Good Data Mgt";
        BETFNICTransferOrder: Codeunit "BET FN IC Transfer Order";
    begin
        // [general-whs] Wenn bereits Zeilen erfasst wurden ist keine Änderung mehr erlaubt.
        WHSGoodDataMgt_LC.TransferHeaderCheckLinesExist(Rec);

        // [intercompany] Set the Company Name for the Transfer-from Location
        BETFNICTransferOrder.SetCompanyNameOfLocation(Rec."Transfer-from Code", true, Rec."BET FN Transfer-from Company");
        BETFNICTransferOrder.SetDirectTransfer(Rec, true);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Transfer Header", OnBeforeValidateEvent, "Transfer-to Code", false, false)]
    local procedure OnBeforeValidateTransferToCode_FN(var Rec: Record "Transfer Header"; var xRec: Record "Transfer Header"; CurrFieldNo: Integer)
    var
        WHSGoodDataMgt_LC: Codeunit "BET FN Whse Good Data Mgt";
        BETFNICTransferOrder: Codeunit "BET FN IC Transfer Order";
    begin
        // [general-whs] Wenn bereits Zeilen erfasst wurden ist keine Änderung mehr erlaubt.
        WHSGoodDataMgt_LC.TransferHeaderCheckLinesExist(Rec);

        // [intercompany] Set the Company Name for the Transfer-to Location
        BETFNICTransferOrder.SetCompanyNameOfLocation(Rec."Transfer-to Code", false, Rec."BET FN Transfer-to Company");
        BETFNICTransferOrder.SetDirectTransfer(Rec, true);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Transfer Header", OnBeforeValidateEvent, "In-Transit Code", false, false)]
    local procedure OnBeforeValidateInTransitCode_FN(var Rec: Record "Transfer Header"; var xRec: Record "Transfer Header"; CurrFieldNo: Integer)
    var
        WHSGoodDataMgt_LC: Codeunit "BET FN Whse Good Data Mgt";
    begin
        // [general-whs] Wenn bereits Zeilen erfasst wurden ist keine Änderung mehr erlaubt.
        WHSGoodDataMgt_LC.TransferHeaderCheckLinesExist(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Transfer Header", OnAfterInitRecord, '', false, false)]
    local procedure OnAfterInitRecord_FN(var TransferHeader: Record "Transfer Header")
    var
        TransferHeaderFunctions_LC: Codeunit "BET FN Transfer Header Funcs";
    begin
        // [cronus-object-functions] FN Felder füllen bei InitRecord().
        TransferHeaderFunctions_LC.FillFNFieldsOnInitRecord(TransferHeader);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Transfer Header", OnBeforeVerifyNoOutboundWhseHandlingOnLocation, '', false, false)]
    local procedure OnBeforeVerifyNoOutboundWhseHandlingOnLocation(var IsHandled: Boolean)
    var
        TransferHeaderFunctions_LC: Codeunit "BET FN Transfer Header Funcs";
    begin
        if TransferHeaderFunctions_LC.AllowDirectTransferWithFN() then
            IsHandled := true;
    end;

    [EventSubscriber(ObjectType::Table, Database::"Transfer Header", OnBeforeVerifyNoInboundWhseHandlingOnLocation, '', false, false)]
    local procedure OnBeforeVerifyNoInboundWhseHandlingOnLocation(var IsHandled: Boolean)
    var
        TransferHeaderFunctions_LC: Codeunit "BET FN Transfer Header Funcs";
    begin
        if TransferHeaderFunctions_LC.AllowDirectTransferWithFN() then
            IsHandled := true;
    end;

    [EventSubscriber(ObjectType::Table, Database::"Transfer Header", OnUpdateTransLines, '', false, false)]
    local procedure OnUpdateTransLines_FN(var TransferLine: Record "Transfer Line"; TransferHeader: Record "Transfer Header"; FieldID: Integer)
    var
        TransferHeaderFunctions_LC: Codeunit "BET FN Transfer Header Funcs";
    begin
        // [cronus-object-functions] Geschäftsbuchungsgruppe auf Zeilen aktualisieren.
        TransferHeaderFunctions_LC.UpdateGenBusPostingGroupInLines(TransferLine, TransferHeader, FieldID);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Transfer Header", OnBeforeShouldDeleteOneTransferOrder, '', false, false)]
    local procedure OnBeforeShouldDeleteOneTransferOrder(var TransferLine: Record "Transfer Line"; var ShouldDelete: Boolean; var IsHandled: Boolean)
    var
        TransferHeaderFunctions_LC: Codeunit "BET FN Transfer Header Funcs";
    begin
        // [cronus-object-functions] Check if transfer header should be deleted.
        TransferHeaderFunctions_LC.CheckIfShouldDeleteTransferOrder(TransferLine, ShouldDelete, IsHandled);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Transfer Header", OnDeleteOneTransferOrderOnBeforeTransHeaderDelete, '', false, false)]
    local procedure OnDeleteOneTransferOrderOnBeforeTransHeaderDelete(var TransferHeader: Record "Transfer Header"; var HideValidationDialog: Boolean)
    var
        BETFNPullBackMgt: Codeunit "BET FN Pull Back Mgt.";
        BETFNRestackingMgt: Codeunit "BET FN Restacking Mgt.";
    begin
        // [scancheck] [pmde] Finish Scan Check if Transfer Header was created from a Pull Back Scan Request
        BETFNPullBackMgt.FinishTransferScan(TransferHeader);

        // [scancheck] [pmde] Finish Scan Check if Transfer Header was created from a Restacking Scan Request
        BETFNRestackingMgt.FinishScan(TransferHeader);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Transfer Header", OnBeforeDeleteTransferLines, '', false, false)]
    local procedure "Transfer Header_OnBeforeDeleteTransferLines"(var Sender: Record "Transfer Header"; var IsHandled: Boolean; var TransferHeader: Record "Transfer Header")
    var
        BETFNRejTransferOrderMgt: Codeunit "BET FN Rej. Transfer Order Mgt";
    begin
        // [Item-request] Reject Item Request if Transfer Header was created from an Item Request
        BETFNRejTransferOrderMgt.RejectItemRequestOnDeleteTransferHeader(TransferHeader);
    end;

}

