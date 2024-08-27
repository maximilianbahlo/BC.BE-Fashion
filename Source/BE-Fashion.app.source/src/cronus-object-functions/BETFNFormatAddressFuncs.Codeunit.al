/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5079419 "BET FN Format Address Funcs"
{


    /// <summary>
    /// WhsShipmentAddr_FN.
    /// </summary>
    /// <param name="AddrArray_P">VAR array[8] of Text[50].</param>
    /// <param name="WhsShipHeader_PT">Record "Warehouse Shipment Header".</param>
    /// <param name="CustAddrArray_P">VAR array[8] of Text[50].</param>
    procedure WhsShipmentAddr_FN(var AddrArray_P: array[8] of Text[50]; WhsShipHeader_PT: Record "Warehouse Shipment Header"; var CustAddrArray_P: array[8] of Text[50])
    var
        SalesHeader_LT: Record "Sales Header";
        TransferHeader_LT: Record "Transfer Header";
        WhsShipLine_LT: Record "Warehouse Shipment Line";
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

    /// <summary>
    /// PackageShipToAddr_FN.
    /// </summary>
    /// <param name="AddrArray">VAR array[8] of Text[50].</param>
    /// <param name="PackageHeader_PT">VAR Record "BET FN Package Header".</param>
    procedure PackageShipToAddr_FN(var AddrArray: array[8] of Text[50]; var PackageHeader_PT: Record "BET FN Package Header")
    var
        FormatAddress_LC: Codeunit "Format Address";
        IsHandled: Boolean;
    begin
        IsHandled := false;
        OnBeforePackageShipToAddr(AddrArray, PackageHeader_PT, IsHandled);
        if not IsHandled then
            FormatAddress_LC.FormatAddr(
                  AddrArray, PackageHeader_PT."Ship-to Name", PackageHeader_PT."Ship-to Name 2", PackageHeader_PT."Ship-to Contact", PackageHeader_PT."Ship-to Address", PackageHeader_PT."Ship-to Address 2",
                  PackageHeader_PT."Ship-to City", PackageHeader_PT."Ship-to Post Code", PackageHeader_PT."Ship-to County", PackageHeader_PT."Ship-to Country/Region Code");
    end;

    /// <summary>
    /// PackageReceivingAddr_FN.
    /// </summary>
    /// <param name="AddrArray">VAR array[8] of Text[50].</param>
    /// <param name="PackageHeader_PT">VAR Record "BET FN Package Header".</param>
    procedure PackageReceivingAddr_FN(var AddrArray: array[8] of Text[50]; var PackageHeader_PT: Record "BET FN Package Header")
    var
        FormatAddress_LC: Codeunit "Format Address";
        IsHandled: Boolean;
    begin
        IsHandled := false;
        OnBeforePackageReceivingAddr(AddrArray, PackageHeader_PT, IsHandled);
        if not IsHandled then
            FormatAddress_LC.FormatAddr(
                  AddrArray, PackageHeader_PT."BET FN Receiving Name", PackageHeader_PT."BET FN Receiving Name 2", PackageHeader_PT."BET FN Receiving Contact", PackageHeader_PT."BET FN Receiving Address", PackageHeader_PT."BET FN Receiving Address 2",
                  PackageHeader_PT."BET FN Receiving City", PackageHeader_PT."BET FN Receiving Post Code", PackageHeader_PT."BET FN Receiving County", PackageHeader_PT."BET FN Rec. Country/Region");
    end;

    /// <summary>
    /// PackageArchiveShipToAddr_FN.
    /// </summary>
    /// <param name="AddrArray">VAR array[8] of Text[50].</param>
    /// <param name="PackageHeaderArchive_PT">VAR Record "BET FN Package Header Archive".</param>
    procedure PackageArchiveShipToAddr_FN(var AddrArray: array[8] of Text[50]; var PackageHeaderArchive_PT: Record "BET FN Package Header Archive")
    var
        FormatAddress_LC: Codeunit "Format Address";
        IsHandled: Boolean;
    begin
        IsHandled := false;
        OnBeforePackageArchiveShipToAddr(AddrArray, PackageHeaderArchive_PT, IsHandled);
        if not IsHandled then
            FormatAddress_LC.FormatAddr(
                  AddrArray, PackageHeaderArchive_PT."Ship-to Name", PackageHeaderArchive_PT."Ship-to Name 2", PackageHeaderArchive_PT."Ship-to Contact", PackageHeaderArchive_PT."Ship-to Address", PackageHeaderArchive_PT."Ship-to Address 2",
                  PackageHeaderArchive_PT."Ship-to City", PackageHeaderArchive_PT."Ship-to Post Code", PackageHeaderArchive_PT."Ship-to County", PackageHeaderArchive_PT."Ship-to Country/Region Code");
    end;

    /// <summary>
    /// PackageArchiveReceivingAddr_FN.
    /// </summary>
    /// <param name="AddrArray">VAR array[8] of Text[50].</param>
    /// <param name="PackageHeaderArchive_PT">VAR Record "BET FN Package Header Archive".</param>
    procedure PackageArchiveReceivingAddr_FN(var AddrArray: array[8] of Text[50]; var PackageHeaderArchive_PT: Record "BET FN Package Header Archive")
    var
        FormatAddress_LC: Codeunit "Format Address";
        IsHandled: Boolean;
    begin
        IsHandled := false;
        OnBeforePackageArchiveReceivingAddr(AddrArray, PackageHeaderArchive_PT, IsHandled);
        if not IsHandled then
            FormatAddress_LC.FormatAddr(
                  AddrArray, PackageHeaderArchive_PT."BET FN Receiving Name", PackageHeaderArchive_PT."BET FN Receiving Name 2", PackageHeaderArchive_PT."BET FN Receiving Contact", PackageHeaderArchive_PT."BET FN Receiving Address", PackageHeaderArchive_PT."BET FN Receiving Address 2",
                  PackageHeaderArchive_PT."BET FN Receiving City", PackageHeaderArchive_PT."BET FN Receiving Post Code", PackageHeaderArchive_PT."BET FN Receiving County", PackageHeaderArchive_PT."BET FN Rec. Country/Region");
    end;

    /// <summary>
    /// PostedWhseShipmentAddr_FN.
    /// </summary>
    /// <param name="AddrArray">VAR array[8] of Text[50].</param>
    /// <param name="PostedWhseShipmentHeader_PT">VAR Record "Posted Whse. Shipment Header".</param>
    procedure PostedWhseShipmentAddr_FN(var AddrArray: array[8] of Text[50]; var PostedWhseShipmentHeader_PT: Record "Posted Whse. Shipment Header")
    var
        FormatAddress_LC: Codeunit "Format Address";
        IsHandled: Boolean;
    begin
        IsHandled := false;
        OnBeforePostedWhseShipmentAddr(AddrArray, PostedWhseShipmentHeader_PT, IsHandled);
        if not IsHandled then
            FormatAddress_LC.FormatAddr(
                  AddrArray, PostedWhseShipmentHeader_PT."BET FN Ship To Name", PostedWhseShipmentHeader_PT."BET FN Ship To Name 2", PostedWhseShipmentHeader_PT."BET FN Ship To Contact", PostedWhseShipmentHeader_PT."BET FN Ship To Address", PostedWhseShipmentHeader_PT."BET FN Ship To Address 2",
                  PostedWhseShipmentHeader_PT."BET FN Ship To City", PostedWhseShipmentHeader_PT."BET FN Ship To Posting Code", PostedWhseShipmentHeader_PT."BET FN Ship To County", PostedWhseShipmentHeader_PT."BET FN Ship To Cntry Rgn Code");
    end;

    /// <summary>
    /// Location_FN.
    /// </summary>
    /// <param name="AddrArray">VAR array[8] of Text[50].</param>
    /// <param name="Location">VAR Record Location.</param>
    procedure Location_FN(var AddrArray: array[8] of Text[50]; var Location: Record Location)
    var
        FormatAddress_LC: Codeunit "Format Address";
    begin
        // Fashion BEDAV SF 25.05.16
        FormatAddress_LC.FormatAddr(AddrArray, Location.Name, Location."Name 2", Location.Contact, Location.Address, Location."Address 2", Location.City, Location."Post Code", Location.County, Location."Country/Region Code");
    end;

    // Events    
    [IntegrationEvent(false, false)]
    local procedure OnBeforePackageShipToAddr(var AddrArray: array[8] of Text[50]; var PackageHeader_PT: Record "BET FN Package Header"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforePackageReceivingAddr(var AddrArray: array[8] of Text[50]; var PackageHeader_PT: Record "BET FN Package Header"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforePackageArchiveShipToAddr(var AddrArray: array[8] of Text[50]; var PackageHeaderArchive_PT: Record "BET FN Package Header Archive"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforePackageArchiveReceivingAddr(var AddrArray: array[8] of Text[50]; var PackageHeaderArchive_PT: Record "BET FN Package Header Archive"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforePostedWhseShipmentAddr(var AddrArray: array[8] of Text[50]; var PostedWhseShipmentHeader_PT: Record "Posted Whse. Shipment Header"; var IsHandled: Boolean)
    begin
    end;

}

