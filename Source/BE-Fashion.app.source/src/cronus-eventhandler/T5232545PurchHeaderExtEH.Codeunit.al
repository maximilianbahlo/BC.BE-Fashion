/// <summary>
/// Codeunit contains event subscribers for table 5232545 "Purchase Header Extended".
/// </summary>
codeunit 5407821 T_5232545_PurchHeaderExt_EH
{
    [EventSubscriber(ObjectType::Table, Database::"Purchase Header Extended", 'OnAfterValidateEvent', 'Agency City', false, false)]
    local procedure OnAfterValidateAgencyCity_FN(var Rec: Record "Purchase Header Extended"; var xRec: Record "Purchase Header Extended"; CurrFieldNo: Integer)
    var
        VendorTypeMgt_LC: Codeunit "Vendor Type Mgt.";
    begin
        VendorTypeMgt_LC.OnAfterValidateAgencyCity(Rec, xRec, CurrFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Header Extended", 'OnAfterValidateEvent', 'Agency Post Code', false, false)]
    local procedure OnAfterValidateAgencyPostCode_FN(var Rec: Record "Purchase Header Extended"; var xRec: Record "Purchase Header Extended"; CurrFieldNo: Integer)
    var
        VendorTypeMgt_LC: Codeunit "Vendor Type Mgt.";
    begin
        VendorTypeMgt_LC.OnAfterValidateAgencyPostCode(Rec, xRec, CurrFieldNo);
    end;
}

