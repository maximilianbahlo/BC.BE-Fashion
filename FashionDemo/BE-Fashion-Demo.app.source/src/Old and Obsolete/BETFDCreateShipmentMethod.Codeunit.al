#pragma warning disable LC0015 // Obsolete codeunit
#pragma warning disable LC0011
#pragma warning disable AA0247
codeunit 5594476 "BET FD Create Shipment Method"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#37634 Replaced by new demo data creation framework. (I did it better)';
    ObsoleteTag = '27.0';
    trigger OnRun()
    begin
        CreateShipmentMethods();
    end;

    /// <summary>
    /// Creates BE-terna Fashion Demo shipment methods
    /// </summary>
    /// <param name="ShipmentMethod"></param>
    /// <param name="Code"></param>
    /// <param name="Description"></param>
    /// <param name="CalculateFreight"></param>
    local procedure CreateShipmentMethod(var ShipmentMethod: Record "Shipment Method"; Code: Code[10]; Description: Text[100]; CalculateFreight: Boolean)
    begin
        if not ShipmentMethod.Get(Code) then begin
            ShipmentMethod.Init();
            ShipmentMethod.Code := Code;
            ShipmentMethod.Description := Description;
            ShipmentMethod."BET FN Calculate Freight" := CalculateFreight;
            ShipmentMethod.Insert(true);
        end;
    end;

    /// <summary>
    /// Creates fashion shipment methods
    /// </summary>
    local procedure CreateShipmentMethods()
    var
        ShipmentMethod: Record "Shipment Method";
    begin
        Clear(ShipmentMethod);
        CreateShipmentMethod(ShipmentMethod, 'CFR', 'Costs and freight', true);
        Clear(ShipmentMethod);
        CreateShipmentMethod(ShipmentMethod, 'EXW', 'From Warehouse', false);
        Clear(ShipmentMethod);
        CreateShipmentMethod(ShipmentMethod, 'LIEFERUNG', 'Delivery', false);
    end;
}