/// <summary>
/// Codeunit contains event subscribers for table 7311 "Warehouse Journal Line".
/// </summary>
codeunit 5407786 T_7311_WhseJnlLine_EH
{
    [EventSubscriber(ObjectType::Table, Database::"Warehouse Journal Line", 'OnBeforeCheckTemplateName', '', false, false)]
    local procedure OnBeforeCheckTemplateName(var JnlTemplateName: Code[10]; var JnlBatchName: Code[10]; var LocationCode: Code[10]; var IsHandled: Boolean)
    var
        WMSManagementFunctions_LC: Codeunit "WMS Management Functions";
    begin
        // beterna CLI 15.05.19
        WMSManagementFunctions_LC.CheckWhseEmployee_FN(IsHandled);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Warehouse Journal Line", 'OnBeforeCheckName', '', false, false)]
    local procedure OnBeforeCheckName(var JnlBatchName: Code[10]; var LocationCode: Code[10]; var IsHandled: Boolean)
    var
        WMSManagementFunctions_LC: Codeunit "WMS Management Functions";
    begin
        // beterna CLI 15.05.19
        WMSManagementFunctions_LC.CheckWhseEmployee_FN(IsHandled);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Warehouse Journal Line", 'OnBeforeValidateEvent', 'Whse. Document Type', false, false)]
    local procedure OnBeforeValidateWhseDocumentType(var Rec: Record "Warehouse Journal Line"; var xRec: Record "Warehouse Journal Line"; CurrFieldNo: Integer)
    var
        WhseJnlLineFunctions_LC: Codeunit "Whse.-Jnl.-Line Functions";
    begin
        // beterna KWE 27.08.2019
        WhseJnlLineFunctions_LC.OnBeforeValidateWhseDocumentType_FN(Rec, xRec, CurrFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Warehouse Journal Line", 'OnAfterValidateEvent', 'Item No.', false, false)]
    local procedure OnAfterValidateItemNo(var Rec: Record "Warehouse Journal Line"; var xRec: Record "Warehouse Journal Line"; CurrFieldNo: Integer)
    var
        WhseJnlLineFunctions_LC: Codeunit "Whse.-Jnl.-Line Functions";
    begin
        // beterna KWE 28.01.2020
        WhseJnlLineFunctions_LC.OnAfterValidateItemNo_FN(Rec, xRec, CurrFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Warehouse Journal Line", 'OnAfterValidateEvent', 'Variant Code', false, false)]
    local procedure OnAfterValidateVariantCode(var Rec: Record "Warehouse Journal Line"; var xRec: Record "Warehouse Journal Line"; CurrFieldNo: Integer)
    var
        WhseJnlLineFunctions_LC: Codeunit "Whse.-Jnl.-Line Functions";
    begin
        // beterna KWE 28.01.2020
        WhseJnlLineFunctions_LC.VerifyFashionAttributes_FN(Rec, CurrFieldNo);
    end;
}

