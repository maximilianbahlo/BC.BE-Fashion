codeunit 5079419 "Format Address Functions"
{
    // beterna CLI 27.02.19 Objekt erstellt, Code-Isolierung: FN-Fkt. aus COD365 ausgelagert


    trigger OnRun()
    begin
    end;

    [Scope('OnPrem')]
    procedure WhsShipmentAddr_FN(var AddrArray_P: array[8] of Text[50]; WhsShipHeader_PT: Record "Warehouse Shipment Header"; var CustAddrArray_P: array[8] of Text[50])
    var
        WhsShipLine_LT: Record "Warehouse Shipment Line";
        SalesHeader_LT: Record "Sales Header";
        TransferHeader_LT: Record "Transfer Header";
        FormatAddress_LC: Codeunit "Format Address";
    begin
        Clear(AddrArray_P);
        Clear(CustAddrArray_P);  //BEDAV CLI 29.08.16
        WhsShipLine_LT.Reset();
        WhsShipLine_LT.SetRange("No.", WhsShipHeader_PT."No.");
        WhsShipLine_LT.SetFilter("Source No.", '<>%1', '');
        if WhsShipLine_LT.FindFirst() then
            case WhsShipLine_LT."Source Document" of
                WhsShipLine_LT."Source Document"::"Sales Order":
                    begin
                        SalesHeader_LT.Get(SalesHeader_LT."Document Type"::Order, WhsShipLine_LT."Source No.");

                        //BEDAV CLI 29.08.16 ...
                        //statt:
                        //SalesHeaderShipTo(AddrArray_P,SalesHeader_LT);
                        FormatAddress_LC.SalesHeaderShipTo(AddrArray_P, CustAddrArray_P, SalesHeader_LT);
                        //... BEDAV CLI 29.08.16

                    end;

                //BEDAV SF 10.09.15...
                WhsShipLine_LT."Source Document"::"Outbound Transfer":
                    begin
                        TransferHeader_LT.Get(WhsShipLine_LT."Source No.");
                        FormatAddress_LC.TransferHeaderTransferTo(AddrArray_P, TransferHeader_LT);
                    end;
            //...BEDAV SF 10.09.15
            end;
    end;

    [Scope('OnPrem')]
    procedure PackageShipToAddr_FN(var AddrArray: array[8] of Text[50]; var PackageHeader_PT: Record "Package Header")
    var
        FormatAddress_LC: Codeunit "Format Address";
    begin
        with PackageHeader_PT do
            FormatAddress_LC.FormatAddr(
              AddrArray, "Ship-to Name", "Ship-to Name 2", "Ship-to Contact", "Ship-to Address", "Ship-to Address 2",
              "Ship-to City", "Ship-to Post Code", "Ship-to County", "Ship-to Country/Region Code");
    end;

    [Scope('OnPrem')]
    procedure PostedWhseShipmentAddr_FN(var AddrArray: array[8] of Text[50]; var PostedWhseShipmentHeader_PT: Record "Posted Whse. Shipment Header")
    var
        FormatAddress_LC: Codeunit "Format Address";
    begin
        with PostedWhseShipmentHeader_PT do
            FormatAddress_LC.FormatAddr(
              AddrArray, "Ship-to Name", "Ship-to Name 2", "Ship-to Contact", "Ship-to Address", "Ship-to Address 2",
              "Ship-to City", "Ship-to Post Code", "Ship-to County", "Ship-to Country/Region Code");
    end;

    [Scope('OnPrem')]
    procedure Location_FN(var AddrArray: array[8] of Text[50]; var Location: Record Location)
    var
        FormatAddress_LC: Codeunit "Format Address";
    begin
        // Fashion BEDAV SF 25.05.16
        with Location do
            FormatAddress_LC.FormatAddr(AddrArray, Name, "Name 2", Contact, Address, "Address 2", City, "Post Code", County, "Country/Region Code");
    end;
}

