namespace BeTerna.Fashion.Demo.Manufacturing;

using BeTerna.Fashion.Demo.Inventory;
using Microsoft.Manufacturing.Setup;

codeunit 5399183 "Create Manufacturing Setup"
{
    Access = Internal;
    Permissions =
        tabledata "Manufacturing Setup" = rim;

    var
        ManufacturingSetup: Record "Manufacturing Setup";

        FashionLocation: Codeunit "Create Fashion Location";

    trigger OnRun()
    begin
        CreateManufacturingSetup();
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
}