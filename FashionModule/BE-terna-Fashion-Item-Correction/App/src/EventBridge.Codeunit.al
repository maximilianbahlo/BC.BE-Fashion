namespace BeTerna.Fashion.Inventory.ItemCorrection;

codeunit 5594262 "Event Bridge"
{
    Access = Public;
    InherentPermissions = X;
    InherentEntitlements = X;

    [IntegrationEvent(false, false)]
    internal procedure OnBuildFieldFilter(var FieldFilter: Text; var VariantSource: Variant)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeModifyData(var CorrectionEntryItem: Record "Item Correction Entry"; var VariantTarget: Variant; var VariantSource: Variant; var Changed: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeGoOnPossible(var Result: Boolean; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterGoOnPossible(var Result: Boolean)
    begin
    end;
}


