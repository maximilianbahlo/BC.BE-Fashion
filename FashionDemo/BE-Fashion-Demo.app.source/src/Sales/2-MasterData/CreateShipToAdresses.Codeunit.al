namespace BeTerna.Fashion.Demo.Sales;

using Microsoft.Sales.Customer;
using BeTerna.Fashion.Demo.Core;
using BeTerna.Fashion.Demo.Inventory;
using BeTerna.Fashion.Demo.Tool;

codeunit 5240951 "Create Ship To Adresses"
{
    Access = Internal;
    Permissions =
                    tabledata "Ship-to Address" = rimd;

    var
        ShipToAddressGlobal: Record "Ship-to Address";
        SalesLabels: Codeunit "Sales Labels";
        CustomerNameLabels: Codeunit "Customer Name Labels";
        AddressLabels: Codeunit "All Address Labels";
        CustomerModule: Codeunit "Create Fashion Customer";
        CountryRegionModule: Codeunit "Country/Region";

    trigger OnRun()
    var
        DemoToolHelper: Codeunit "Demo Tool Helper";
    begin
        if DemoToolHelper.IsDataCreationTypeMinimal() then
            exit;

        CreateShipToAddressKarlLiebknechtStr456();
        CreateShipToAddressAugustBebelStr201();
    end;

    procedure CreateShipToAddressKarlLiebknechtStr456() STAResult: List of [Code[20]]
    begin
        Clear(ShipToAddressGlobal);
        CreateShipToAddress(ShipToAddressGlobal, SalesLabels.GetShipToAddr01Tok(), CustomerModule.CreateCustomerTrendyWaysGmbH(), CustomerNameLabels.GetCustomerNameTrendyWaysGmbHLbl(), AddressLabels.GetKarlLiebknechtStr456Lbl(), AddressLabels.GetMunichLbl(), AddressLabels.GetPostCode81243Tok(), CountryRegionModule.CreateGermany());

        STAResult.Add(ShipToAddressGlobal."Customer No.");
        STAResult.Add(ShipToAddressGlobal.Code);
    end;

    procedure CreateShipToAddressAugustBebelStr201() STAResult: List of [Code[20]]
    begin
        Clear(ShipToAddressGlobal);
        CreateShipToAddress(ShipToAddressGlobal, SalesLabels.GetShipToAddr1Tok(), CustomerModule.CreateCustomerActiveWearGmbH(), CustomerNameLabels.GetCustomerNameActiveWearGmbHLbl(), AddressLabels.GetAugustBebelStr201Lbl(), AddressLabels.GetLeipzigLbl(), AddressLabels.GetPostCode04228Tok(), CountryRegionModule.CreateGermany());

        STAResult.Add(ShipToAddressGlobal."Customer No.");
        STAResult.Add(ShipToAddressGlobal.Code);
    end;

    local procedure CreateShipToAddress(var ShipToAddress: Record "Ship-to Address"; Code: Code[10]; CustomerNo: Code[20]; Name: Text[100]; Address: Text[100]; City: Text[30]; PostCode: Code[20]; CountryCode: Code[10])
    begin
        if ShipToAddress.Get(CustomerNo, Code) then
            exit;
        ShipToAddress.Init();
        ShipToAddress.Validate("Customer No.", CustomerNo);
        ShipToAddress.Validate("Code", Code);
        ShipToAddress.Validate("Name", Name);
        ShipToAddress.Validate("Address", Address);
        ShipToAddress.Validate("City", City);
        ShipToAddress.Validate("Post Code", PostCode);
        ShipToAddress.Validate("Country/Region Code", CountryCode);
        ShipToAddress.Insert();
    end;
}