/// <summary>
/// Codeunit contains event subscribers for table 246 "Requisition Line".
/// </summary>
codeunit 5407628 T_246_RequisitionLine_EH
{
    [EventSubscriber(ObjectType::Table, Database::"Requisition Line", 'OnAfterCopyFromItem', '', false, false)]
    local procedure OnAfterCopyFromItem(var RequisitionLine: Record "Requisition Line"; Item: Record Item)
    var
        RequisitionLineFunctions_LC: Codeunit "Requisition Line Functions";
    begin
        // beterna KWE 05.08.2019
        RequisitionLineFunctions_LC.OnAfterCopyFromItem(RequisitionLine, Item);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Requisition Line", 'OnBeforeValidateEvent', 'Vendor Item No.', false, false)]
    local procedure OnBeforeValidateVendorItemNo(var Rec: Record "Requisition Line"; var xRec: Record "Requisition Line"; CurrFieldNo: Integer)
    var
        RequisitionLineFunctions_LC: Codeunit "Requisition Line Functions";
    begin
        // beterna KWE 08.08.2019
        RequisitionLineFunctions_LC.SetRequisitionLine_FN(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Requisition Line", 'OnAfterValidateEvent', 'Variant Code', false, false)]
    local procedure OnAfterValidateVariantCode(var Rec: Record "Requisition Line"; var xRec: Record "Requisition Line"; CurrFieldNo: Integer)
    var
        RequisitionLineFunctions_LC: Codeunit "Requisition Line Functions";
    begin
        // beterna KWE 22.08.2019
        RequisitionLineFunctions_LC.OnAfterValidateVariantCode_FN(Rec, xRec, CurrFieldNo);
    end;
}

