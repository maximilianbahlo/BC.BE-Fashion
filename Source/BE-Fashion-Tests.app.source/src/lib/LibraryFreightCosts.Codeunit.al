codeunit 92027 "Library - Freight Costs"
{

    trigger OnRun()
    begin
        // [FEATURE] [Sales] [freight-costs]
    end;

    var
        LibraryUtility_GC: Codeunit "Library - Utility";
        LibraryInventory_GC: Codeunit "Library - Inventory";
        LibraryResource_GC: Codeunit "Library - Resource";

    procedure CreateShippingCosts(var ShippingCost_PT: Record "Shipping Cost"; TypeOfCalc: Option; ShipAgentCode_P: Code[20]; ShipAgentServiceCode_P: Code[10]; ShippingUnit_P: Code[10]; CountryCode_P: Code[10]; UpToValue_P: Decimal; Costs: Decimal; InlAbroad_P: Option)
    begin
        // Create shippig costs for shipping agent.
        ShippingCost_PT.Init();
        ShippingCost_PT."Type of Calculation" := TypeOfCalc;
        ShippingCost_PT."Shipping Agent Code" := ShipAgentCode_P;
        ShippingCost_PT."Shipping Agent Service Code" := ShipAgentServiceCode_P;
        ShippingCost_PT."Shipping Unit" := ShippingUnit_P;
        ShippingCost_PT."Country Code" := CountryCode_P;
        ShippingCost_PT."Weightto/Volumeto/No.ofShUnit" := UpToValue_P;
        ShippingCost_PT.Costs := Costs;
        ShippingCost_PT."Inland/Abroad" := InlAbroad_P;
        ShippingCost_PT.Insert();
    end;

    procedure CreateShipmentMethod(var ShipmentMethod_PT: Record "Shipment Method")
    begin
        // Create Shipment Method
        ShipmentMethod_PT.Init();
        ShipmentMethod_PT.Code := LibraryUtility_GC.GenerateRandomCode(ShipmentMethod_PT.FieldNo(Code), DATABASE::"Shipment Method");
        ;
        ShipmentMethod_PT."Calculate Freight" := true;
        ShipmentMethod_PT.Insert();
    end;

    procedure CreateWhseAdditionalCost(var WhseAdditionalCosts_PT: Record "Whse. Additional Costs"; WhseShipmentNo_P: Code[20]; ResourceNo_P: Code[20]; Quantity_P: Decimal; UnitPrice_P: Decimal)
    var
        WhseAdditionalCosts_LT: Record "Whse. Additional Costs";
        NextLineNo_L: Integer;
    begin
        // Create warehouse additional cost for a warehouse shipment
        WhseAdditionalCosts_PT.Reset();
        WhseAdditionalCosts_PT.SetRange("Warehouse Shipment No.", WhseShipmentNo_P);
        if WhseAdditionalCosts_PT.FindLast() then
            NextLineNo_L := WhseAdditionalCosts_LT."Line No." + 10000
        else
            NextLineNo_L := 10000;

        WhseAdditionalCosts_PT.Init();
        WhseAdditionalCosts_PT."Warehouse Shipment No." := WhseShipmentNo_P;
        WhseAdditionalCosts_PT."Line No." := NextLineNo_L;
        WhseAdditionalCosts_PT.Validate(Resource, ResourceNo_P);
        WhseAdditionalCosts_PT.Quantity := Quantity_P;
        WhseAdditionalCosts_PT."Unit Price" := UnitPrice_P;
        WhseAdditionalCosts_PT."Source Type" := WhseAdditionalCosts_LT."Source Type"::Manually;
        WhseAdditionalCosts_PT."Is Freight" := true;
        WhseAdditionalCosts_PT.Insert();
    end;

    procedure CreateNewShippingAgentWithResourceNo(var ShippingAgent_PT: Record "Shipping Agent")
    begin
        // Create Shipping Agent with Resource No.
        LibraryInventory_GC.CreateShippingAgent(ShippingAgent_PT);
        ShippingAgent_PT."Resource No." := LibraryResource_GC.CreateResourceNo();
        ShippingAgent_PT.Modify();
    end;
}

