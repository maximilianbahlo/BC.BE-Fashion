codeunit 5407872 T_5741_TransferLine_EH
{
    // beterna CLI 18.06.19 Objekt angelegt
    // beterna KWE 22.08.2019 - "OnAfterGetTransHeader" angelegt


    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Table, Database::"Transfer Line", 'OnAfterGetTransHeader', '', false, false)]
    local procedure OnAfterGetTransHeader(var TransferLine: Record "Transfer Line"; TransferHeader: Record "Transfer Header")
    var
        TransferLineFunctions_LC: Codeunit "Transfer Line Functions";
    begin
        // beterna KWE 22.08.2019
        TransferLineFunctions_LC.OnAfterGetTransHeader_FN(TransferLine, TransferHeader);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Transfer Line", 'OnValidateItemNoOnAfterInitLine', '', false, false)]
    local procedure OnValidateItemNoOnAfterInitLine(var TransferLine: Record "Transfer Line"; TempTransferLine: Record "Transfer Line" temporary)
    var
        TransferLineFunctions_LC: Codeunit "Transfer Line Functions";
    begin
        // beterna KWE 02.01.2020
        TransferLineFunctions_LC.OnValidateItemNoOnAfterInitLine_FN(TransferLine, TempTransferLine);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Transfer Line", 'OnAfterValidateEvent', 'Item No.', false, false)]
    local procedure OnAfterValidateItemNo(var Rec: Record "Transfer Line"; var xRec: Record "Transfer Line"; CurrFieldNo: Integer)
    var
        TransferLineFunctions_LC: Codeunit "Transfer Line Functions";
    begin
        // beterna KWE 02.01.2020
        TransferLineFunctions_LC.OnAfterValidateItemNo_FN(Rec, xRec, CurrFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Transfer Line", 'OnAfterValidateEvent', 'Variant Code', false, false)]
    local procedure OnAfterValidateVariantCode(var Rec: Record "Transfer Line"; var xRec: Record "Transfer Line")
    var
        TransferLineFunctions_LC: Codeunit "Transfer Line Functions";
    begin
        // beterna KWE 02.01.2020
        TransferLineFunctions_LC.OnAfterValidateVariantCode_FN(Rec, xRec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Transfer Line", 'OnAfterValidateEvent', 'In-Transit Code', false, false)]
    local procedure OnAfterValidateInTransitCode(var Rec: Record "Transfer Line")
    var
        TransferLineFunctions_LC: Codeunit "Transfer Line Functions";
    begin
        // beterna KWE 02.01.2020
        TransferLineFunctions_LC.OnAfterValidateInTransitCode_FN(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Transfer Line", 'OnAfterValidateEvent', 'Transfer-from Code', false, false)]
    local procedure OnAfterValidateTransferFromCode(var Rec: Record "Transfer Line")
    var
        TransferLineFunctions_LC: Codeunit "Transfer Line Functions";
    begin
        // beterna KWE 02.01.2020
        TransferLineFunctions_LC.OnAfterValidateTransferFromCode_FN(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Transfer Line", 'OnAfterValidateEvent', 'Transfer-to Code', false, false)]
    local procedure OnAfterValidateTransferToCode(var Rec: Record "Transfer Line")
    var
        TransferLineFunctions_LC: Codeunit "Transfer Line Functions";
    begin
        // beterna KWE 02.01.2020
        TransferLineFunctions_LC.OnAfterValidateTransferToCode_FN(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Transfer Line", 'OnAfterValidateEvent', 'Transfer-from Bin Code', false, false)]
    local procedure OnAfterValidateTransferFromBinCode(var Rec: Record "Transfer Line"; var xRec: Record "Transfer Line")
    var
        TransferLineFunctions_LC: Codeunit "Transfer Line Functions";
    begin
        // beterna KWE 02.01.2020
        TransferLineFunctions_LC.OnAfterValidateTransferFromBinCode_FN(Rec, xRec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Transfer Line", 'OnAfterValidateEvent', 'Transfer-to Bin Code', false, false)]
    local procedure OnAfterValidateTransferToBinCode(var Rec: Record "Transfer Line"; var xRec: Record "Transfer Line")
    var
        TransferLineFunctions_LC: Codeunit "Transfer Line Functions";
    begin
        // beterna KWE 03.01.2020
        TransferLineFunctions_LC.OnAfterValidateTransferToBinCode_FN(Rec, xRec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Transfer Line", 'OnAfterCreateDimTableIDs', '', false, false)]
    local procedure OnAfterCreateDimTableIDs_FN(var TransferLine: Record "Transfer Line"; FieldNo: Integer; var TableID: array[10] of Integer; var No: array[10] of Code[20])
    var
        DimensionMgtFunctions_LC: Codeunit "Dimension Mgt. Functions";
    begin
        // Create FN dimensions
        DimensionMgtFunctions_LC.CreateTransferLineDim(TransferLine, FieldNo, TableID, No);
    end;
}

