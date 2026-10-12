using Microsoft.Foundation.Attachment;

/// <summary>
/// Codeunit contains event subscribers for table 7316 "Warehouse Receipt Header".
/// Modules: [cronus-object-functions] [edi] [advice] [warehouse-receipt]
/// </summary>

codeunit 5407785 "BET FN T7316WarehouseRcptHdrEH"
{
    Access = Public;

    [EventSubscriber(ObjectType::Table, Database::"Warehouse Receipt Header", OnAfterValidateEvent, "Location Code", false, false)]
    local procedure WarehouseReceiptHeader_OnAfterValidateEvent_LocationCode(var Rec: Record "Warehouse Receipt Header"; var xRec: Record "Warehouse Receipt Header")
    var
        AdviceMgt_LC: Codeunit "BET FN Advice Mgt";
    begin
        // [advice]
        AdviceMgt_LC.SetCreateAdviceFlagOnValidate(Rec, xRec);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Document Attachment Mgmt", OnAfterGetRefTable, '', false, false)]
    local procedure DocumentAttachmentMgmt_OnAfterGetRefTable(var RecRef: RecordRef; DocumentAttachment: Record "Document Attachment")
    var
        WarehouseReceiptHeader: Record "Warehouse Receipt Header";
    begin
        if DocumentAttachment."Table ID" <> Database::"Warehouse Receipt Header" then
            exit;

        WarehouseReceiptHeader.Get(DocumentAttachment."No.");
        RecRef.GetTable(WarehouseReceiptHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Document Attachment Mgmt", OnAfterTableHasNumberFieldPrimaryKey, '', false, false)]
    local procedure DocumentAttachmentMgmt_OnAfterTableHasNumberFieldPrimaryKey(TableNo: Integer; var Result: Boolean; var FieldNo: Integer)
    var
        WarehouseReceiptHeader: Record "Warehouse Receipt Header";
    begin
        if TableNo <> Database::"Warehouse Receipt Header" then
            exit;

        Result := true;
        FieldNo := WarehouseReceiptHeader.FieldNo("No.");
    end;
}

