/// <summary>
/// [package]
/// Modules: 
/// </summary>
report 5407507 "BET FN Package Label"
{
    // Fashion: Beleg aktuell nur für Paket aus WA zu verwenden!!! Paket aus UML,... führt zu Fehler
    // 
    // BEDAV LT 09.07.15 Beachtung wenn WA aus UA dann kein Debitor vorhanden
    // beterna CLI 05.03.19 Code-Isolierung: Variable FormatAddress_LC in Trigger "Package Header - OnAfterGetRecord" angepasst (COD365 -> COD5079419)

    ApplicationArea = All;
    UsageCategory = ReportsAndAnalysis;
    DefaultLayout = RDLC;
    RDLCLayout = 'layout/PackageLabel.rdlc';

    Caption = 'Package Label';

    dataset
    {
        dataitem("Package Header"; "BET FN Package Header")
        {
            DataItemTableView = SORTING("No.");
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
                ShippingAgent_LT: Record "Shipping Agent";
                Location_LT: Record Location;
                BarcodeScanMgt_LC: Codeunit "BET FN Barcode Scan Mgt";
                FormatAddress_LC: Codeunit "BET FN Format Address Funcs";
                BETCODFunctions: Codeunit "BET COD Functions";
                BETFNBarcodeMgt: Codeunit "BET FN Barcode Mgt";
                WhseShptNoOutStream_L: OutStream;
                WhseShptNoInStream_L: InStream;
                PackageNoOutStream_L: OutStream;
                PackageNoInStream_L: InStream;
                VatIdNoLbl: Label 'VAT-ID No.: ';
                PackageFromLbl: Label 'Package %1 of %2', Comment = '%1 %2';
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

                //BEDAV LT 09.07.15...
                //Customer_GT.Get(WhseShipmentHeader_GT."Destination No.");
                case WhseShipmentHeader_GT."BET FN Destination Type" of
                    WhseShipmentHeader_GT."BET FN Destination Type"::Customer:
                        begin
                            Customer_GT.Get(WhseShipmentHeader_GT."BET FN Destination No");
                            Name_G := Customer_LT.Name;
                        end;
                    WhseShipmentHeader_GT."BET FN Destination Type"::Location:
                        begin
                            Location_LT.Get(WhseShipmentHeader_GT."BET FN Destination No");
                            Name_G := Location_LT.Name;
                        end;
                end;
                //...BEDAV LT 09.07.15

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
        WhseShipmentHeader_GT: Record "Warehouse Shipment Header";
        CompanyInfo_GT: Record "Company Information";
        Customer_GT: Record Customer;
        WhseShptNoTempBlob_GC: Codeunit "Temp Blob";
        PackageNoTempBlob_GC: Codeunit "Temp Blob";
        CreateVariants_GC: Codeunit "BET FN Create Vrnts And More";
        FormatAddr: Codeunit "Format Address";
        BarcodePackageNo_G: Code[20];
        WhsNo_G: Code[20];
        ShipToAddr: array[8] of Text[50];
        ShippingAgentText_G: Text[250];
        CustomerNo_G: Code[20];
        CompTextArr_G: array[2] of Text[50];
        CustomerTextArr_G: array[2] of Text[50];
        CompanyAddr_G: array[8] of Text[50];
        ConsigneeAddr: array[8] of Text[50];
        PackageNoText_G: Text[30];
        CurrentPackageNo_G: Integer;
        PackageCount_G: Integer;
        CountPackages_G: Boolean;
        Name_G: Text[50];
        Kunde_CaptionLbl: Label 'Customer:';
        Lieferdatum_CaptionLbl: Label 'Deliv. Date.:';
        Paketnr__CaptionLbl: Label 'Package No.:';
        WA_Nr_CaptionLbl: Label 'Whs.No.';
        Lieferung_an_CaptionLbl: Label 'Delivery adress:';
        WhseShptNoBarcodeBase64: Text;
        PackageNoBarcodeBase64: Text;
        Absender_CaptionLbl: Label 'Sender:';
        Consignee_CaptionLbl: Label 'Consignee address:';

    procedure SetPackageCount(CountPackages_P: Boolean; CurrentPackageNo_P: Integer; PackageCount_P: Integer)
    begin
        CountPackages_G := CountPackages_P;
        CurrentPackageNo_G := CurrentPackageNo_P;
        PackageCount_G := CurrentPackageNo_P;
    end;
}

