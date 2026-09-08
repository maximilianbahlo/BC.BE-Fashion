/// <summary>
/// Codeunit contains event subscribers for table 121 "Purch. Rcpt. Line".
/// Modules: [cronus-object-functions] [component-providing]
/// </summary>
codeunit 5407847 "BET FN T121PurchRcptLineEH"
{
    Access = Public;

    [EventSubscriber(ObjectType::Table, Database::"Purch. Rcpt. Line", OnAfterInsertInvLineFromRcptLine, '', false, false)]
    local procedure PurchRcptLine_OnAfterInsertInvLineFromRcptLine(var PurchLine: Record "Purchase Line")
    var
        ProductionMgt_LC: Codeunit "BET FN Purchase Component Mgt";
    begin
        // [component-providing]
        ProductionMgt_LC.UpdatePurchLineComponentCost(PurchLine);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purch. Rcpt. Line", OnInsertInvLineFromRcptLineOnBeforeCheckPurchLineReceiptNo, '', false, false)]
    local procedure PurchRcptLine_OnInsertInvLineFromRcptLineOnBeforeCheckPurchLineReceiptNo(var PurchRcptLine: Record "Purch. Rcpt. Line"; var PurchLine: Record "Purchase Line"; var TempPurchLine: Record "Purchase Line"; var NextLineNo: Integer; var IsHandled: Boolean)
    var
        PurchRcptLineFunctions_LC: Codeunit "BET FN Purchase Rcpt Ln Funcs";
    begin
        // [cronus-object-functions] Insert description line with order no. and warehouse receipt no.
        PurchRcptLineFunctions_LC.InsertDescLineForSourceDocsWithTemp(PurchRcptLine, PurchLine, TempPurchLine, NextLineNo, IsHandled);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purch. Rcpt. Line", OnBeforeInsertInvLineFromRcptLine, '', false, false)]
    local procedure PurchRcptLine_OnBeforeInsertInvLineFromRcptLine(var PurchRcptLine: Record "Purch. Rcpt. Line"; var PurchLine: Record "Purchase Line"; PurchOrderLine: Record "Purchase Line"; var IsHandled: Boolean)
    var
        PurchRcptLineFunctions_LC: Codeunit "BET FN Purchase Rcpt Ln Funcs";
    begin
        // [cronus-object-functions] Use direct unit cost and line discount from pst. whse receipt instead of purch. order.
        PurchRcptLineFunctions_LC.CalcDirectUnitCostAndLineDiscount(PurchRcptLine, PurchLine, PurchOrderLine);

        // [cronus-object-functions] Validate only quantity that is not in another invoice.
        PurchRcptLineFunctions_LC.CheckIfInsertPurchLine(PurchRcptLine, PurchLine, IsHandled);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purch. Rcpt. Line", OnAfterCopyFromPurchRcptLine, '', false, false)]
    local procedure PurchRcptLine_OnAfterCopyFromPurchRcptLine(var PurchaseLine: Record "Purchase Line")
    var
        PurchRcptLineFunctions_LC: Codeunit "BET FN Purchase Rcpt Ln Funcs";
    begin
        // [cronus-object-functions] Copy status from header to new line.
        PurchRcptLineFunctions_LC.SetStatusFromHeader(PurchaseLine);
    end;


    [EventSubscriber(ObjectType::Table, Database::"Purch. Rcpt. Line", OnInsertInvLineFromRcptLineOnBeforeValidateQuantity, '', false, false)]
    local procedure PurchRcptLine_OnInsertInvLineFromRcptLineOnBeforeValidateQuantity(PurchRcptLine: Record "Purch. Rcpt. Line"; var PurchaseLine: Record "Purchase Line"; var IsHandled: Boolean)
    var
        PurchRcptLineFunctions_LC: Codeunit "BET FN Purchase Rcpt Ln Funcs";
    begin
        // [cronus-object-functions] Validate only quantity that is not in another invoice.
        PurchRcptLineFunctions_LC.SetPurchLineQty(PurchRcptLine, PurchaseLine, IsHandled);
    end;

}

