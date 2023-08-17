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
    procedure CreateShippingCosts(var BETFNShippingCost: Record "BET FN Shipping Cost"; TypeOfCalc: Option; ShipAgentCode: Code[20]; ShipAgentServiceCode: Code[10]; ShippingUnit: Code[10]; CountryCode: Code[10]; UpToValue: Decimal; Costs: Decimal; InlAbroad: Option)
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
    /// Create Shipment Method
    /// </summary>
    procedure CreateShipmentMethod(var ShipmentMethod: Record "Shipment Method")
    begin
        ShipmentMethod.Init();
        ShipmentMethod.Code := LibraryUtility.GenerateRandomCode(ShipmentMethod.FieldNo(Code), Database::"Shipment Method");
        ;
        ShipmentMethod."BET FN Calculate Freight" := true;
        ShipmentMethod.Insert();
    end;

    /// <summary>
    /// Create warehouse additional cost for a warehouse shipment
    /// </summary>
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
            Resource.Validate("Gen. Prod. Posting Group", 'BET FN HANDEL');
            Resource.Validate("VAT Prod. Posting Group", 'VAT19');
            Resource.Modify(true);
        end;
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeValidateResources(var Resource: Record Resource; var IsHandled: Boolean)
    begin
    end;
}

