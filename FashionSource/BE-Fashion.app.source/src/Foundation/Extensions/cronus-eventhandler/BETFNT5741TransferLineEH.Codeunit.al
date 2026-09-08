/// <summary>
/// Codeunit contains event subscribers for table 5741 "Transfer Line".
/// Modules: [cronus-object-functions] [innercompany]
/// </summary>
codeunit 5407872 "BET FN T5741TransferLineEH"
{
    Access = Public;

    [EventSubscriber(ObjectType::Table, Database::"Transfer Line", OnAfterGetTransHeader, '', false, false)]
    local procedure TransferLine_OnAfterGetTransHeader(var TransferLine: Record "Transfer Line"; TransferHeader: Record "Transfer Header")
    var
        InnercompanyPostigMgt_LC: Codeunit "BET FN Innercompany Post Mgt";
        TransferLineFunctions_LC: Codeunit "BET FN Transfer Line Functions";
    begin
        // [cronus-object-functions] Fill "Gen. Bus. Posting Group".
        TransferLineFunctions_LC.FillGenBusPostGroupOnTransLine(TransferLine, TransferHeader);

        // [innercompany] Set "Is Innercompany Posting" flag.
        InnercompanyPostigMgt_LC.SetIsInnerCompanyPostingOnTransferLine(TransferLine, TransferLine."Transfer-from Code");
        InnercompanyPostigMgt_LC.SetIsInnerCompanyPostingOnTransferLine(TransferLine, TransferLine."Transfer-to Code");
    end;

    [EventSubscriber(ObjectType::Table, Database::"Transfer Line", OnValidateItemNoOnAfterInitLine, '', false, false)]
    local procedure TransferLine_OnValidateItemNoOnAfterInitLine(var TransferLine: Record "Transfer Line"; TempTransferLine: Record "Transfer Line" temporary)
    var
        TransferLineFunctions_LC: Codeunit "BET FN Transfer Line Functions";
    begin
        // [cronus-object-functions] Fill item no. 2 on transfer line.
        TransferLineFunctions_LC.FillItemNo2(TransferLine, TempTransferLine);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Transfer Line", OnAfterValidateEvent, "Item No.", false, false)]
    local procedure TransferLine_OnAfterValidateEvent_ItemNo(var Rec: Record "Transfer Line"; var xRec: Record "Transfer Line"; CurrFieldNo: Integer)
    var
        TransferLineFunctions_LC: Codeunit "BET FN Transfer Line Functions";
        BETFNICTransferOrder: Codeunit "BET FN IC Transfer Order";
    begin
        // [cronus-object-functions]
        TransferLineFunctions_LC.OnAfterValidateItemNo_FN(Rec, xRec, CurrFieldNo);

        // [intercompany] Consignment items are not allowed.
        BETFNICTransferOrder.CheckForConsignmentItemOnTransferLine(Rec, xRec, CurrFieldNo);


        TransferLineFunctions_LC.SetLineInvPostGroupShadow(Rec);
    end;


    [EventSubscriber(ObjectType::Table, Database::"Transfer Line", OnBeforeValidateEvent, "Variant Code", false, false)]
    local procedure TransferLine_OnBeforeValidateEvent_VariantCode(var Rec: Record "Transfer Line"; var xRec: Record "Transfer Line")
    var
        BETFNDocumentLinesCheck: Codeunit "BET FN Document Lines Check";
    begin
        // [fn core] Checks if the document line is allowed to modify the variant releated fields (variant, colour, size run, size).
        BETFNDocumentLinesCheck.CheckModifyVariantReleatedFieldsAllowed(Database::"Transfer Line", xRec, Rec, Rec.FieldNo("Variant Code"));
    end;

    [EventSubscriber(ObjectType::Table, Database::"Transfer Line", OnAfterValidateEvent, "Variant Code", false, false)]
    local procedure TransferLine_OnAfterValidateEvent_VariantCode(var Rec: Record "Transfer Line"; var xRec: Record "Transfer Line")
    var
        TransferLineFunctions_LC: Codeunit "BET FN Transfer Line Functions";
    begin
        // [cronus-object-functions]
        TransferLineFunctions_LC.OnAfterValidateVariantCode_FN(Rec, xRec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Transfer Line", OnAfterValidateEvent, "In-Transit Code", false, false)]
    local procedure TransferLine_OnAfterValidateEvent_InTransitCode(var Rec: Record "Transfer Line")
    var
        TransferLineFunctions_LC: Codeunit "BET FN Transfer Line Functions";
    begin
        // [cronus-object-functions]
        TransferLineFunctions_LC.OnAfterValidateInTransitCode_FN(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Transfer Line", OnAfterValidateEvent, "Transfer-from Code", false, false)]
    local procedure TransferLine_OnAfterValidateEvent_TransferFromCode(var Rec: Record "Transfer Line")
    var
        TransferLineFunctions_LC: Codeunit "BET FN Transfer Line Functions";
    begin
        // [cronus-object-functions]
        TransferLineFunctions_LC.OnAfterValidateTransferFromCode_FN(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Transfer Line", OnAfterValidateEvent, "Transfer-to Code", false, false)]
    local procedure TransferLine_OnAfterValidateEvent_TransferToCode(var Rec: Record "Transfer Line")
    var
        TransferLineFunctions_LC: Codeunit "BET FN Transfer Line Functions";
    begin
        // [cronus-object-functions]
        TransferLineFunctions_LC.OnAfterValidateTransferToCode_FN(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Transfer Line", OnAfterValidateEvent, "Transfer-from Bin Code", false, false)]
    local procedure TransferLine_OnAfterValidateEvent_TransferFromBinCode(var Rec: Record "Transfer Line"; var xRec: Record "Transfer Line")
    var
        TransferLineFunctions_LC: Codeunit "BET FN Transfer Line Functions";
    begin
        // [cronus-object-functions]
        TransferLineFunctions_LC.OnAfterValidateTransferFromBinCode_FN(Rec, xRec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Transfer Line", OnAfterValidateEvent, "Transfer-To Bin Code", false, false)]
    local procedure TransferLine_OnAfterValidateEvent_TransferToBinCode(var Rec: Record "Transfer Line"; var xRec: Record "Transfer Line")
    var
        TransferLineFunctions_LC: Codeunit "BET FN Transfer Line Functions";
    begin
        // [cronus-object-functions]
        TransferLineFunctions_LC.OnAfterValidateTransferToBinCode_FN(Rec, xRec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Transfer Line", OnAfterValidateEvent, "Unit of Measure Code", false, false)]
    local procedure TransferLine_OnAfterValidateEvent_UnitOfMeasureCode(var Rec: Record "Transfer Line"; var xRec: Record "Transfer Line")
    var
        TransferLineFunctions_LC: Codeunit "BET FN Transfer Line Functions";
    begin
        // [cronus-object-functions]
        TransferLineFunctions_LC.OnAfterValidateVariantCode_FN(Rec, xRec);

        // // [cronus-object-functions] Get Gross Sales Price for Location. - currently in Variant Code OnValidate()
        // TransferLineFunctions_LC.CalcGrossSalesPriceForUnitOfMeasureCode(Rec, xRec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Transfer Line", OnBeforeCheckWarehouse, '', false, false)]
    local procedure TransferLine_OnBeforeCheckWarehouse(TransferLine: Record "Transfer Line"; Location: Record Location; Receive: Boolean; var IsHandled: Boolean)
    var
        BETFNICTransferOrder: Codeunit "BET FN IC Transfer Order";
    begin
        if IsHandled then
            exit;

        // [intercompany] no message on direct transfer. Posting always without Warehouse Receipt
        BETFNICTransferOrder.CheckWarehouse(TransferLine, Location, Receive, IsHandled);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Transfer Line", OnBeforeUpdateWithWarehouseShipReceive, '', false, false)]
    local procedure TransferLine_OnBeforeUpdateWithWarehouseShipReceive(var TransferLine: Record "Transfer Line"; var IsHandled: Boolean)
    var
        BETFNICTransferOrder: Codeunit "BET FN IC Transfer Order";
    begin
        if IsHandled then
            exit;

        // [intercompany] Update Qty. to Receive = 0 only if not Direct Transfer
        BETFNICTransferOrder.UpdateWithWarehouseShipReceive(TransferLine, IsHandled);
    end;
}

