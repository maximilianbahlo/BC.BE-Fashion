/// <summary>
/// Codeunit contains event subscribers for table 125 "Purch. Cr. Memo Line".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5407651 "BET FN T125PurchCrMemoLineEH"
{
    [EventSubscriber(ObjectType::Table, Database::"Purch. Cr. Memo Line", 'OnBeforeValidateEvent', 'Vendor Item No.', false, false)]
    local procedure OnBeforeValidateVendorItemNo(var Rec: Record "Purch. Cr. Memo Line"; var xRec: Record "Purch. Cr. Memo Line"; CurrFieldNo: Integer)
    var
        PurchaseCreditMemoFunctions_LC: Codeunit "BET FN Purchase Cr Memo Funcs";
    begin
        // [cronus-object-functions]
        PurchaseCreditMemoFunctions_LC.SetVendorItemNoToUppercase(Rec, xRec, CurrFieldNo);
    end;
}

