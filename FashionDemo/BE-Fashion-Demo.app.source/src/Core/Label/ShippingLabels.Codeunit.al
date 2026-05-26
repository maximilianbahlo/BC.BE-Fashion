namespace BeTerna.Fashion.Demo.Core;

codeunit 5240882 "Shipping Labels"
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
        UPSTok: Label 'UPS', Locked = true, MaxLength = 10;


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
    procedure GetUPSTok(): Code[10]
    begin
        exit(UPSTok);
    end;
}