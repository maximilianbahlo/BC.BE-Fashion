#pragma warning disable LC0015 // Obsolete codeunit
#pragma warning disable LC0011
#pragma warning disable AA0247
codeunit 5594496 "BET FD Create Ship-to Address"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#37634 Replaced by new demo data creation framework. (I did it better)';
    ObsoleteTag = '27.0';
    trigger OnRun()
    begin
        CreateShipToAddresses();
    end;

    /// <summary>
    /// Creates ship-to address
    /// </summary>
    /// <param name="ShipToAddress"></param>
    /// <param name="Code"></param>
    /// <param name="CustomerNo"></param>
    /// <param name="Name"></param>
    /// <param name="Address"></param>
    /// <param name="City"></param>
    /// <param name="PostCode"></param>
    /// <param name="CountryCode"></param>
    local procedure CreateShipToAddress(var ShipToAddress: Record "Ship-to Address"; Code: Code[10]; CustomerNo: Code[20]; Name: Text[100]; Address: Text[100]; City: Text[30]; PostCode: Code[20]; CountryCode: Code[10])
    begin
        ShipToAddress.Init();
        ShipToAddress."Customer No." := CustomerNo;
        ShipToAddress.Code := Code;
        ShipToAddress.Name := Name;
        ShipToAddress.Address := Address;
        ShipToAddress.City := City;
        ShipToAddress."Post Code" := PostCode;
        ShipToAddress."Country/Region Code" := CountryCode;
        ShipToAddress.Insert();
    end;

    /// <summary>
    /// Creates ship-to addresses for customers
    /// </summary>
    local procedure CreateShipToAddresses()
    var
        ShipToAddress: Record "Ship-to Address";
    begin
        Clear(ShipToAddress);
        CreateShipToAddress(ShipToAddress, '01', '10200', 'TrendyWays GmbH', 'Karl-Liebknecht-Straße 456', 'Muenchen', '81243', 'DE');
        Clear(ShipToAddress);
        CreateShipToAddress(ShipToAddress, '1', '11000', 'ActiveWear GmbH', 'August-Bebel-Straße 201', 'Leipzig', '04228', 'DE');
    end;
}