/// <summary>
/// Codeunit contains event subscribers for table 99000771 "Prod BOM Header".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5079475 "BET FN T99000771ProdBOMHeadeEH"
{
    Access = Public;

    [EventSubscriber(ObjectType::Table, Database::"Production BOM Header", OnAfterValidateEvent, Status, false, false)]
    local procedure OnAfterValidateStatus(var Rec: Record "Production BOM Header"; var xRec: Record "Production BOM Header"; CurrFieldNo: Integer)
    var
        BETFNProductionBOMHdFuncs: Codeunit "BET FN Production BOM Hd Funcs";
    begin
        BETFNProductionBOMHdFuncs.OnAfterValidateStatus_FN(Rec, xRec, CurrFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Production BOM Header", OnBeforeCheckVariantIfMandatory, '', false, false)]
    local procedure "Production BOM Header_OnBeforeCheckVariantIfMandatory"(var ProductionBOMHeader: Record "Production BOM Header"; xProductionBOMHeader: Record "Production BOM Header"; var ProductionBOMLine: Record "Production BOM Line"; var IsHandled: Boolean)
    var
        ProductionBOMHdFuncs: Codeunit "BET FN Production BOM Hd Funcs";
    begin
        ProductionBOMHdFuncs.OnBeforeCheckVariantIfMandatory(ProductionBOMLine, IsHandled);
    end;
}
