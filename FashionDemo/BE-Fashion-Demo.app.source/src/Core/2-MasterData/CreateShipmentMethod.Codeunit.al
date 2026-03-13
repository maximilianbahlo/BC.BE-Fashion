namespace BeTerna.Fashion.Demo.Core;

using Microsoft.Foundation.Shipping;
using BeTerna.Fashion.Demo.Tool;

codeunit 5240904 "Create Shipment Method"
{
    Access = Internal;
    Permissions = tabledata "Shipment Method" = ri,
                  tabledata "BET FN Fashion Setup" = rim;

    var
        ShipmentMethodGlobal: Record "Shipment Method";
        CFRTok: Label 'CFR', Locked = true;
        CFRLbl: Label 'Costs and freight';
        EXWTok: Label 'EXW', Locked = true;
        ShipmentMethodDDPLbl: Label 'DDP', Locked = true;
        ShipmentMethodDeliveredDutyPaidLbl: Label 'Delivered Duty Paid';
        ShipmentMethodFOBLbl: Label 'FOB', Locked = true;
        ShipmentMethodFreeOnBoardLbl: Label 'Free On Board';
        ShipmentMethodCIFLbl: Label 'CIF', Locked = true;
        ShipmentMethodCostInsuranceFreightLbl: Label 'Cost Insurance and Freight';
        EXWLbl: Label 'From Warehouse';
        DeliveryLbl: Label 'LIEFERUNG';
        DeliveryDescLbl: Label 'Delivery';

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
        CreateShipmentMethod(ShipmentMethodGlobal, CFRTok, CFRLbl, true);
        exit(ShipmentMethodGlobal.Code);
    end;

    procedure CreateWarehouseShipmentMethod(): Code[10]
    begin
        Clear(ShipmentMethodGlobal);
        CreateShipmentMethod(ShipmentMethodGlobal, EXWTok, EXWLbl, false);
        exit(ShipmentMethodGlobal.Code);
    end;

    procedure CreateDeliveryShipmentMethod(): Code[10]
    begin
        Clear(ShipmentMethodGlobal);
        CreateShipmentMethod(ShipmentMethodGlobal, DeliveryLbl, DeliveryDescLbl, false);
        exit(ShipmentMethodGlobal.Code);
    end;

    procedure CreateShipmentMethodDeliveredDutyPaid(): Code[10]
    begin
        Clear(ShipmentMethodGlobal);
        CreateShipmentMethod(ShipmentMethodGlobal, ShipmentMethodDDPLbl, ShipmentMethodDeliveredDutyPaidLbl, true);
        exit(ShipmentMethodGlobal.Code);
    end;

    procedure CreateShipmentMethodFreeOnBoard(): Code[10]
    begin
        Clear(ShipmentMethodGlobal);
        CreateShipmentMethod(ShipmentMethodGlobal, ShipmentMethodFOBLbl, ShipmentMethodFreeOnBoardLbl, false);
        exit(ShipmentMethodGlobal.Code);
    end;

    procedure CreateShipmentMethodCostInsuranceFreight(): Code[10]
    begin
        Clear(ShipmentMethodGlobal);
        CreateShipmentMethod(ShipmentMethodGlobal, ShipmentMethodCIFLbl, ShipmentMethodCostInsuranceFreightLbl, true);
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