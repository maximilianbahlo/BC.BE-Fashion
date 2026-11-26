codeunit 5079478 "BET FN Whse-Ship Control Scan"
{
    Access = Public;
    Permissions = tabledata "BET FN BE Warehouse Setup" = r;

    // functions from page 5407509 "BET FN Scanpage Control Scng"
    trigger OnRun()
    begin

    end;

    internal procedure InitializeVariables(var BETFNBEWarehouseSetup: Record "BET FN BE Warehouse Setup"; var Multiplier: Integer)
    begin
        BETFNBEWarehouseSetup.Get();
        BETFNBEWarehouseSetup.TestField("Scan Code Weight");

        Multiplier := 1;

        OnAfterInitializeVariables(BETFNBEWarehouseSetup, Multiplier);
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterInitializeVariables(var BETFNBEWarehouseSetup: Record "BET FN BE Warehouse Setup"; var Multiplier: Integer)
    begin
    end;

}