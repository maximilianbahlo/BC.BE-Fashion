// [FEATURE] [Sales] [freight-costs]
codeunit 92027 "BET FN Library - Freight Costs"
{
    var
        LibraryUtility: Codeunit "Library - Utility";
        LibraryInventory: Codeunit "Library - Inventory";
        LibraryResource: Codeunit "Library - Resource";

    trigger OnRun()
    begin
    end;

    /// <summary>
    /// Create shippig costs for shipping agent.
    /// </summary>
    procedure CreateShippingCosts(var ShippingCost: Record "BET FN Shipping Cost"; TypeOfCalc: Option; ShipAgentCode: Code[20]; ShipAgentServiceCode_P: Code[10]; ShippingUnit_P: Code[10]; CountryCode_P: Code[10]; UpToValue_P: Decimal; Costs: Decimal; InlAbroad_P: Option)
    begin
        ShippingCost.Init();
        ShippingCost."Type of Calculation" := TypeOfCalc;
        ShippingCost."Shipping Agent Code" := ShipAgentCode;
        ShippingCost."Shipping Agent Service Code" := ShipAgentServiceCode_P;
        ShippingCost."Shipping Unit" := ShippingUnit_P;
        ShippingCost."Country Code" := CountryCode_P;
        ShippingCost."Weightto/Volumeto/No.ofShUnit" := UpToValue_P;
        ShippingCost.Costs := Costs;
        ShippingCost."Inland/Abroad" := InlAbroad_P;
        ShippingCost.Insert();
    end;

    /// <summary>
    /// Create Shipment Method
    /// </summary>
    procedure CreateShipmentMethod(var ShipmentMethod: Record "Shipment Method")
    begin
        ShipmentMethod.Init();
        ShipmentMethod.Code := LibraryUtility.GenerateRandomCode(ShipmentMethod.FieldNo(Code), DATABASE::"Shipment Method");
        ;
        ShipmentMethod."BET FN Calculate Freight" := true;
        ShipmentMethod.Insert();
    end;

    /// <summary>
    /// Create warehouse additional cost for a warehouse shipment
    /// </summary>
    procedure CreateWhseAdditionalCost(var WhseAdditionalCosts: Record "BET FN Warehouse Add Cst"; WhseShipmentNo: Code[20]; ResourceNo_P: Code[20]; Quantity_P: Decimal; UnitPrice_P: Decimal)
    var
        ExistWhseAdditionalCosts: Record "BET FN Warehouse Add Cst";
        NextLineNo: Integer;
    begin
        ExistWhseAdditionalCosts.Reset();
        ExistWhseAdditionalCosts.SetRange("Warehouse Shipment No.", WhseShipmentNo);
        if ExistWhseAdditionalCosts.FindLast() then
            NextLineNo := ExistWhseAdditionalCosts."Line No." + 10000
        else
            NextLineNo := 10000;

        WhseAdditionalCosts.Init();
        WhseAdditionalCosts."Warehouse Shipment No." := WhseShipmentNo;
        WhseAdditionalCosts."Line No." := NextLineNo;
        WhseAdditionalCosts.Validate(Resource, ResourceNo_P);
        WhseAdditionalCosts.Quantity := Quantity_P;
        WhseAdditionalCosts."Unit Price" := UnitPrice_P;
        WhseAdditionalCosts."Source Type" := WhseAdditionalCosts."Source Type"::Manually;
        WhseAdditionalCosts."Is Freight" := true;
        WhseAdditionalCosts.Insert();
    end;

    /// <summary>
    /// Create Shipping Agent with Resource No.
    /// </summary>
    /// <param name="ShippingAgent"></param>
    procedure CreateNewShippingAgentWithResourceNo(var ShippingAgent: Record "Shipping Agent")
    var
        Resource: Record Resource;
    begin
        LibraryInventory.CreateShippingAgent(ShippingAgent);
        ShippingAgent."BET FN Resource No" := LibraryResource.CreateResourceNo();
        ShippingAgent.Modify();

        Resource.Get(ShippingAgent."BET FN Resource No");
        Resource.Validate("Gen. Prod. Posting Group", 'HANDEL');
        Resource.Validate("VAT Prod. Posting Group", 'VAT19');
        Resource.Modify(true);
    end;
}

