codeunit 50547 "BET FN Create Shipment Method"
{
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
        ShipmentMethod.Init();
        ShipmentMethod.Code := Code;
        ShipmentMethod.Description := Description;
        ShipmentMethod."BET FN Calculate Freight" := CalculateFreight;
        ShipmentMethod.Insert(true);
    end;

    /// <summary>
    /// Creates fashion shipment methods
    /// </summary>
    local procedure CreateShipmentMethods()
    var
        ShipmentMethod: Record "Shipment Method";
    begin
        Clear(ShipmentMethod);
        CreateShipmentMethod(ShipmentMethod, 'CFR', 'Kosten und Fracht', true);
        Clear(ShipmentMethod);
        CreateShipmentMethod(ShipmentMethod, 'EXW', 'Ab Warenhaus', false);
        Clear(ShipmentMethod);
        CreateShipmentMethod(ShipmentMethod, 'LIEFERUNG', 'LIEFERUNG', false);
    end;
}