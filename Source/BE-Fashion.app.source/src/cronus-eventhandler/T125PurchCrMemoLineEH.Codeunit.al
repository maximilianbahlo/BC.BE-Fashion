/// <summary>
/// Codeunit contains event subscribers for table 125 "Purch. Cr. Memo Line".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5407651 "T_125_Purch.Cr.MemoLine_EH"
{
    [EventSubscriber(ObjectType::Table, Database::"Purch. Cr. Memo Line", 'OnBeforeValidateEvent', 'Vendor Item No.', false, false)]
    local procedure OnBeforeValidateVendorItemNo(var Rec: Record "Purch. Cr. Memo Line"; var xRec: Record "Purch. Cr. Memo Line"; CurrFieldNo: Integer)
    var
        PurchaseCreditMemoFunctions_LC: Codeunit "Purchase Credit Memo Functions";
    begin
        // [cronus-object-functions]
        PurchaseCreditMemoFunctions_LC.SetVendorItemNoToUppercase(Rec, xRec, CurrFieldNo);
    end;
}

