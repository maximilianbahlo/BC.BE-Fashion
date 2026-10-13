namespace BeTerna.Fashion.Demo.Core;

codeunit 5241182 "Shipping Labels"
{
    Access = Internal;

    var
        // Shipping Unit Codes
        ShippingUnit001Tok: Label '001', Locked = true, MaxLength = 10;
        ShippingUnit002Tok: Label '002', Locked = true, MaxLength = 10;
        ShippingUnit003Tok: Label '003', Locked = true, MaxLength = 10;
        ShippingUnit010Tok: Label '010', Locked = true, MaxLength = 10;
        ShippingUnit020Tok: Label '020', Locked = true, MaxLength = 10;
        ShippingUnit030Tok: Label '030', Locked = true, MaxLength = 10;
        ShippingUnit080Tok: Label '080', Locked = true, MaxLength = 10;
        ShippingUnit081Tok: Label '081', Locked = true, MaxLength = 10;

        // Shipping Unit Descriptions
        Package1SmallLbl: Label 'Package 1 Small', MaxLength = 30;
        Package2MediumLbl: Label 'Package 2 Medium', MaxLength = 30;
        Package3LargeLbl: Label 'Package 3 Large', MaxLength = 30;
        EuroPalletLbl: Label 'Euro Pallet', MaxLength = 30;
        ClothingBoxWithBarLbl: Label 'Clothing Box with Bar', MaxLength = 30;
        BagLbl: Label 'Bag', MaxLength = 30;
        ParcelLbl: Label 'Parcel', MaxLength = 30;
        Parcel2Lbl: Label 'Parcel 2', MaxLength = 30;

        // Shipping Carriers
        DHLTok: Label 'DHL', Locked = true, MaxLength = 10;
        UPSTok: Label 'UPS', Locked = true, MaxLength = 10;
        StandardShippingAgentServiceCodeTok: Label 'STANDARD', Locked = true, MaxLength = 10;
        StandardShippingAgentServiceDescriptionLbl: Label 'Standard', MaxLength = 100;

        // Shipment Methods
        CostAndFreightShipmentMethodCodeTok: Label 'CFR', Locked = true, MaxLength = 10;
        CostAndFreightShipmentMethodDescriptionLbl: Label 'Cost and Freight', MaxLength = 100;
        PickupShipmentMethodCodeTok: Label 'ABHOLUNG', Locked = true, MaxLength = 10; //TODO Englisch
        FreeCarrierShipmentMethodCodeTok: Label 'FCA', Locked = true, MaxLength = 10;
        WarehouseShipmentMethodCodeTok: Label 'EXW', Locked = true, MaxLength = 10;
        WarehouseShipmentMethodDescriptionLbl: Label 'Ex Works', MaxLength = 100;
        DeliveryShipmentMethodCodeTok: Label 'LIEFERUNG', Locked = true, MaxLength = 10;
        DeliveryShipmentMethodDescriptionLbl: Label 'Delivery', MaxLength = 100;
        DeliveredDutyPaidShipmentMethodCodeTok: Label 'DDP', Locked = true, MaxLength = 10;
        DeliveredDutyPaidShipmentMethodDescriptionLbl: Label 'Delivered Duty Paid', MaxLength = 100;
        FreeOnBoardShipmentMethodCodeTok: Label 'FOB', Locked = true, MaxLength = 10;
        FreeOnBoardShipmentMethodDescriptionLbl: Label 'Free On Board', MaxLength = 100;
        CostInsuranceFreightShipmentMethodCodeTok: Label 'CIF', Locked = true, MaxLength = 10;
        CostInsuranceFreightShipmentMethodDescriptionLbl: Label 'Cost Insurance and Freight', MaxLength = 100;


    // Shipping Unit Codes
    procedure GetShippingUnit001Tok(): Code[10]
    begin
        exit(ShippingUnit001Tok);
    end;

    procedure GetShippingUnit002Tok(): Code[10]
    begin
        exit(ShippingUnit002Tok);
    end;

    procedure GetShippingUnit003Tok(): Code[10]
    begin
        exit(ShippingUnit003Tok);
    end;

    procedure GetShippingUnit010Tok(): Code[10]
    begin
        exit(ShippingUnit010Tok);
    end;

    procedure GetShippingUnit020Tok(): Code[10]
    begin
        exit(ShippingUnit020Tok);
    end;

    procedure GetShippingUnit030Tok(): Code[10]
    begin
        exit(ShippingUnit030Tok);
    end;

    procedure GetShippingUnit080Tok(): Code[10]
    begin
        exit(ShippingUnit080Tok);
    end;

    procedure GetShippingUnit081Tok(): Code[10]
    begin
        exit(ShippingUnit081Tok);
    end;

    // Shipping Unit Descriptions
    procedure GetPackage1SmallLbl(): Text[30]
    begin
        exit(Package1SmallLbl);
    end;

    procedure GetPackage2MediumLbl(): Text[30]
    begin
        exit(Package2MediumLbl);
    end;

    procedure GetPackage3LargeLbl(): Text[30]
    begin
        exit(Package3LargeLbl);
    end;

    procedure GetEuroPalletLbl(): Text[30]
    begin
        exit(EuroPalletLbl);
    end;

    procedure GetClothingBoxWithBarLbl(): Text[30]
    begin
        exit(ClothingBoxWithBarLbl);
    end;

    procedure GetBagLbl(): Text[30]
    begin
        exit(BagLbl);
    end;

    procedure GetParcelLbl(): Text[30]
    begin
        exit(ParcelLbl);
    end;

    procedure GetParcel2Lbl(): Text[30]
    begin
        exit(Parcel2Lbl);
    end;

    // Shipping Carriers
    procedure GetDHLTok(): Code[10]
    begin
        exit(DHLTok);
    end;

    procedure GetUPSTok(): Code[10]
    begin
        exit(UPSTok);
    end;

    procedure GetStandardShippingAgentServiceCodeTok(): Code[10]
    begin
        exit(StandardShippingAgentServiceCodeTok);
    end;

    procedure GetStandardShippingAgentServiceDescriptionLbl(): Text[100]
    begin
        exit(StandardShippingAgentServiceDescriptionLbl);
    end;

    // Shipment Methods
    procedure GetCostAndFreightShipmentMethodCode(): Code[10]
    begin
        exit(CostAndFreightShipmentMethodCodeTok);
    end;

    procedure GetCostAndFreightShipmentMethodDescription(): Text[100]
    begin
        exit(CostAndFreightShipmentMethodDescriptionLbl);
    end;

    procedure GetPickupShipmentMethodCode(): Code[10]
    begin
        exit(PickupShipmentMethodCodeTok);
    end;

    procedure GetFreeCarrierShipmentMethodCode(): Code[10]
    begin
        exit(FreeCarrierShipmentMethodCodeTok);
    end;

    procedure GetWarehouseShipmentMethodCode(): Code[10]
    begin
        exit(WarehouseShipmentMethodCodeTok);
    end;

    procedure GetWarehouseShipmentMethodDescription(): Text[100]
    begin
        exit(WarehouseShipmentMethodDescriptionLbl);
    end;

    procedure GetDeliveryShipmentMethodCode(): Code[10]
    begin
        exit(DeliveryShipmentMethodCodeTok);
    end;

    procedure GetDeliveryShipmentMethodDescription(): Text[100]
    begin
        exit(DeliveryShipmentMethodDescriptionLbl);
    end;

    procedure GetDeliveredDutyPaidShipmentMethodCode(): Code[10]
    begin
        exit(DeliveredDutyPaidShipmentMethodCodeTok);
    end;

    procedure GetDeliveredDutyPaidShipmentMethodDescription(): Text[100]
    begin
        exit(DeliveredDutyPaidShipmentMethodDescriptionLbl);
    end;

    procedure GetFreeOnBoardShipmentMethodCode(): Code[10]
    begin
        exit(FreeOnBoardShipmentMethodCodeTok);
    end;

    procedure GetFreeOnBoardShipmentMethodDescription(): Text[100]
    begin
        exit(FreeOnBoardShipmentMethodDescriptionLbl);
    end;

    procedure GetCostInsuranceFreightShipmentMethodCode(): Code[10]
    begin
        exit(CostInsuranceFreightShipmentMethodCodeTok);
    end;

    procedure GetCostInsuranceFreightShipmentMethodDescription(): Text[100]
    begin
        exit(CostInsuranceFreightShipmentMethodDescriptionLbl);
    end;
}