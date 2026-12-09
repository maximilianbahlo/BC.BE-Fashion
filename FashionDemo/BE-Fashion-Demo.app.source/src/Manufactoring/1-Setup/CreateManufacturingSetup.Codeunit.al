namespace BeTerna.Fashion.Demo.Manufacturing;

using BeTerna.Fashion.Demo.Inventory;
using Microsoft.Manufacturing.Setup;

codeunit 5399183 "Create Manufacturing Setup"
{
    Access = Internal;
    Permissions =
        tabledata "BET FN Fashion Setup" = rm,
        tabledata "Manufacturing Setup" = rim;

    var
        ManufacturingSetup: Record "Manufacturing Setup";

        FashionLocation: Codeunit "Create Fashion Location";

    trigger OnRun()
    begin
        CreateManufacturingSetup();
        EnableFNProductionHandling();
    end;

    local procedure CreateManufacturingSetup()
    begin
        if not ManufacturingSetup.Get() then begin
            ManufacturingSetup.Init();
            ManufacturingSetup.Insert(false);
        end;

        ManufacturingSetup.Validate("Components at Location", FashionLocation.CreateLocationComponentWarehouse());
        ManufacturingSetup.Modify(false);
    end;

    // The production BOMs are created with base and detail BOM lines, which requires the fashion production handling
    local procedure EnableFNProductionHandling()
    var
        FashionSetup: Record "BET FN Fashion Setup";
    begin
        if not FashionSetup.Get() then
            exit;

        FashionSetup.Validate("Use FN Production Handling", true);
        FashionSetup.Modify(true);
    end;
}