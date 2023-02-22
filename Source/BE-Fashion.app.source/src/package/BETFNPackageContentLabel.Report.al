/// <summary>
/// [package]
/// Modules: 
/// </summary>
report 5079415 "BET FN Package Content Label"
{
    // beterna CLI 05.03.19 Code-Isolierung: Anpassung Variable FormatAddr_LC in Trigger "Package Header - OnAfterGetRecord" (COD365 -> COD5079419)

    ApplicationArea = All;
    UsageCategory = ReportsAndAnalysis;
    DefaultLayout = RDLC;
    RDLCLayout = 'layout/PackageContentLabel.rdlc';

    Caption = 'Package Content Label';
    PreviewMode = PrintLayout;

    dataset
    {
        dataitem("Package Header"; "BET FN Package Header")
        {
            RequestFilterFields = "No.";
            column(No_PackageHeader; "No.")
            {
            }
            dataitem(SendHeaderFields; "Integer")
            {
                DataItemTableView = SORTING(Number) WHERE(Number = CONST(1));
                column(Package_ContentCaption; Package_ContentCaptionLbl)
                {
                }
                column(PageCaption; PageTxt)
                {
                }
                column(Recipient_Caption; Recipient_CaptionLbl)
                {
                }
                column(DestinationNo_WhsShipHeader; WhsShipHeader_GT."BET FN Destination No")
                {
                }
                column(ShipToAddr1; ShipToAddr[1])
                {
                }
                column(ShipToAddr2; ShipToAddr[2])
                {
                }
                column(ShipToAddr3; ShipToAddr[3])
                {
                }
                column(ShipToAddr4; ShipToAddr[4])
                {
                }
                column(ShipToAddr5; ShipToAddr[5])
                {
                }
                column(ShipToAddr6; ShipToAddr[6])
                {
                }
                column(ShipToAddr7; ShipToAddr[7])
                {
                }
                column(ShipToAddr8; ShipToAddr[8])
                {
                }
                column(Sender_Caption; Sender_CaptionLbl)
                {
                }
                column(CompanyAddr1; CompanyAddr_G[1])
                {
                }
                column(CompanyAddr2; CompanyAddr_G[2])
                {
                }
                column(CompanyAddr3; CompanyAddr_G[3])
                {
                }
                column(CompanyAddr4; CompanyAddr_G[4])
                {
                }
                column(CompanyAddr5; CompanyAddr_G[5])
                {
                }
                column(CompanyAddr6; CompanyAddr_G[6])
                {
                }
                column(CompanyAddr7; CompanyAddr_G[7])
                {
                }
                column(CompanyAddr8; CompanyAddr_G[8])
                {
                }
                column(LogoPositiononDocuments_SalesSetup; Format(SalesSetup_GT."Logo Position on Documents", 0, 2))
                {
                }
                column(BoxCaption; BoxCaptionLbl)
                {
                }
                column(WeightCaption; WeightCaptionLbl)
                {
                }
                column(Package_Header_Weight; "Package Header".Weight)
                {
                }
                column(kgCaption; kgCaptionLbl)
                {
                }
                column(DocNoAsBarcodeNew_G; DocNoBarcodeBase64)
                {
                }
                column(ShipNo_PackageLine; TempPackageLine_GTT."Shipment No.")
                {
                }
            }
            dataitem("Package Line"; "Integer")
            {
                DataItemTableView = SORTING(Number);
                column(Number_PackageLine; Number)
                {
                }
                column(ItemNo_PackageLine_Caption; article_numberCaptionLbl)
                {
                }
                column(ItemNo_PackageLine; TempPackageLine_GTT."Item No.")
                {
                }
                column(Description_Item_Caption; DescriptionCaptionLbl)
                {
                }
                column(Description_Item; Item_GT.Description)
                {
                }
                column(SizeRun_PackageLine_Caption; SRLbl)
                {
                }
                column(SizeRun_PackageLine; TempPackageLine_GTT."Size Run")
                {
                }
                column(Size_PackageLine_Caption; SizeCaptionLbl)
                {
                }
                column(Size_PackageLine; TempPackageLine_GTT.Size)
                {
                }
                column(Colour_PackageLine_Caption; ColourCaptionLbl)
                {
                }
                column(Colour_PackageLine; TempPackageLine_GTT.Colour)
                {
                }
                column(ColourDescription_PackageLine; TempPackageLine_GTT."Colour Description")
                {
                }
                column(Quantity_PackageLine_Caption; Quant_CaptionLbl)
                {
                }
                column(Quantity_PackageLine; TempPackageLine_GTT.Quantity)
                {
                    DecimalPlaces = 0 : 5;
                }
                column(Total_Caption; Total_CaptionLbl)
                {
                }
                column(TotalQty; TotalQty_G)
                {
                    DecimalPlaces = 0 : 5;
                }

                trigger OnAfterGetRecord()
                var
                    SizesAssigned_LT: Record "BET FN Sizes Assigned";
                begin
                    if Number = 1 then
                        TempPackageLine_GTT.FindSet()
                    else
                        TempPackageLine_GTT.Next();

                    if not Item_GT.Get(TempPackageLine_GTT."Item No.") then
                        Clear(Item_GT);

                    TotalQty_G += TempPackageLine_GTT.Quantity;

                    if SizesAssigned_LT.Get(TempPackageLine_GTT."Size Run", TempPackageLine_GTT.Size) then
                        if SizesAssigned_LT."Print Size" <> '' then
                            TempPackageLine_GTT.Size := SizesAssigned_LT."Print Size";

                    TempPackageLine_GTT.CalcFields("Colour Description");
                end;

                trigger OnPreDataItem()
                begin
                    TempPackageLine_GTT.Reset();
                    SetRange(Number, 1, TempPackageLine_GTT.Count());
                end;
            }

            trigger OnAfterGetRecord()
            var
                BETFNFashionSetup: Record "BET FN Fashion Setup";
                Location_LT: Record Location;
                FormatAddr_LC: Codeunit "BET FN Format Address Funcs";
                Language_LC: Codeunit Language;
                BarcodeScanMgt_LC: Codeunit "BET FN Barcode Scan Mgt";
                BETCODFunctions: Codeunit "BET COD Functions";
                BETFNBarcodeMgt: Codeunit "BET FN Barcode Mgt";
                OutStream_L: OutStream;
                InStream_L: InStream;
            begin
                WhsShipHeader_GT.Get("Shipment No.");

                if Customer_GT.Get(WhsShipHeader_GT."BET FN Destination No") then
                    CurrReport.Language := Language_LC.GetLanguageIdOrDefault(Customer_GT."Language Code");

                Clear(ShipToAddr);
                Clear(FormatAddr_LC);
                FormatAddr_LC.PackageShipToAddr_FN(ShipToAddr, "Package Header");

                Location_LT.Get(WhsShipHeader_GT."Location Code");
                FormatAddr_LC.Location_FN(CompanyAddr_G, Location_LT);
                TotalQty_G := 0;

                TempPackageLine_GTT.Reset();
                TempPackageLine_GTT.DeleteAll();
                FillTempPackageLines(TempPackageLine_GTT, "No.");

                // // beterna OW 01.07.20 ...
                // TempBarcodeTenantMedia_GTT.Reset();
                // TempBarcodeTenantMedia_GTT.DeleteAll();
                // Clear(BarcodeScanMgt_LC);
                // BarcodeScanMgt_LC.Generate128BarcodeFromStringToTempBlob(BarcodeTempBlob_GC,
                //                                                          "No.",
                //                                                          false,
                //                                                          1200, //Width
                //                                                          300 //Height
                //                                                         );
                // if BarcodeTempBlob_GC.HasValue() then begin
                //     BarcodeTempBlob_GC.CreateInStream(InStream_L);
                //     TempBarcodeTenantMedia_GTT.Content.CreateOutStream(OutStream_L);
                //     CopyStream(OutStream_L, InStream_L);
                // end;
                // // ... beterna OW 01.07.20

                BETFNFashionSetup.Get();
                if BETFNFashionSetup."Create Barcodes with BE-Code" then begin
                    BETCODFunctions.SetHeight(5); //adjust inches if size in rdlc changes
                    BETCODFunctions.SetWidth(22); //adjust inches if size in rdlc changes

                    Clear(DocNoBarcodeBase64);
                    DocNoBarcodeBase64 := BETFNBarcodeMgt.CreateBase64ForRDLC(BETCODFunctions.CreateCode128("No."));
                end;
            end;
        }
    }

    requestpage
    {
        SaveValues = true;

        layout
        {
        }

        actions
        {
        }
    }

    labels
    {
        ShipNo_lbl = 'Ship. No.';
    }

    trigger OnPreReport()
    begin
        SalesSetup_GT.Get();
        CompanyInf_GT.Get();
    end;

    var
        CompanyInf_GT: Record "Company Information";
        Customer_GT: Record Customer;
        Item_GT: Record Item;
        TempPackageLine_GTT: Record "BET FN Package Line" temporary;
        SalesSetup_GT: Record "Sales & Receivables Setup";
        WhsShipHeader_GT: Record "Warehouse Shipment Header";
        TotalQty_G: Decimal;
        BoxCaptionLbl: Label 'Box';
        ColourCaptionLbl: Label 'Colour';
        DescriptionCaptionLbl: Label 'Description';
        article_numberCaptionLbl: Label 'Item No.';
        kgCaptionLbl: Label 'kg';
        Package_ContentCaptionLbl: Label 'Package Content';
        PageTxt: Label 'Page';
        Quant_CaptionLbl: Label 'Quant.';
        Recipient_CaptionLbl: Label 'Recipient:';
        Sender_CaptionLbl: Label 'Sender:';
        SizeCaptionLbl: Label 'Size';
        SRLbl: Label 'SR';
        Total_CaptionLbl: Label 'Total:';
        WeightCaptionLbl: Label 'Weight';
        DocNoBarcode_G: Text[30];
        CompanyAddr_G: array[8] of Text[50];
        ShipToAddr: array[8] of Text[50];
        DocNoBarcodeBase64: Text;
        EANBarcodeBase64: Text;

    procedure FillTempPackageLines(var PackageLine_PT: Record "BET FN Package Line"; PackageHeaderNo_P: Code[10])
    var
        PackageLine_LT: Record "BET FN Package Line";
    begin
        PackageLine_LT.SetRange(PackageLine_LT."Document No.", PackageHeaderNo_P);
        if PackageLine_LT.FindSet() then
            repeat
                PackageLine_PT.Reset();
                PackageLine_PT.SetRange("Document No.", PackageLine_LT."Document No.");
                PackageLine_PT.SetRange("Item No.", PackageLine_LT."Item No.");
                PackageLine_PT.SetRange(Colour, PackageLine_LT.Colour);
                PackageLine_PT.SetRange("Size Run", PackageLine_LT."Size Run");
                PackageLine_PT.SetRange(Size, PackageLine_LT.Size);
                if PackageLine_PT.FindFirst() then begin
                    PackageLine_PT.Quantity += PackageLine_LT.Quantity;
                    PackageLine_PT.Modify();
                end else begin
                    PackageLine_PT.Init();
                    PackageLine_PT.TransferFields(PackageLine_LT);
                    PackageLine_PT.Insert();
                end;
            until PackageLine_LT.Next() = 0;
    end;
}

