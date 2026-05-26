namespace BeTerna.Fashion.Demo.Warehouse;

using BeTerna.Fashion.Demo.Core;
using Microsoft.Foundation.NoSeries;
using Microsoft.Warehouse.Setup;

codeunit 5240956 "Create Warehouse No Series"
{
    Access = Internal;
    Permissions =
        tabledata "BET FN Fashion Setup" = RM,
        tabledata "Warehouse Setup" = RIM;

    var
        NoSeries: Record "No. Series";
        WarehouseSetup: Record "Warehouse Setup";
        FashionSetup: Record "BET FN Fashion Setup";
        CoreNo: Codeunit "Create Core No Series";


    trigger OnRun()
    begin
        CreateWarehouseNoSeries();
        CreateDeficiencyNoSeries();
    end;

    local procedure CreateDeficiencyNoSeries()
    begin
        if not FashionSetup.Get() then
            exit;

        Clear(NoSeries);
        CoreNo.CreateNoSeriesCode(NoSeries, 'ML', 'Deficiency List', true, false, 'ML0001', 'ML9999');
        FashionSetup.Validate("Deficiency Nos.", 'ML');

        Clear(NoSeries);
        CoreNo.CreateNoSeriesCode(NoSeries, 'MLV', 'Deficiency List Template', true, false, 'MLV0001', 'MLV9999');
        FashionSetup.Validate("Deficiency Tmplt Nos.", 'MLV');


        FashionSetup.Modify(false);
    end;

    procedure CreateWarehouseNoSeries()
    begin
        // Warehouse Setup
        if not WarehouseSetup.Get() then begin
            WarehouseSetup.Init();
            WarehouseSetup.Insert(false);
        end;

        Clear(NoSeries);
        CoreNo.CreateNoSeriesCode(NoSeries, 'LOG-EING', 'Wareneingang', true, false, 'EING000001', 'EING999999');
        WarehouseSetup.Validate("Whse. Receipt Nos.", 'LOG-EING');

        Clear(NoSeries);
        CoreNo.CreateNoSeriesCode(NoSeries, 'LOG-EING+', 'Gebuchter Wareneingang', true, false, 'GEWE000001', 'GEWE999999');
        WarehouseSetup.Validate("Posted Whse. Receipt Nos.", 'LOG-EING+');
        Clear(NoSeries);
        CoreNo.CreateNoSeriesCode(NoSeries, 'LOG-AUSG', 'Gebuchter Wareneingang', true, false, 'GEWE000001', 'GEWE999999');
        WarehouseSetup.Validate("Whse. Ship Nos.", 'LOG-AUSG');

        Clear(NoSeries);
        CoreNo.CreateNoSeriesCode(NoSeries, 'LOG-AUSG+', 'Gebuchter Warenausgang', true, false, 'GEWA000001', 'GEWA999999');
        WarehouseSetup.Validate("Posted Whse. Shipment Nos.", 'LOG-AUSG+');
        Clear(NoSeries);
        CoreNo.CreateNoSeriesCode(NoSeries, 'LOG-EINL', 'Einlagerung', true, false, 'EINL000001', 'EINL999999');
        WarehouseSetup.Validate("Whse. Put-away Nos.", 'LOG-EINL');

        Clear(NoSeries);
        CoreNo.CreateNoSeriesCode(NoSeries, 'LOG-EINL+', 'Reg Einlagerung', true, false, 'REINL00001', 'REINL99999');
        WarehouseSetup.Validate("Registered Whse. Pick Nos.", 'LOG-EINL+');
        Clear(NoSeries);
        CoreNo.CreateNoSeriesCode(NoSeries, 'LOG-KOMM', 'Kommissionierung', true, false, 'KOMM000001', 'KOMM999999');
        WarehouseSetup.Validate("Whse. Pick Nos.", 'LOG-KOMM');

        Clear(NoSeries);
        CoreNo.CreateNoSeriesCode(NoSeries, 'LOG-KOMM+', 'Registr. Kommissionierung', true, false, 'REGK000001', 'REGK999999');
        WarehouseSetup.Validate("Whse. Movement Nos.", 'LOG-KOMM+');

        Clear(NoSeries);
        CoreNo.CreateNoSeriesCode(NoSeries, 'LOG-LPUML', 'Registr. Lagerpl.-Umlagerung', true, false, 'RELU000001', 'RELU999999');
        WarehouseSetup.Validate("Registered Whse. Movement Nos.", 'LOG-LPUML');

        Clear(NoSeries);
        CoreNo.CreateNoSeriesCode(NoSeries, 'LOG-LPUML+', 'Registr. Lagerpl.-Umlagerung', true, false, 'RELU000001', 'RELU999999');
        WarehouseSetup.Validate("Whse. Receipt Nos.", 'LOG-LPUML+');

        WarehouseSetup.Modify(false);
    end;
}
