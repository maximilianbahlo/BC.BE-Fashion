/// <summary>
/// Codeunit contains event subscribers for table 121 "Purch. Rcpt. Line".
/// Modules: [cronus-object-functions] [component-providing]
/// </summary>
codeunit 5407847 "BET FN T121PurchRcptLineEH"
{
    Access = Public;

    [EventSubscriber(ObjectType::Table, Database::"Purch. Rcpt. Line", OnAfterInsertInvLineFromRcptLine, '', false, false)]
    local procedure OnAfterInsertInvLineFromRcptLine_FN(var PurchLine: Record "Purchase Line")
    var
        ProductionMgt_LC: Codeunit "BET FN Purchase Component Mgt";
    begin
        // [component-providing]
        ProductionMgt_LC.UpdatePurchLineComponentCost(PurchLine);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purch. Rcpt. Line", OnBeforeValidateEvent, "Vendor Item No.", false, false)]
    local procedure OnBeforeValidateVendorItemNo(var Rec: Record "Purch. Rcpt. Line"; var xRec: Record "Purch. Rcpt. Line"; CurrFieldNo: Integer)
    var
        PurchRcptLineFunctions_LC: Codeunit "BET FN Purchase Rcpt Ln Funcs";
    begin
        // [cronus-object-functions]
#pragma warning disable AL0432
        PurchRcptLineFunctions_LC.SetVendorItemNoToUppercase(Rec, xRec, CurrFieldNo);
#pragma warning restore AL0432
    end;

    [Obsolete('#230016 Pending removal - procedure will be replaced by new procedure OnInsertInvLineFromRcptLineOnBeforeCheckPurchLineReceiptNo_FN.')]
    [EventSubscriber(ObjectType::Table, Database::"Purch. Rcpt. Line", OnBeforeInsertInvLineFromRcptLineBeforeInsertTextLine, '', false, false)]
    local procedure OnBeforeInsertInvLineFromRcptLineBeforeInsertTextLine_FN(var PurchRcptLine: Record "Purch. Rcpt. Line"; var PurchLine: Record "Purchase Line"; var NextLineNo: Integer; var Handled: Boolean)
    var
        PurchRcptLineFunctions_LC: Codeunit "BET FN Purchase Rcpt Ln Funcs";
    begin
        // [cronus-object-functions] Insert description line with order no. and warehouse receipt no.
        // PurchRcptLineFunctions_LC.InsertDescLineForSourceDocs(PurchRcptLine, PurchLine, NextLineNo, Handled)
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purch. Rcpt. Line", OnInsertInvLineFromRcptLineOnBeforeCheckPurchLineReceiptNo, '', false, false)]
    local procedure OnInsertInvLineFromRcptLineOnBeforeCheckPurchLineReceiptNo_FN(var PurchRcptLine: Record "Purch. Rcpt. Line"; var PurchLine: Record "Purchase Line"; var TempPurchLine: Record "Purchase Line"; var NextLineNo: Integer; var IsHandled: Boolean)
    var
        PurchRcptLineFunctions_LC: Codeunit "BET FN Purchase Rcpt Ln Funcs";
    begin
        // [cronus-object-functions] Insert description line with order no. and warehouse receipt no.
        PurchRcptLineFunctions_LC.InsertDescLineForSourceDocs(PurchRcptLine, PurchLine, NextLineNo, IsHandled)
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purch. Rcpt. Line", OnBeforeInsertInvLineFromRcptLine, '', false, false)]
    local procedure OnBeforeInsertInvLineFromRcptLine_FN(var PurchRcptLine: Record "Purch. Rcpt. Line"; var PurchLine: Record "Purchase Line"; PurchOrderLine: Record "Purchase Line"; var IsHandled: Boolean)
    var
        PurchRcptLineFunctions_LC: Codeunit "BET FN Purchase Rcpt Ln Funcs";
    begin
        // [cronus-object-functions] Use direct unit cost and line discount from pst. whse receipt instead of purch. order.
        PurchRcptLineFunctions_LC.CalcDirectUnitCostAndLineDiscount(PurchRcptLine, PurchLine, PurchOrderLine);

        // [cronus-object-functions] Validate only quantity that is not in another invoice.
        PurchRcptLineFunctions_LC.CheckIfInsertPurchLine(PurchRcptLine, PurchLine, IsHandled);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purch. Rcpt. Line", OnAfterCopyFromPurchRcptLine, '', false, false)]
    local procedure OnAfterCopyFromPurchRcptLine_FN(var PurchaseLine: Record "Purchase Line"; PurchRcptLine: Record "Purch. Rcpt. Line")
    var
        PurchRcptLineFunctions_LC: Codeunit "BET FN Purchase Rcpt Ln Funcs";
    begin
        // [cronus-object-functions] Copy status from header to new line.
        PurchRcptLineFunctions_LC.SetStatusFromHeader(PurchaseLine);
    end;


    [EventSubscriber(ObjectType::Table, Database::"Purch. Rcpt. Line", OnInsertInvLineFromRcptLineOnBeforeValidateQuantity, '', false, false)]
    local procedure OnBeforeValidatePurchaseLineQuantity_FN(PurchRcptLine: Record "Purch. Rcpt. Line"; var PurchaseLine: Record "Purchase Line"; var IsHandled: Boolean)
    var
        PurchRcptLineFunctions_LC: Codeunit "BET FN Purchase Rcpt Ln Funcs";
    begin
        // [cronus-object-functions] Validate only quantity that is not in another invoice.
        PurchRcptLineFunctions_LC.SetPurchLineQty(PurchRcptLine, PurchaseLine, IsHandled);
    end;

}

