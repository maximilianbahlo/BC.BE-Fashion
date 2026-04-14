/// <summary>
/// [package]
/// Modules: 
/// </summary>
report 5407507 "BET FN Package Label"
{
    // Fashion: Beleg aktuell nur für Paket aus WA zu verwenden!!! Paket aus UML,... führt zu Fehler
    // 

    ApplicationArea = All;
    UsageCategory = ReportsAndAnalysis;
    DefaultLayout = RDLC;
    RDLCLayout = 'layout/PackageLabel.rdlc';

    Caption = 'Package Label';
    Extensible = true;
    Permissions = tabledata "BET FN Fashion Setup" = r,
                      tabledata "Company Information" = r,
                      tabledata "Customer" = r,
                      tabledata "Location" = r,
                      tabledata "Shipping Agent" = r,
                      tabledata "Warehouse Shipment Header" = r,
                      tabledata "BET FN Package Header" = r;

    dataset
    {
        dataitem("Package Header"; "BET FN Package Header")
        {
            DataItemTableView = sorting("No.");
            RequestFilterFields = "No.";
            column(Customer_GT_Name; Name_G)
            {
            }
            column(WhseShipmentHeader_GT__Shipment_Date_; WhseShipmentHeader_GT."Shipment Date")
            {
            }
            column(Package_Header__Package_Header___No__; "Package Header"."No.")
            {
            }
            column(Package_Header__Package_Header___Shipment_No__; "Package Header"."Shipment No.")
            {
            }
            column(ShipToAddr_1_; ShipToAddr[1])
            {
            }
            column(ShipToAddr_2_; ShipToAddr[2])
            {
            }
            column(ShipToAddr_3_; ShipToAddr[3])
            {
            }
            column(ShipToAddr_4_; ShipToAddr[4])
            {
            }
            column(ShipToAddr_5_; ShipToAddr[5])
            {
            }
            column(ShipToAddr_6_; ShipToAddr[6])
            {
            }
            column(ConsigneeAddr_1; ConsigneeAddr[1])
            {
            }
            column(ConsigneeAddr_2; ConsigneeAddr[2])
            {
            }
            column(ConsigneeAddr_3; ConsigneeAddr[3])
            {
            }
            column(ConsigneeAddr_4; ConsigneeAddr[4])
            {
            }
            column(ConsigneeAddr_5; ConsigneeAddr[5])
            {
            }
            column(ConsigneeAddr_6; ConsigneeAddr[6])
            {
            }
            column(CustomerNo_G; CustomerNo_G)
            {
            }
            column(CompanyAddr_G_1_; CompanyAddr_G[1])
            {
            }
            column(CompanyAddr_G_2_; CompanyAddr_G[2])
            {
            }
            column(CompanyAddr_G_4_; CompanyAddr_G[4])
            {
            }
            column(CompanyAddr_G_5_; CompanyAddr_G[5])
            {
            }
            column(CompanyAddr_G_6_; CompanyAddr_G[6])
            {
            }
            column(CompTextArr_G_1_; CompTextArr_G[1])
            {
            }
            column(CompTextArr_G_2_; CompTextArr_G[2])
            {
            }
            column(CustomerTextArr_G_1_; CustomerTextArr_G[1])
            {
            }
            column(CustomerTextArr_G_2_; CustomerTextArr_G[2])
            {
            }
            column(PackageNoText_G; PackageNoText_G)
            {
            }
            column(Kunde_Caption; Kunde_CaptionLbl)
            {
            }
            column(Lieferdatum_Caption; Lieferdatum_CaptionLbl)
            {
            }
            column(Paketnr__Caption; Paketnr__CaptionLbl)
            {
            }
            column(WA_Nr_Caption; WA_Nr_CaptionLbl)
            {
            }
            column(Lieferung_an_Caption; Lieferung_an_CaptionLbl)
            {
            }
            column(Absender_Caption; Absender_CaptionLbl)
            {
            }
            column(Consignee_Caption; Consignee_CaptionLbl)
            {
            }
            column(WhseShptNoBarcode; WhseShptNoBarcodeBase64)
            {
            }
            column(PackageNoBarcode; PackageNoBarcodeBase64)
            {
            }

            trigger OnAfterGetRecord()
            var
                BETFNFashionSetup: Record "BET FN Fashion Setup";
                Customer_LT: Record Customer;
                Location_LT: Record Location;
                ShippingAgent_LT: Record "Shipping Agent";
                BETCODFunctions: Codeunit "BET COD Functions";
                BETFNBarcodeMgt: Codeunit "BET FN Barcode Mgt";
                FormatAddress_LC: Codeunit "BET FN Format Address Funcs";
                BETFNICDSShipmentMgt: Codeunit "BET FN ICDS Shipment Mgt.";
                PackageFromLbl: Label 'Package %1 of %2', Comment = '%1 %2';
                VatIdNoLbl: Label 'VAT-ID No.: ';
            begin
                WhseShipmentHeader_GT.Get("Shipment No.");

                Clear(ShippingAgentText_G);
                if ShippingAgent_LT.Get(WhseShipmentHeader_GT."Shipping Agent Code") then
                    ShippingAgentText_G := ShippingAgent_LT.Name;

                Clear(ShipToAddr);
                FormatAddress_LC.PackageReceivingAddr_FN(ShipToAddr, "Package Header");

                if ShipToAddr[1] <> '' then begin
                    Clear(ConsigneeAddr);
                    FormatAddress_LC.PackageShipToAddr_FN(ConsigneeAddr, "Package Header");
                end else begin
                    Clear(ShipToAddr);
                    FormatAddress_LC.PackageShipToAddr_FN(ShipToAddr, "Package Header");
                end;

                CustomerNo_G := WhseShipmentHeader_GT."BET FN Destination No";
                //Customer_GT.Get(WhseShipmentHeader_GT."Destination No.");
                case WhseShipmentHeader_GT."BET FN Destination Type" of
                    WhseShipmentHeader_GT."BET FN Destination Type"::Customer:
                        begin
                            Customer_GT.Get(WhseShipmentHeader_GT."BET FN Destination No");
                            Name_G := CopyStr(Customer_GT.Name, 1, 50);
                        end;
                    WhseShipmentHeader_GT."BET FN Destination Type"::Location:
                        begin
                            Location_LT.Get(CopyStr(WhseShipmentHeader_GT."BET FN Destination No", 1, MaxStrLen(Location_LT.Code)));
                            Name_G := CopyStr(Location_LT.Name, 1, 50);
                        end;
                end;
                BETFNICDSShipmentMgt.SetFinalCustomerNoInPackageLabel(WhseShipmentHeader_GT, CustomerNo_G, Name_G);

                CompanyInfo_GT.Get();
                FormatAddr.Company(CompanyAddr_G, CompanyInfo_GT);
                CompTextArr_G[2] := VatIdNoLbl + CompanyInfo_GT."VAT Registration No.";

                if Customer_LT.Get(WhseShipmentHeader_GT."BET FN Destination No") then
                    CustomerTextArr_G[2] := VatIdNoLbl + Customer_LT."VAT Registration No."
                else
                    Clear(CustomerTextArr_G);

                if CountPackages_G then
                    PackageNoText_G := StrSubstNo(PackageFromLbl, CurrentPackageNo_G, PackageCount_G)
                else
                    PackageNoText_G := '';

                // Barcodes
                BETFNFashionSetup.Get();
                if BETFNFashionSetup."Create Barcodes with BE-Code" then begin
                    BETCODFunctions.SetHeight(5); //adjust inches if size in rdlc changes
                    BETCODFunctions.SetWidth(22); //adjust inches if size in rdlc changes

                    Clear(WhseShptNoBarcodeBase64);
                    WhseShptNoBarcodeBase64 := BETFNBarcodeMgt.CreateBase64ForRDLC(BETCODFunctions.CreateCode128("Package Header"."Shipment No."));

                    Clear(PackageNoBarcodeBase64);
                    PackageNoBarcodeBase64 := BETFNBarcodeMgt.CreateBase64ForRDLC(BETCODFunctions.CreateCode128("Package Header"."No."));
                end;
            end;
        }
    }

    requestpage
    {

        layout
        {
        }

        actions
        {
        }
    }

    labels
    {
    }

    var
        CompanyInfo_GT: Record "Company Information";
        Customer_GT: Record Customer;
        WhseShipmentHeader_GT: Record "Warehouse Shipment Header";
        FormatAddr: Codeunit "Format Address";
        CountPackages_G: Boolean;
        CustomerNo_G: Code[20];
        CurrentPackageNo_G: Integer;
        PackageCount_G: Integer;
        Absender_CaptionLbl: Label 'Sender:';
        Consignee_CaptionLbl: Label 'Consignee address:';
        Kunde_CaptionLbl: Label 'Customer:';
        Lieferdatum_CaptionLbl: Label 'Deliv. Date.:';
        Lieferung_an_CaptionLbl: Label 'Delivery adress:';
        Paketnr__CaptionLbl: Label 'Package No.:';
        WA_Nr_CaptionLbl: Label 'Whs.No.';
        PackageNoBarcodeBase64: Text;
        WhseShptNoBarcodeBase64: Text;
        PackageNoText_G: Text[30];
        CompanyAddr_G: array[8] of Text[50];
        CompTextArr_G: array[2] of Text[50];
        ConsigneeAddr: array[8] of Text[50];
        CustomerTextArr_G: array[2] of Text[50];
        Name_G: Text[50];
        ShipToAddr: array[8] of Text[50];
        ShippingAgentText_G: Text[250];

    procedure SetPackageCount(CountPackages_P: Boolean; CurrentPackageNo_P: Integer; PackageCount_P: Integer)
    begin
        CountPackages_G := CountPackages_P;
        CurrentPackageNo_G := CurrentPackageNo_P;
        PackageCount_G := CurrentPackageNo_P;
    end;
}

