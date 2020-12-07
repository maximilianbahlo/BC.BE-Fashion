/// <summary>
/// Codeunit contains event subscribers for table 246 "Requisition Line".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5407628 "BET FN T246RequisitionLineEH"
{
    [EventSubscriber(ObjectType::Table, Database::"Requisition Line", 'OnAfterCopyFromItem', '', false, false)]
    local procedure OnAfterCopyFromItem(var RequisitionLine: Record "Requisition Line"; Item: Record Item)
    var
        RequisitionLineFunctions_LC: Codeunit "BET FN Requisition Line Funcs";
    begin
        // [cronus-object-functions] Fill FN Fields on RequisitionLine.
        RequisitionLineFunctions_LC.FillFNFieldsOnRequLineFromItem(RequisitionLine, Item);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Requisition Line", 'OnBeforeValidateEvent', 'Vendor Item No.', false, false)]
    local procedure OnBeforeValidateVendorItemNo(var Rec: Record "Requisition Line"; var xRec: Record "Requisition Line"; CurrFieldNo: Integer)
    var
        RequisitionLineFunctions_LC: Codeunit "BET FN Requisition Line Funcs";
    begin
        // [cronus-object-functions]
        RequisitionLineFunctions_LC.SetVendorItemNoToUppercase(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Requisition Line", 'OnAfterValidateEvent', 'Variant Code', false, false)]
    local procedure OnAfterValidateVariantCode(var Rec: Record "Requisition Line"; var xRec: Record "Requisition Line"; CurrFieldNo: Integer)
    var
        RequisitionLineFunctions_LC: Codeunit "BET FN Requisition Line Funcs";
    begin
        // [cronus-object-functions] Set colour, size run, size, ean.
        RequisitionLineFunctions_LC.SetFNAttributesFromItemVariant(Rec, xRec, CurrFieldNo);
    end;
}

