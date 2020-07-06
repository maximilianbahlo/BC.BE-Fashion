codeunit 5407847 T_121_PurchRcptLine
{
    // beterna MTH 25.07.18 KBS
    // beterna KWE 09.09.2019 "OnBeforeValidateVendorItemNo" angelegt


    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purch. Rcpt. Line", 'OnAfterInsertInvLineFromRcptLine', '', false, false)]
    local procedure OnAfterInsertInvLineFromRcptLine_FN(var PurchLine: Record "Purchase Line")
    var
        ProductionMgt_LC: Codeunit "Purchase Component Mgt.";
    begin
        // beterna MTH 25.07.18
        ProductionMgt_LC.UpdatePurchLineComponentCost(PurchLine);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purch. Rcpt. Line", 'OnBeforeValidateEvent', 'Vendor Item No.', false, false)]
    local procedure OnBeforeValidateVendorItemNo(var Rec: Record "Purch. Rcpt. Line"; var xRec: Record "Purch. Rcpt. Line"; CurrFieldNo: Integer)
    var
        PurchRcptLineFunctions_LC: Codeunit "Purch. Rcpt. Line Functions";
    begin
        // beterna KWE 09.09.2019
        PurchRcptLineFunctions_LC.OnBeforeValidateVendorItemNo_FN(Rec, xRec, CurrFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purch. Rcpt. Line", 'OnBeforeInsertInvLineFromRcptLineBeforeInsertTextLine', '', false, false)]
    local procedure OnBeforeInsertInvLineFromRcptLineBeforeInsertTextLine_FN(var PurchRcptLine: Record "Purch. Rcpt. Line"; var PurchLine: Record "Purchase Line"; var NextLineNo: Integer; var Handled: Boolean)
    var
        PurchRcptLineFunctions_LC: Codeunit "Purch. Rcpt. Line Functions";
    begin
        PurchRcptLineFunctions_LC.InsertDescLineForSourceDocs(PurchRcptLine, PurchLine, NextLineNo, Handled)
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purch. Rcpt. Line", 'OnBeforeInsertInvLineFromRcptLine', '', false, false)]
    local procedure OnBeforeInsertInvLineFromRcptLine_FN(var PurchRcptLine: Record "Purch. Rcpt. Line"; var PurchLine: Record "Purchase Line"; PurchOrderLine: Record "Purchase Line"; var IsHandled: Boolean)
    var
        PurchRcptLineFunctions_LC: Codeunit "Purch. Rcpt. Line Functions";
    begin
        // use direct unit cost and line discount from pst. whse receipt instead of purch. order
        PurchRcptLineFunctions_LC.CalcDirectUnitCostAndLineDiscount(PurchRcptLine, PurchLine, PurchOrderLine);

        // Validate only quantity that is not in another invoice
        PurchRcptLineFunctions_LC.CheckIfInsertPurchLine(PurchRcptLine, PurchLine, IsHandled);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purch. Rcpt. Line", 'OnAfterCopyFromPurchRcptLine', '', false, false)]
    local procedure OnAfterCopyFromPurchRcptLine_FN(var PurchaseLine: Record "Purchase Line"; PurchRcptLine: Record "Purch. Rcpt. Line")
    var
        PurchRcptLineFunctions_LC: Codeunit "Purch. Rcpt. Line Functions";
    begin
        // copy status from header to new line
        PurchRcptLineFunctions_LC.SetStatusFromHeader(PurchaseLine);
    end;


    [EventSubscriber(ObjectType::Table, Database::"Purch. Rcpt. Line", 'OnInsertInvLineFromRcptLineOnBeforeValidateQuantity', '', false, false)]
    local procedure OnBeforeValidatePurchaseLineQuantity_FN(PurchRcptLine: Record "Purch. Rcpt. Line"; var PurchaseLine: Record "Purchase Line"; var IsHandled: Boolean)
    var
        PurchRcptLineFunctions_LC: Codeunit "Purch. Rcpt. Line Functions";
    begin
        // Validate only quantity that is not in another invoice
        PurchRcptLineFunctions_LC.SetPurchLineQty(PurchRcptLine, PurchaseLine, IsHandled);
    end;

}

