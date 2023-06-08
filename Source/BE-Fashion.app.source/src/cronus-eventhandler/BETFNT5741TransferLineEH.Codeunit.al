/// <summary>
/// Codeunit contains event subscribers for table 5741 "Transfer Line".
/// Modules: [cronus-object-functions] [innercompany]
/// </summary>
codeunit 5407872 "BET FN T5741TransferLineEH"
{
    [EventSubscriber(ObjectType::Table, Database::"Transfer Line", "OnAfterGetTransHeader", '', false, false)]
    local procedure OnAfterGetTransHeader(var TransferLine: Record "Transfer Line"; TransferHeader: Record "Transfer Header")
    var
        TransferLineFunctions_LC: Codeunit "BET FN Transfer Line Functions";
        InnercompanyPostigMgt_LC: Codeunit "BET FN Innercompany Post Mgt";
    begin
        // [cronus-object-functions] Fill "Gen. Bus. Posting Group".
        TransferLineFunctions_LC.FillGenBusPostGroupOnTransLine(TransferLine, TransferHeader);

        // [innercompany] Set "Is Innercompany Posting" flag.
        InnercompanyPostigMgt_LC.SetIsInnerCompanyPostingOnTransferLine(TransferLine, TransferLine."Transfer-from Code");
        InnercompanyPostigMgt_LC.SetIsInnerCompanyPostingOnTransferLine(TransferLine, TransferLine."Transfer-to Code");
    end;

    [EventSubscriber(ObjectType::Table, Database::"Transfer Line", "OnValidateItemNoOnAfterInitLine", '', false, false)]
    local procedure OnValidateItemNoOnAfterInitLine(var TransferLine: Record "Transfer Line"; TempTransferLine: Record "Transfer Line" temporary)
    var
        TransferLineFunctions_LC: Codeunit "BET FN Transfer Line Functions";
    begin
        // [cronus-object-functions] Fill item no. 2 on transfer line.
        TransferLineFunctions_LC.FillItemNo2(TransferLine, TempTransferLine);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Transfer Line", "OnAfterValidateEvent", 'Item No.', false, false)]
    local procedure OnAfterValidateItemNo(var Rec: Record "Transfer Line"; var xRec: Record "Transfer Line"; CurrFieldNo: Integer)
    var
        TransferLineFunctions_LC: Codeunit "BET FN Transfer Line Functions";
    begin
        // [cronus-object-functions]
        TransferLineFunctions_LC.OnAfterValidateItemNo_FN(Rec, xRec, CurrFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Transfer Line", "OnAfterValidateEvent", 'Variant Code', false, false)]
    local procedure OnAfterValidateVariantCode(var Rec: Record "Transfer Line"; var xRec: Record "Transfer Line")
    var
        TransferLineFunctions_LC: Codeunit "BET FN Transfer Line Functions";
    begin
        // [cronus-object-functions]
        TransferLineFunctions_LC.OnAfterValidateVariantCode_FN(Rec, xRec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Transfer Line", "OnAfterValidateEvent", 'In-Transit Code', false, false)]
    local procedure OnAfterValidateInTransitCode(var Rec: Record "Transfer Line")
    var
        TransferLineFunctions_LC: Codeunit "BET FN Transfer Line Functions";
    begin
        // [cronus-object-functions]
        TransferLineFunctions_LC.OnAfterValidateInTransitCode_FN(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Transfer Line", "OnAfterValidateEvent", 'Transfer-from Code', false, false)]
    local procedure OnAfterValidateTransferFromCode(var Rec: Record "Transfer Line")
    var
        TransferLineFunctions_LC: Codeunit "BET FN Transfer Line Functions";
    begin
        // [cronus-object-functions]
        TransferLineFunctions_LC.OnAfterValidateTransferFromCode_FN(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Transfer Line", "OnAfterValidateEvent", 'Transfer-to Code', false, false)]
    local procedure OnAfterValidateTransferToCode(var Rec: Record "Transfer Line")
    var
        TransferLineFunctions_LC: Codeunit "BET FN Transfer Line Functions";
    begin
        // [cronus-object-functions]
        TransferLineFunctions_LC.OnAfterValidateTransferToCode_FN(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Transfer Line", "OnAfterValidateEvent", 'Transfer-from Bin Code', false, false)]
    local procedure OnAfterValidateTransferFromBinCode(var Rec: Record "Transfer Line"; var xRec: Record "Transfer Line")
    var
        TransferLineFunctions_LC: Codeunit "BET FN Transfer Line Functions";
    begin
        // [cronus-object-functions]
        TransferLineFunctions_LC.OnAfterValidateTransferFromBinCode_FN(Rec, xRec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Transfer Line", "OnAfterValidateEvent", 'Transfer-to Bin Code', false, false)]
    local procedure OnAfterValidateTransferToBinCode(var Rec: Record "Transfer Line"; var xRec: Record "Transfer Line")
    var
        TransferLineFunctions_LC: Codeunit "BET FN Transfer Line Functions";
    begin
        // [cronus-object-functions]
        TransferLineFunctions_LC.OnAfterValidateTransferToBinCode_FN(Rec, xRec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Transfer Line", "OnAfterCreateDimTableIDs", '', false, false)]
    local procedure OnAfterCreateDimTableIDs_FN(var TransferLine: Record "Transfer Line"; FieldNo: Integer; var TableID: array[10] of Integer; var No: array[10] of Code[20])
    var
        DimensionMgtFunctions_LC: Codeunit "BET FN Dimension Mgt Funcs";
    begin
        // [cronus-object-functions] Create FN dimensions.
        DimensionMgtFunctions_LC.CreateTransferLineDim(TransferLine, FieldNo, TableID, No);
    end;

}

