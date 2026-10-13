namespace BeTerna.Fashion.Demo.Core;

using BeTerna.Fashion.Demo.Tool;
using Microsoft.Foundation.Shipping;

codeunit 5241204 "Create Shipment Method"
{
    Access = Internal;
    Permissions = tabledata "Shipment Method" = ri;

    var
        ShipmentMethodGlobal: Record "Shipment Method";
        ShipmentMethodLabels: Codeunit "Shipping Labels";

    trigger OnRun()
    var
        DemoToolHelper: Codeunit "Demo Tool Helper";
    begin
        CreateCostAndFreightShipmentMethod();
        CreateWarehouseShipmentMethod();
        CreateDeliveryShipmentMethod();
        CreateShipmentMethodDeliveredDutyPaid();
        CreateShipmentMethodFreeOnBoard();
        CreateShipmentMethodCostInsuranceFreight();

        if DemoToolHelper.IsDataCreationTypeMinimal() then
            exit;
    end;

    procedure CreateCostAndFreightShipmentMethod(): Code[10]
    begin
        Clear(ShipmentMethodGlobal);
        CreateShipmentMethod(ShipmentMethodGlobal, ShipmentMethodLabels.GetCostAndFreightShipmentMethodCode(), ShipmentMethodLabels.GetCostAndFreightShipmentMethodDescription(), true);
        exit(ShipmentMethodGlobal.Code);
    end;

    procedure GetPickupShipmentMethodCode(): Code[10]
    begin
        exit(ShipmentMethodLabels.GetPickupShipmentMethodCode());
    end;

    procedure GetFreeCarrierShipmentMethodCode(): Code[10]
    begin
        exit(ShipmentMethodLabels.GetFreeCarrierShipmentMethodCode());
    end;

    procedure CreateWarehouseShipmentMethod(): Code[10]
    begin
        Clear(ShipmentMethodGlobal);
        CreateShipmentMethod(ShipmentMethodGlobal, ShipmentMethodLabels.GetWarehouseShipmentMethodCode(), ShipmentMethodLabels.GetWarehouseShipmentMethodDescription(), false);
        exit(ShipmentMethodGlobal.Code);
    end;

    procedure CreateDeliveryShipmentMethod(): Code[10]
    begin
        Clear(ShipmentMethodGlobal);
        CreateShipmentMethod(ShipmentMethodGlobal, ShipmentMethodLabels.GetDeliveryShipmentMethodCode(), ShipmentMethodLabels.GetDeliveryShipmentMethodDescription(), false);
        exit(ShipmentMethodGlobal.Code);
    end;

    procedure CreateShipmentMethodDeliveredDutyPaid(): Code[10]
    begin
        Clear(ShipmentMethodGlobal);
        CreateShipmentMethod(ShipmentMethodGlobal, ShipmentMethodLabels.GetDeliveredDutyPaidShipmentMethodCode(), ShipmentMethodLabels.GetDeliveredDutyPaidShipmentMethodDescription(), true);
        exit(ShipmentMethodGlobal.Code);
    end;

    procedure CreateShipmentMethodFreeOnBoard(): Code[10]
    begin
        Clear(ShipmentMethodGlobal);
        CreateShipmentMethod(ShipmentMethodGlobal, ShipmentMethodLabels.GetFreeOnBoardShipmentMethodCode(), ShipmentMethodLabels.GetFreeOnBoardShipmentMethodDescription(), false);
        exit(ShipmentMethodGlobal.Code);
    end;

    procedure CreateShipmentMethodCostInsuranceFreight(): Code[10]
    begin
        Clear(ShipmentMethodGlobal);
        CreateShipmentMethod(ShipmentMethodGlobal, ShipmentMethodLabels.GetCostInsuranceFreightShipmentMethodCode(), ShipmentMethodLabels.GetCostInsuranceFreightShipmentMethodDescription(), true);
        exit(ShipmentMethodGlobal.Code);
    end;

    local procedure CreateShipmentMethod(var ShipmentMethod: Record "Shipment Method"; Code: Code[10]; Description: Text[100]; CalculateFreight: Boolean)
    begin
        if not ShipmentMethod.Get(Code) then begin
            ShipmentMethod.Init();
            ShipmentMethod.Validate(Code, Code);
            ShipmentMethod.Validate(Description, Description);
            ShipmentMethod.Validate("BET FN Calculate Freight", CalculateFreight);
            ShipmentMethod.Insert(true);
        end;
    end;
}