/// <summary>
/// Codeunit contains event subscribers for table 246 "Requisition Line".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5407628 "BET FN T246RequisitionLineEH"
{
    Access = Public;
    Permissions = tabledata "Item Variant" = r;

    [EventSubscriber(ObjectType::Table, Database::"Requisition Line", OnAfterCopyFromItem, '', false, false)]
    local procedure OnAfterCopyFromItem(var RequisitionLine: Record "Requisition Line"; Item: Record Item)
    var
        RequisitionLineFunctions_LC: Codeunit "BET FN Requisition Line Funcs";
    begin
        // [cronus-object-functions] Fill FN Fields on RequisitionLine.
        RequisitionLineFunctions_LC.FillFNFieldsOnRequLineFromItem(RequisitionLine, Item);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Requisition Line", OnAfterValidateEvent, "Variant Code", false, false)]
    local procedure OnAfterValidateVariantCode(var Rec: Record "Requisition Line"; var xRec: Record "Requisition Line"; CurrFieldNo: Integer)
    var
        RequisitionLineFunctions_LC: Codeunit "BET FN Requisition Line Funcs";
    begin
        // [cronus-object-functions] Set colour, size run, size, ean.
        RequisitionLineFunctions_LC.SetFNAttributesFromItemVariant(Rec, xRec, CurrFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Requisition Line", OnBeforeCopyFromItem, '', false, false)]
    local procedure OnBeforeCopyFromItem(var RequisitionLine: Record "Requisition Line"; Item: Record Item; xRequisitionLine: Record "Requisition Line"; FieldNo: Integer; var TempPlanningErrorLog: Record "Planning Error Log" temporary; PlanningResiliency: Boolean)
    var
        ItemVariant: Record "Item Variant";
        RequisitionLineFunctions_LC: Codeunit "BET FN Requisition Line Funcs";
    begin
        if RequisitionLine.Type <> RequisitionLine.Type::Item then
            exit;
        if not ItemVariant.Get(RequisitionLine."No.", RequisitionLine."Variant Code") then
            exit;

        RequisitionLineFunctions_LC.SetFNAttributesFromItemVariant(RequisitionLine, xRequisitionLine, FieldNo);
    end;
}

