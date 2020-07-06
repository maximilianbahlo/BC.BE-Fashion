codeunit 5407787 T_7302_BinContent_EH
{
    // beterna CLI 21.03.19 Objekt erstellt, FN-Code aus TAB7302 in COD5079433 ausgelagert
    // beterna CLI 15.05.19 Subscriber auf Standard-Event aus zukünftigem Release umgestellt
    // beterna KWE 26.08.2019 - "OnBeforeInsert", "OnBeforeDelete", "OnBeforeRename", "OnAfterValidateVariantCode",
    //                          "OnAfterValidateZoneCode", "OnBeforeCheckManualChange_FN", "OnValidateItemNoOnAfterValidateUoMCode_FN",
    //                          "OnValidateItemNoOnBeforeValidateVariantCode_FN" angelegt
    // beterna KWE 06.01.2020 - Events angepasst


    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Table, Database::"Bin Content", 'OnBeforeGetWhseLocation', '', false, false)]
    local procedure OnBeforeGetWhseLocation(LocationCode: Code[10]; ZoneCode: Code[10]; var IsHandled: Boolean)
    var
        WMSManagementFunctions_LC: Codeunit "WMS Management Functions";
    begin
        // beterna CLI 15.05.19
        WMSManagementFunctions_LC.CheckWhseEmployee_FN(IsHandled);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Bin Content", 'OnBeforeInsertEvent', '', false, false)]
    local procedure OnBeforeInsert(var Rec: Record "Bin Content"; RunTrigger: Boolean)
    var
        BinContentFunctions_LC: Codeunit "Bin Content Functions";
    begin
        // beterna KWE 26.08.2019
        // if RunTrigger then  // beterna THK 11.05.20 auskommentiert
        BinContentFunctions_LC.OnBeforeInsert_FN(Rec,RunTrigger);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Bin Content", 'OnBeforeDeleteEvent', '', false, false)]
    local procedure OnBeforeDelete(var Rec: Record "Bin Content"; RunTrigger: Boolean)
    var
        BinContentFunctions_LC: Codeunit "Bin Content Functions";
    begin
        // beterna KWE 26.08.2019
        if RunTrigger then
            BinContentFunctions_LC.OnBeforeDelete_FN(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Bin Content", 'OnBeforeRenameEvent', '', false, false)]
    local procedure OnBeforeRename(var Rec: Record "Bin Content"; var xRec: Record "Bin Content"; RunTrigger: Boolean)
    var
        BinContentFunctions_LC: Codeunit "Bin Content Functions";
    begin
        // beterna KWE 26.08.2019
        BinContentFunctions_LC.OnBeforeRename_FN(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Bin Content", 'OnAfterValidateEvent', 'Variant Code', false, false)]
    local procedure OnAfterValidateVariantCode(var Rec: Record "Bin Content"; var xRec: Record "Bin Content"; CurrFieldNo: Integer)
    var
        BinContentFunctions_LC: Codeunit "Bin Content Functions";
    begin
        // beterna KWE 26.08.2019
        BinContentFunctions_LC.OnAfterValidateVariantCode_FN(Rec, xRec, CurrFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Bin Content", 'OnAfterValidateEvent', 'Zone Code', false, false)]
    local procedure OnAfterValidateZoneCode(var Rec: Record "Bin Content"; xRec: Record "Bin Content"; CurrFieldNo: Integer)
    var
        BinContentFunctions_LC: Codeunit "Bin Content Functions";
    begin
        // beterna KWE 26.08.2019
        BinContentFunctions_LC.OnAfterValidateZoneCode_FN(Rec, xRec, CurrFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Bin Content", 'OnBeforeCheckManualChange', '', false, false)]
    local procedure OnBeforeCheckManualChange_FN(var BinContent: Record "Bin Content"; xBinContent: Record "Bin Content"; CaptionField: Text[80]; var IsHandled: Boolean)
    var
        BinContentFunctions_LC: Codeunit "Bin Content Functions";
    begin
        // beterna KWE 26.08.2019
        BinContentFunctions_LC.OnBeforeCheckManualChange_FN(CaptionField, IsHandled);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Bin Content", 'OnValidateItemNoOnAfterValidateUoMCode', '', false, false)]
    local procedure OnValidateItemNoOnAfterValidateUoMCode(var BinContent: Record "Bin Content"; Item: Record Item)
    var
        BinContentFunctions_LC: Codeunit "Bin Content Functions";
    begin
        // beterna KWE 26.08.2019
        BinContentFunctions_LC.OnValidateItemNoOnAfterValidateUoMCode_FN(BinContent, Item);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Bin Content", 'OnValidateItemNoOnBeforeValidateVariantCode', '', false, false)]
    local procedure OnValidateItemNoOnBeforeValidateVariantCode(var BinContent: Record "Bin Content"; var IsHandled: Boolean)
    var
        BinContentFunctions_LC: Codeunit "Bin Content Functions";
    begin
        // beterna KWE 26.08.2019
        BinContentFunctions_LC.OnValidateItemNoOnBeforeValidateVariantCode_FN(BinContent, IsHandled);
    end;
}

