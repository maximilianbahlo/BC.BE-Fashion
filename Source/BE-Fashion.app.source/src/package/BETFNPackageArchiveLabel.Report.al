/// <summary>
/// [package]
/// Modules: 
/// </summary>
report 5079462 "BET FN Package Archive Label"
{
    // Fashion: Beleg aktuell nur für Paket aus WA zu verwenden!!! Paket aus UML,... führt zu Fehler
    DefaultLayout = RDLC;

    RDLCLayout = 'layout/PackageArchiveLabel.rdlc';
    ApplicationArea = All;
    UsageCategory = ReportsAndAnalysis;
    Caption = 'Package Label';

    dataset
    {
        dataitem("Package Header Archive"; "BET FN Package Header Archive")
        {
            DataItemTableView = SORTING("No.");
            RequestFilterFields = "No.";
            column(Customer_GT_Name; Name_G)
            {
            }
            column(WhseShipmentHeader_GT__Shipment_Date_; PostedWhseShipmentHeader_GT."Shipment Date")
            {
            }
            column(Package_Header__Package_Header___No__; "Package Header Archive"."No.")
            {
            }
            column(Package_Header__Package_Header___Shipment_No__; "Package Header Archive"."Shipment No.")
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
            column(ShipToAddr_6_; ShipToAddr[6])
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
            column(WarehouseShipmentBarcodeTempBlob_PackageHeader; TempWhseShptNoTenantMedia_GTT.Content)
            {
            }
            column(PackageNoBarcodeTempBlob_PackageHeader; TempPackageNoTenantMedia_GTT.Content)
            {
            }

            trigger OnAfterGetRecord()
            var
                Customer_LT: Record Customer;
                Location_LT: Record Location;
                ShippingAgent_LT: Record "Shipping Agent";
                BarcodeScanMgt_LC: Codeunit "BET FN Barcode Scan Mgt";
                FormatAddress_LC: Codeunit "BET FN Format Address Funcs";
                WhseShptNoOutStream_L: OutStream;
                WhseShptNoInStream_L: InStream;
                PackageNoOutStream_L: OutStream;
                PackageNoInStream_L: InStream;
                VatIdNoLbl: Label 'VAT-ID No.: ';
                PackageFromLbl: Label 'Package %1 from %2', Comment = '%1 %2';
            begin
                PostedWhseShipmentHeader_GT.Reset();
                PostedWhseShipmentHeader_GT.SetFilter("Whse. Shipment No.", "Shipment No.");
                PostedWhseShipmentHeader_GT.FindFirst();

                Clear(ShippingAgentText_G);
                if ShippingAgent_LT.Get(PostedWhseShipmentHeader_GT."Shipping Agent Code") then
                    ShippingAgentText_G := ShippingAgent_LT.Name;

                Clear(ShipToAddr);
                FormatAddress_LC.PackageArchiveShipToAddr_FN(ShipToAddr, "Package Header Archive");

                CustomerNo_G := PostedWhseShipmentHeader_GT."BET FN Destination No";

                //BEDAV LT 09.07.15...
                //Customer_GT.Get(WhseShipmentHeader_GT."Destination No.");
                case PostedWhseShipmentHeader_GT."BET FN Destination Type" of
                    PostedWhseShipmentHeader_GT."BET FN Destination Type"::Customer:
                        begin
                            Customer_GT.Get(PostedWhseShipmentHeader_GT."BET FN Destination No");
                            Name_G := Customer_LT.Name;
                        end;
                    PostedWhseShipmentHeader_GT."BET FN Destination Type"::Location:
                        begin
                            Location_LT.Get(PostedWhseShipmentHeader_GT."BET FN Destination No");
                            Name_G := Location_LT.Name;
                        end;
                end;
                //...BEDAV LT 09.07.15

                CompanyInfo_GT.Get();
                FormatAddr.Company(CompanyAddr_G, CompanyInfo_GT);
                CompTextArr_G[2] := VatIdNoLbl + CompanyInfo_GT."VAT Registration No.";

                if Customer_LT.Get(PostedWhseShipmentHeader_GT."BET FN Destination No") then
                    CustomerTextArr_G[2] := VatIdNoLbl + Customer_LT."VAT Registration No."
                else
                    Clear(CustomerTextArr_G);

                if CountPackages_G then
                    PackageNoText_G := StrSubstNo(PackageFromLbl, CurrentPackageNo_G, PackageCount_G)
                else
                    PackageNoText_G := '';

                // beterna OW 01.07.20 ...
                TempWhseShptNoTenantMedia_GTT.Reset();
                TempWhseShptNoTenantMedia_GTT.DeleteAll();
                Clear(BarcodeScanMgt_LC);
                BarcodeScanMgt_LC.Generate128BarcodeFromStringToTempBlob(WhseShptNoTempBlob_GC,
                                                                         "Shipment No.",
                                                                         false,
                                                                         1200, //Width
                                                                         300 //Height
                                                                        );
                if WhseShptNoTempBlob_GC.HasValue() then begin
                    WhseShptNoTempBlob_GC.CreateInStream(WhseShptNoInStream_L);
                    TempWhseShptNoTenantMedia_GTT.Content.CreateOutStream(WhseShptNoOutStream_L);
                    CopyStream(WhseShptNoOutStream_L, WhseShptNoInStream_L);
                end;

                TempWhseShptNoTenantMedia_GTT.Reset();
                TempWhseShptNoTenantMedia_GTT.DeleteAll();
                Clear(BarcodeScanMgt_LC);
                BarcodeScanMgt_LC.Generate128BarcodeFromStringToTempBlob(WhseShptNoTempBlob_GC,
                                                                         "No.",
                                                                         false,
                                                                         1200, //Width
                                                                         300 //Height
                                                                        );
                if PackageNoTempBlob_GC.HasValue() then begin
                    PackageNoTempBlob_GC.CreateInStream(PackageNoInStream_L);
                    TempPackageNoTenantMedia_GTT.Content.CreateOutStream(PackageNoOutStream_L);
                    CopyStream(PackageNoOutStream_L, PackageNoInStream_L);
                end;
                // ... beterna OW 01.07.20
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
        PostedWhseShipmentHeader_GT: Record "Posted Whse. Shipment Header";
        TempPackageNoTenantMedia_GTT: Record "Tenant Media" temporary;
        TempWhseShptNoTenantMedia_GTT: Record "Tenant Media" temporary;
        WhseShptNoTempBlob_GC: Codeunit "Temp Blob";
        PackageNoTempBlob_GC: Codeunit "Temp Blob";
        FormatAddr: Codeunit "Format Address";
        CountPackages_G: Boolean;
        BarcodeCustomer_G: Code[20];
        BarcodePackageNo_G: Code[20];
        CustomerNo_G: Code[20];
        WhsNo_G: Code[20];
        "---------": Integer;
        CurrentPackageNo_G: Integer;
        PackageCount_G: Integer;
        Kunde_CaptionLbl: Label 'Customer:';
        CustomOrderNoLbl: Label 'Customer Order No.:  "';
        Lieferdatum_CaptionLbl: Label 'Deliv. Date.:';
        Lieferung_an_CaptionLbl: Label 'Delivery adress:';
        Paketnr__CaptionLbl: Label 'Package No.:';
        Absender_CaptionLbl: Label 'Sender:';
        ShippingNoLbl: Label 'Shipping No.:  ';
        WA_Nr_CaptionLbl: Label 'Whs.No.';
        PackageNoText_G: Text[30];
        TargetShipTo_G: Text[30];
        CompanyAddr_G: array[8] of Text[50];
        CompTextArr_G: array[2] of Text[50];
        CustomerTextArr_G: array[2] of Text[50];
        Name_G: Text[50];
        ShipToAddr: array[8] of Text[50];
        ShipToAddr2: array[8] of Text[50];
        TargetShipToBranch_G: Text[50];
        ShippingAgentText_G: Text[250];

    [Scope('OnPrem')]
    procedure SetPackageCount(CountPackages_P: Boolean; CurrentPackageNo_P: Integer; PackageCount_P: Integer)
    begin
        CountPackages_G := CountPackages_P;
        CurrentPackageNo_G := CurrentPackageNo_P;
        PackageCount_G := CurrentPackageNo_P;
    end;
}

