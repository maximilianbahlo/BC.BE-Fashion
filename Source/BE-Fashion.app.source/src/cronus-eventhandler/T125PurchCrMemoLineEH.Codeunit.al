/// <summary>
/// Codeunit contains event subscribers for table 125 "Purch. Cr. Memo Line".
/// </summary>
codeunit 5407651 "T_125_Purch.Cr.MemoLine_EH"
{
    [EventSubscriber(ObjectType::Table, Database::"Purch. Cr. Memo Line", 'OnBeforeValidateEvent', 'Vendor Item No.', false, false)]
    local procedure OnBeforeValidateVendorItemNo(var Rec: Record "Purch. Cr. Memo Line"; var xRec: Record "Purch. Cr. Memo Line"; CurrFieldNo: Integer)
    var
        PurchaseCreditMemoFunctions_LC: Codeunit "Purchase Credit Memo Functions";
    begin
        // beterna KWE 16.08.2019
        PurchaseCreditMemoFunctions_LC.OnAfterValidateVendorItemNo_FN(Rec, xRec, CurrFieldNo);
    end;
}

