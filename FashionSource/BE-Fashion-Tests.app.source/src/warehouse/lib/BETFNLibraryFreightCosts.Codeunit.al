namespace BeTerna.Fashion.Test.Warehouse;

using Microsoft.Foundation.Shipping;
using Microsoft.Projects.Resources.Resource;
/// <summary>
/// This codeunit provides a library for freight costs related functionality.
/// 
/// [FEATURE] [Sales] [freight-costs]
/// </summary>
codeunit 92027 "BET FN Library - Freight Costs"
{
    Access = Public;

    var
        LibraryUtility: Codeunit "Library - Utility";
        LibraryInventory: Codeunit "Library - Inventory";
        LibraryResource: Codeunit "Library - Resource";

    /// <summary>
    /// Create shippig costs for shipping agent.
    /// </summary>
    /// <param name="BETFNShippingCost"></param>
    /// <param name="TypeOfCalc"></param>
    /// <param name="ShipAgentCode"></param>
    /// <param name="ShipAgentServiceCode"></param>
    /// <param name="ShippingUnit"></param>
    /// <param name="CountryCode"></param>
    /// <param name="UpToValue"></param>
    /// <param name="Costs"></param>
    /// <param name="InlAbroad"></param>
    procedure CreateShippingCosts(var BETFNShippingCost: Record "BET FN Ship. Cost"; TypeOfCalc: Enum "BET FN Type of Calculation"; ShipAgentCode: Code[20]; ShipAgentServiceCode: Code[10]; ShippingUnit: Code[10]; CountryCode: Code[10]; UpToValue: Decimal; Costs: Decimal; InlAbroad: Option)
    begin
        BETFNShippingCost.Init();
        BETFNShippingCost."Type of Calculation" := TypeOfCalc;
        BETFNShippingCost."Shipping Agent Code" := ShipAgentCode;
        BETFNShippingCost."Shipping Agent Service Code" := ShipAgentServiceCode;
        BETFNShippingCost."Shipping Unit" := ShippingUnit;
        BETFNShippingCost."Country Code" := CountryCode;
        BETFNShippingCost."Weightto/Volumeto/No.ofShUnit" := UpToValue;
        BETFNShippingCost.Costs := Costs;
        BETFNShippingCost."Inland/Abroad" := InlAbroad;
        BETFNShippingCost.Insert();
    end;

    /// <summary>
    /// Create Shipment Method.
    /// </summary>
    /// <param name="ShipmentMethod"></param>
    procedure CreateShipmentMethod(var ShipmentMethod: Record "Shipment Method")
    begin
        ShipmentMethod.Init();
        ShipmentMethod.Code := LibraryUtility.GenerateRandomCode(ShipmentMethod.FieldNo(Code), Database::"Shipment Method");
        ShipmentMethod."BET FN Calculate Freight" := true;
        ShipmentMethod.Insert();
    end;

    /// <summary>
    /// Create warehouse additional cost for a warehouse shipment.
    /// </summary>
    /// <param name="BETFNWarehouseAddCst"></param>
    /// <param name="WhseShipmentNo"></param>
    /// <param name="ResourceNo"></param>
    /// <param name="Quantity"></param>
    /// <param name="UnitPrice_P"></param>
    procedure CreateWhseAdditionalCost(var BETFNWarehouseAddCst: Record "BET FN Warehouse Add Cst"; WhseShipmentNo: Code[20]; ResourceNo: Code[20]; Quantity: Decimal; UnitPrice_P: Decimal)
    var
        ExistBETFNWarehouseAddCst: Record "BET FN Warehouse Add Cst";
        NextLineNo: Integer;
    begin
        ExistBETFNWarehouseAddCst.Reset();
        ExistBETFNWarehouseAddCst.SetRange("Warehouse Shipment No.", WhseShipmentNo);
        if ExistBETFNWarehouseAddCst.FindLast() then
            NextLineNo := ExistBETFNWarehouseAddCst."Line No." + 10000
        else
            NextLineNo := 10000;

        BETFNWarehouseAddCst.Init();
        BETFNWarehouseAddCst."Warehouse Shipment No." := WhseShipmentNo;
        BETFNWarehouseAddCst."Line No." := NextLineNo;
        BETFNWarehouseAddCst.Validate(Resource, ResourceNo);
        BETFNWarehouseAddCst.Quantity := Quantity;
        BETFNWarehouseAddCst."Unit Price" := UnitPrice_P;
        BETFNWarehouseAddCst."Source Type" := BETFNWarehouseAddCst."Source Type"::Manually;
        BETFNWarehouseAddCst."Is Freight" := true;
        BETFNWarehouseAddCst.Insert();
    end;

    /// <summary>
    /// Create Shipping Agent with Resource No.
    /// </summary>
    /// <param name="ShippingAgent"></param>
    procedure CreateNewShippingAgentWithResourceNo(var ShippingAgent: Record "Shipping Agent")
    var
        Resource: Record Resource;
        IsHandled: Boolean;
    begin
        LibraryInventory.CreateShippingAgent(ShippingAgent);
        ShippingAgent."BET FN Resource No" := LibraryResource.CreateResourceNo();
        ShippingAgent.Modify();

        IsHandled := false;
        OnBeforeValidateResources(Resource, IsHandled);
        if not IsHandled then begin
            Resource.Get(ShippingAgent."BET FN Resource No");
            Resource.Validate("Gen. Prod. Posting Group", 'HANDEL');
            Resource.Validate("VAT Prod. Posting Group", 'VAT19');
            Resource.Modify(true);
        end;
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeValidateResources(var Resource: Record Resource; var IsHandled: Boolean)
    begin
    end;
}