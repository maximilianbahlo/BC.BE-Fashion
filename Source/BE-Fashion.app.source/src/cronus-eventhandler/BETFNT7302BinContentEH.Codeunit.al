/// <summary>
/// Codeunit contains event subscribers for table 7302 "Bin Content".
/// Modules: [cronus-object-functions] [general-whs]
/// </summary>
codeunit 5407787 "BET FN T7302BinContentEH"
{
    [EventSubscriber(ObjectType::Table, Database::"Bin Content", "OnBeforeGetWhseLocation", '', false, false)]
    local procedure OnBeforeGetWhseLocation(LocationCode: Code[10]; ZoneCode: Code[10]; var IsHandled: Boolean)
    var
        WMSManagementFunctions_LC: Codeunit "BET FN WMS Mgt Functions";
    begin
        // [cronus-object-functions]
        WMSManagementFunctions_LC.CheckWhseEmployee_FN(IsHandled);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Bin Content", "OnBeforeInsertEvent", '', false, false)]
    local procedure OnBeforeInsert(var Rec: Record "Bin Content"; RunTrigger: Boolean)
    var
        BinContentFunctions_LC: Codeunit "BET FN Bin Content Functions";
        WHSGoodDataMgt_LC: Codeunit "BET FN Whse Good Data Mgt";
    begin
        // [general-whs]
        WHSGoodDataMgt_LC.VerifyFashionAttributesBinContent_FN(Rec, Rec.FieldNo("Variant Code"));

        // [cronus-object-functions]
        BinContentFunctions_LC.SetRegisteringDate(Rec, RunTrigger);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Bin Content", "OnBeforeDeleteEvent", '', false, false)]
    local procedure OnBeforeDelete(var Rec: Record "Bin Content"; RunTrigger: Boolean)
    var
        WHSGoodDataMgt_LC: Codeunit "BET FN Whse Good Data Mgt";
    begin
        if RunTrigger then
            // [general-whs] Check if deletion is allowed.
            WHSGoodDataMgt_LC.DeleteTriggerBin(Rec, false);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Bin Content", "OnBeforeRenameEvent", '', false, false)]
    local procedure OnBeforeRename(var Rec: Record "Bin Content"; var xRec: Record "Bin Content"; RunTrigger: Boolean)
    var
        BinContentFunctions_LC: Codeunit "BET FN Bin Content Functions";
    begin
        // [cronus-object-functions] Forbid rename.
        BinContentFunctions_LC.ForbidRename(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Bin Content", "OnAfterValidateEvent", 'Variant Code', false, false)]
    local procedure OnAfterValidateVariantCode(var Rec: Record "Bin Content"; var xRec: Record "Bin Content"; CurrFieldNo: Integer)
    var
        WHSGoodDataMgt_LC: Codeunit "BET FN Whse Good Data Mgt";
    begin
        // [cronus-object-functions]
        WHSGoodDataMgt_LC.VerifyFashionAttributesBinContent_FN(Rec, Rec.FieldNo(Rec."Variant Code"));
    end;

    [EventSubscriber(ObjectType::Table, Database::"Bin Content", "OnAfterValidateEvent", 'Zone Code', false, false)]
    local procedure OnAfterValidateZoneCode(var Rec: Record "Bin Content"; xRec: Record "Bin Content"; CurrFieldNo: Integer)
    var
        BinContentFunctions_LC: Codeunit "BET FN Bin Content Functions";
    begin
        // [cronus-object-functions] Set Fixed flag on Rec.
        BinContentFunctions_LC.SetBinCodeFixed(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Bin Content", "OnBeforeCheckManualChange", '', false, false)]
    local procedure OnBeforeCheckManualChange_FN(var BinContent: Record "Bin Content"; xBinContent: Record "Bin Content"; CaptionField: Text[80]; var IsHandled: Boolean)
    var
        BinContentFunctions_LC: Codeunit "BET FN Bin Content Functions";
    begin
        // [cronus-object-functions] Disable CheckManualChange().
        BinContentFunctions_LC.OnBeforeCheckManualChange_FN(CaptionField, IsHandled);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Bin Content", "OnValidateItemNoOnAfterValidateUoMCode", '', false, false)]
    local procedure OnValidateItemNoOnAfterValidateUoMCode(var BinContent: Record "Bin Content"; Item: Record Item)
    var
        BinContentFunctions_LC: Codeunit "BET FN Bin Content Functions";
    begin
        // [cronus-object-functions] Fill FN Fields on BinContent from Item.
        BinContentFunctions_LC.FillFNFieldsOnBinContentFromItem(BinContent, Item);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Bin Content", "OnValidateItemNoOnBeforeValidateVariantCode", '', false, false)]
    local procedure OnValidateItemNoOnBeforeValidateVariantCode(var BinContent: Record "Bin Content"; var IsHandled: Boolean)
    var
        BinContentFunctions_LC: Codeunit "BET FN Bin Content Functions";
    begin
        // [cronus-object-functions]
        BinContentFunctions_LC.ValidateVariantCode(BinContent, IsHandled);
    end;
}

