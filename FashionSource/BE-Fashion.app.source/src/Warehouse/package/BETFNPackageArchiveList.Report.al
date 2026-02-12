report 5079207 "BET FN Package Archive List"
{
    ApplicationArea = All;
    UsageCategory = ReportsAndAnalysis;
    DefaultLayout = RDLC;
    RDLCLayout = 'layout/ArchivedPackageContentlist.rdlc';

    Caption = 'Package Archive List';
    PreviewMode = PrintLayout;
    Extensible = true;
    Permissions = tabledata "BET FN Fashion Setup" = r,
                      tabledata "BET FN Package Header Archive" = r,
                      tabledata "BET FN Package Line Archive" = rimd,
                      tabledata "BET FN Print Matrix Cntr Ent" = rd,
                      tabledata "BET FN Print Matrix Container" = rd,
                      tabledata "BET FN Sizes Assigned" = r,
                      tabledata "Company Information" = r,
                      tabledata "Customer" = r,
                      tabledata "Item" = r,
                      tabledata "Posted Whse. Shipment Header" = r,
                      tabledata "Posted Whse. Shipment Line" = r,
                      tabledata "Sales & Receivables Setup" = r,
                      tabledata "Tenant Media" = rd;

    dataset
    {
        dataitem("Package Header Archive"; "BET FN Package Header Archive")
        {
            RequestFilterFields = "No.";
            column(No_PackageHeader; "No.")
            {
            }
            dataitem(SendHeaderFields; "Integer")
            {
                DataItemTableView = sorting(Number) where(Number = const(1));
                column(Package_ContentCaption; Package_ContentCaptionLbl)
                {
                }
                column(PageCaption; PageLbl)
                {
                }
                column(Recipient_Caption; Recipient_CaptionLbl)
                {
                }
                column(DestinationNo_WhsShipHeader; GetDestinationNo(PostedWhseShipmentHeader_GT))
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
                column(Picture_CompanyInf; CompanyInf_GT.Picture)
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
                column(Package_Header_Weight; "Package Header Archive".Weight)
                {
                }
                column(kgCaption; kgCaptionLbl)
                {
                }
                column(DocNoBarcode; DocNoBarcode_G)
                {
                }
                column(DocNoAsBarcodeNew_G; DocNoBarcodeBase64)
                {
                }
                column(ShipNo_PackageLine; TempPackageLineArchive_GTT."Shipment No.")
                {
                }
            }
            dataitem("Package Line"; "Integer")
            {
                DataItemTableView = sorting(Number);
                column(Number_PackageLine; Number)
                {
                }
                column(ItemNo_PackageLine_Caption; article_numberCaptionLbl)
                {
                }
                column(ItemNo_PackageLine; ReportNo_G)
                {
                }
                column(Description_Item_Caption; DescriptionCaptionLbl)
                {
                }
                column(Description_Item; Item_GT.Description)
                {
                }
                column(SizeRun_PackageLine_Caption; SrLbl)
                {
                }
                column(SizeRun_PackageLine; TempPackageLineArchive_GTT."Size Run")
                {
                }
                column(Size_PackageLine_Caption; SizeCaptionLbl)
                {
                }
                column(Size_PackageLine; TempPackageLineArchive_GTT.Size)
                {
                }
                column(Colour_PackageLine_Caption; ColourCaptionLbl)
                {
                }
                column(Colour_PackageLine; TempPackageLineArchive_GTT.Colour)
                {
                }
                column(ColourDescription_PackageLine; TempPackageLineArchive_GTT."Colour Description")
                {
                }
                column(Quantity_PackageLine_Caption; Quant_CaptionLbl)
                {
                }
                column(Quantity_PackageLine; TempPackageLineArchive_GTT.Quantity)
                {
                    DecimalPlaces = 0 : 5;
                }
                column(EANBarcode_Caption; BarcodeCaptionLbl)
                {
                }
                column(EANBarcode; EANBarcode_G)
                {
                }
                column(Total_Caption; Total_CaptionLbl)
                {
                }
                column(TotalQty; TotalQty_G)
                {
                    DecimalPlaces = 0 : 5;
                }
                column(Picture_Item; TempTenantMedia_GTT.Content)
                {
                }
                column(EANAsBarcodeNew_G_PackageLine; EANBarcodeBase64)
                {
                }

                trigger OnAfterGetRecord()
                var
                    BETFNFashionSetup: Record "BET FN Fashion Setup";
                    BETFNSizesAssigned: Record "BET FN Sizes Assigned";
                    BETCODFunctions: Codeunit "BET COD Functions";
                    BETFNBarcodeMgt: Codeunit "BET FN Barcode Mgt";
                    FashionDocumentMgt_LC: Codeunit "BET FN Fashion Document Mgt";
                    RecRef_LTR: RecordRef;
                    InStream_L: InStream;
                    OutStream_L: OutStream;
                begin
                    if Number = 1 then
                        TempPackageLineArchive_GTT.FindSet()
                    else
                        TempPackageLineArchive_GTT.Next();
                    Clear(Item_GT);
                    Clear(TempBlob_GC);
                    TempTenantMedia_GTT.Reset();
                    TempTenantMedia_GTT.DeleteAll();
                    if Item_GT.Get(TempPackageLineArchive_GTT."Item No.") then
                        if PrintItemPicture_G then begin
                            RecRef_LTR.GetTable(Item_GT);
                            if FashionDocumentMgt_LC.GetPictureForRecord(TempBlob_GC, RecRef_LTR) then begin
                                TempBlob_GC.CreateInStream(InStream_L);
                                TempTenantMedia_GTT.Content.CreateOutStream(OutStream_L);
                                CopyStream(OutStream_L, InStream_L);
                            end;
                        end;


                    if TempPackageLineArchive_GTT."GTIN Code" <> '' then begin
                        BETFNFashionSetup.Get();
                        if BETFNFashionSetup."Create Barcodes with BE-Code" then begin
                            BETCODFunctions.SetHeight(5); //adjust inches if size in rdlc changes
                            BETCODFunctions.SetWidth(22); //adjust inches if size in rdlc changes

                            Clear(EANBarcodeBase64);
                            EANBarcodeBase64 := BETFNBarcodeMgt.CreateBase64ForRDLC(BETCODFunctions.CreateEAN13(TempPackageLineArchive_GTT."GTIN Code"));
                        end;
                    end;

                    TotalQty_G += TempPackageLineArchive_GTT.Quantity;

                    if BETFNSizesAssigned.Get(TempPackageLineArchive_GTT."Size Run", TempPackageLineArchive_GTT.Size) then
                        if BETFNSizesAssigned."Print Size" <> '' then
                            TempPackageLineArchive_GTT.Size := BETFNSizesAssigned."Print Size";

                    ReportNo_G := GetReportNo(TempPackageLineArchive_GTT."Item No.");

                end;

                trigger OnPreDataItem()
                begin
                    if PrintMatrix_G then
                        CurrReport.Break();

                    TempPackageLineArchive_GTT.Reset();
                    SetRange(Number, 1, TempPackageLineArchive_GTT.Count());
                end;
            }
            dataitem(PrintMatrixLoop; "Integer")
            {
                DataItemTableView = sorting(Number);
                column(MatrixLine_EntryNo; TempPrintMatrixContainer_GTT."Entry No.")
                {
                }
                column(MatrixLine_No_Caption; article_numberCaptionLbl)
                {
                }
                column(MatrixLine_No; ReportNo_G)
                {
                }
                column(MatrixLine_Colour_Caption; ColourCaptionLbl)
                {
                }
                column(MatrixLine_Colour; TempPrintMatrixContainer_GTT.Colour)
                {
                }
                column(MatrixLine_SizeRun_Caption; SrLbl)
                {
                }
                column(MatrixLine_SizeRun; TempPrintMatrixContainer_GTT."Size Run")
                {
                }
                column(MatrixLine_Description_Caption; DescriptionCaptionLbl)
                {
                }
                column(MatrixLine_Description; TempPrintMatrixContainer_GTT.Description)
                {
                }
                column(MatrixLine_ColourDescription; TempPrintMatrixContainer_GTT."Colour Description")
                {
                }
                column(MatrixLine_Quantity_Caption; Quant_CaptionLbl)
                {
                }
                column(MatrixLine_Size_Caption; SizeCaptionLbl)
                {
                }
                column(MatrixLine_Quantity01; TempPrintMatrixContainer_GTT."Quantity 1")
                {
                }
                column(MatrixLine_Quantity02; TempPrintMatrixContainer_GTT."Quantity 2")
                {
                }
                column(MatrixLine_Quantity03; TempPrintMatrixContainer_GTT."Quantity 3")
                {
                }
                column(MatrixLine_Quantity04; TempPrintMatrixContainer_GTT."Quantity 4")
                {
                }
                column(MatrixLine_Quantity05; TempPrintMatrixContainer_GTT."Quantity 5")
                {
                }
                column(MatrixLine_Quantity06; TempPrintMatrixContainer_GTT."Quantity 6")
                {
                }
                column(MatrixLine_Quantity07; TempPrintMatrixContainer_GTT."Quantity 7")
                {
                }
                column(MatrixLine_Quantity08; TempPrintMatrixContainer_GTT."Quantity 8")
                {
                }
                column(MatrixLine_Quantity09; TempPrintMatrixContainer_GTT."Quantity 9")
                {
                }
                column(MatrixLine_Quantity10; TempPrintMatrixContainer_GTT."Quantity 10")
                {
                }
                column(MatrixLine_Quantity11; TempPrintMatrixContainer_GTT."Quantity 11")
                {
                }
                column(MatrixLine_Quantity12; TempPrintMatrixContainer_GTT."Quantity 12")
                {
                }
                column(MatrixLine_Quantity13; TempPrintMatrixContainer_GTT."Quantity 13")
                {
                }
                column(MatrixLine_Quantity14; TempPrintMatrixContainer_GTT."Quantity 14")
                {
                }
                column(MatrixLine_Quantity15; TempPrintMatrixContainer_GTT."Quantity 15")
                {
                }
                column(MatrixLine_Quantity16; TempPrintMatrixContainer_GTT."Quantity 16")
                {
                }
                column(MatrixLine_Quantity17; TempPrintMatrixContainer_GTT."Quantity 17")
                {
                }
                column(MatrixLine_Quantity18; TempPrintMatrixContainer_GTT."Quantity 18")
                {
                }
                column(MatrixLine_Quantity19; TempPrintMatrixContainer_GTT."Quantity 19")
                {
                }
                column(MatrixLine_Quantity20; TempPrintMatrixContainer_GTT."Quantity 20")
                {
                }
                column(MatrixLine_Quantity21; TempPrintMatrixContainer_GTT."Quantity 21")
                {
                }
                column(MatrixLine_Quantity22; TempPrintMatrixContainer_GTT."Quantity 22")
                {
                }
                column(MatrixLine_Quantity23; TempPrintMatrixContainer_GTT."Quantity 23")
                {
                }
                column(MatrixLine_Quantity24; TempPrintMatrixContainer_GTT."Quantity 24")
                {
                }
                column(MatrixLine_Quantity25; TempPrintMatrixContainer_GTT."Quantity 25")
                {
                }
                column(MatrixLine_Quantity26; TempPrintMatrixContainer_GTT."Quantity 26")
                {
                }
                column(MatrixLine_Quantity27; TempPrintMatrixContainer_GTT."Quantity 27")
                {
                }
                column(MatrixLine_Quantity28; TempPrintMatrixContainer_GTT."Quantity 28")
                {
                }
                column(MatrixLine_Quantity29; TempPrintMatrixContainer_GTT."Quantity 29")
                {
                }
                column(MatrixLine_Quantity30; TempPrintMatrixContainer_GTT."Quantity 30")
                {
                }
                column(MatrixLine_Quantity31; TempPrintMatrixContainer_GTT."Quantity 31")
                {
                }
                column(MatrixLine_Quantity32; TempPrintMatrixContainer_GTT."Quantity 32")
                {
                }
                column(MatrixLine_Quantity33; TempPrintMatrixContainer_GTT."Quantity 33")
                {
                }
                column(MatrixLine_Quantity34; TempPrintMatrixContainer_GTT."Quantity 34")
                {
                }
                column(MatrixLine_Quantity35; TempPrintMatrixContainer_GTT."Quantity 35")
                {
                }
                column(MatrixLine_Quantity36; TempPrintMatrixContainer_GTT."Quantity 36")
                {
                }
                column(MatrixLine_Quantity37; TempPrintMatrixContainer_GTT."Quantity 37")
                {
                }
                column(MatrixLine_Quantity38; TempPrintMatrixContainer_GTT."Quantity 38")
                {
                }
                column(MatrixLine_Quantity39; TempPrintMatrixContainer_GTT."Quantity 39")
                {
                }
                column(MatrixLine_Quantity40; TempPrintMatrixContainer_GTT."Quantity 40")
                {
                }
                column(MatrixLine_Size01; TempPrintMatrixContainer_GTT."Size 1")
                {
                }
                column(MatrixLine_Size02; TempPrintMatrixContainer_GTT."Size 2")
                {
                }
                column(MatrixLine_Size03; TempPrintMatrixContainer_GTT."Size 3")
                {
                }
                column(MatrixLine_Size04; TempPrintMatrixContainer_GTT."Size 4")
                {
                }
                column(MatrixLine_Size05; TempPrintMatrixContainer_GTT."Size 5")
                {
                }
                column(MatrixLine_Size06; TempPrintMatrixContainer_GTT."Size 6")
                {
                }
                column(MatrixLine_Size07; TempPrintMatrixContainer_GTT."Size 7")
                {
                }
                column(MatrixLine_Size08; TempPrintMatrixContainer_GTT."Size 8")
                {
                }
                column(MatrixLine_Size09; TempPrintMatrixContainer_GTT."Size 9")
                {
                }
                column(MatrixLine_Size10; TempPrintMatrixContainer_GTT."Size 10")
                {
                }
                column(MatrixLine_Size11; TempPrintMatrixContainer_GTT."Size 11")
                {
                }
                column(MatrixLine_Size12; TempPrintMatrixContainer_GTT."Size 12")
                {
                }
                column(MatrixLine_Size13; TempPrintMatrixContainer_GTT."Size 13")
                {
                }
                column(MatrixLine_Size14; TempPrintMatrixContainer_GTT."Size 14")
                {
                }
                column(MatrixLine_Size15; TempPrintMatrixContainer_GTT."Size 15")
                {
                }
                column(MatrixLine_Size16; TempPrintMatrixContainer_GTT."Size 16")
                {
                }
                column(MatrixLine_Size17; TempPrintMatrixContainer_GTT."Size 17")
                {
                }
                column(MatrixLine_Size18; TempPrintMatrixContainer_GTT."Size 18")
                {
                }
                column(MatrixLine_Size19; TempPrintMatrixContainer_GTT."Size 19")
                {
                }
                column(MatrixLine_Size20; TempPrintMatrixContainer_GTT."Size 20")
                {
                }
                column(MatrixLine_Size21; TempPrintMatrixContainer_GTT."Size 21")
                {
                }
                column(MatrixLine_Size22; TempPrintMatrixContainer_GTT."Size 22")
                {
                }
                column(MatrixLine_Size23; TempPrintMatrixContainer_GTT."Size 23")
                {
                }
                column(MatrixLine_Size24; TempPrintMatrixContainer_GTT."Size 24")
                {
                }
                column(MatrixLine_Size25; TempPrintMatrixContainer_GTT."Size 25")
                {
                }
                column(MatrixLine_Size26; TempPrintMatrixContainer_GTT."Size 26")
                {
                }
                column(MatrixLine_Size27; TempPrintMatrixContainer_GTT."Size 27")
                {
                }
                column(MatrixLine_Size28; TempPrintMatrixContainer_GTT."Size 28")
                {
                }
                column(MatrixLine_Size29; TempPrintMatrixContainer_GTT."Size 29")
                {
                }
                column(MatrixLine_Size30; TempPrintMatrixContainer_GTT."Size 30")
                {
                }
                column(MatrixLine_Size31; TempPrintMatrixContainer_GTT."Size 31")
                {
                }
                column(MatrixLine_Size32; TempPrintMatrixContainer_GTT."Size 32")
                {
                }
                column(MatrixLine_Size33; TempPrintMatrixContainer_GTT."Size 33")
                {
                }
                column(MatrixLine_Size34; TempPrintMatrixContainer_GTT."Size 34")
                {
                }
                column(MatrixLine_Size35; TempPrintMatrixContainer_GTT."Size 35")
                {
                }
                column(MatrixLine_Size36; TempPrintMatrixContainer_GTT."Size 36")
                {
                }
                column(MatrixLine_Size37; TempPrintMatrixContainer_GTT."Size 37")
                {
                }
                column(MatrixLine_Size38; TempPrintMatrixContainer_GTT."Size 38")
                {
                }
                column(MatrixLine_Size39; TempPrintMatrixContainer_GTT."Size 39")
                {
                }
                column(MatrixLine_Size40; TempPrintMatrixContainer_GTT."Size 40")
                {
                }
                column(MatrixLine_Sum; TempPrintMatrixContainer_GTT.Sum)
                {
                }
                column(MatrixLine_Total_Caption; Total_CaptionLbl)
                {
                }
                column(MatrixLine_TotalQty; TotalQty_G)
                {
                    DecimalPlaces = 0 : 5;
                }
                column(MatrixLine_Picture_Item; TempTenantMedia_GTT.Content)
                {
                }
                column(PrintSecondMatrixLine; PrintSecondMatrixLine_G)
                {
                }
                column(PrintThirdMatrixLine; PrintThirdMatrixLine_G)
                {
                }
                column(PrintFourthMatrixLine; PrintFourthMatrixLine_G)
                {
                }

                trigger OnAfterGetRecord()
                var
                    FashionDocumentMgt_LC: Codeunit "BET FN Fashion Document Mgt";
                    RecRef_LTR: RecordRef;
                    InStream_L: InStream;
                    OutStream_L: OutStream;
                begin
                    if Number = 1 then
                        TempPrintMatrixContainer_GTT.FindSet()
                    else
                        TempPrintMatrixContainer_GTT.Next();
                    Clear(Item_GT);
                    Clear(TempBlob_GC);
                    TempTenantMedia_GTT.Reset();
                    TempTenantMedia_GTT.DeleteAll();
                    if Item_GT.Get(TempPrintMatrixContainer_GTT."No.") then
                        if PrintItemPicture_G then begin
                            RecRef_LTR.GetTable(Item_GT);
                            if FashionDocumentMgt_LC.GetPictureForRecord(TempBlob_GC, RecRef_LTR) then begin
                                TempBlob_GC.CreateInStream(InStream_L);
                                TempTenantMedia_GTT.Content.CreateOutStream(OutStream_L);
                                CopyStream(OutStream_L, InStream_L);
                            end;
                        end;

                    TotalQty_G += TempPrintMatrixContainer_GTT.Sum;

                    TempPrintMatrixContainer_GTT.TranslateSizes(TempPrintMatrixContainer_GTT, Customer_GT."Language Code");

                    PrintSecondMatrixLine_G := (TempPrintMatrixContainer_GTT."Size 13" <> ''); // 12 Größen in einer Zeile
                    PrintThirdMatrixLine_G := (TempPrintMatrixContainer_GTT."Size 25" <> '');
                    PrintFourthMatrixLine_G := (TempPrintMatrixContainer_GTT."Size 37" <> '');

                    ReportNo_G := GetReportNo(TempPrintMatrixContainer_GTT."No.");

                end;

                trigger OnPreDataItem()
                begin
                    if not PrintMatrix_G then
                        CurrReport.Break();

                    TempPrintMatrixContainer_GTT.Reset();
                    SetRange(Number, 1, TempPrintMatrixContainer_GTT.Count());
                end;
            }

            trigger OnAfterGetRecord()
            var
                BETFNFashionSetup: Record "BET FN Fashion Setup";
                BETCODFunctions: Codeunit "BET COD Functions";
                BETFNBarcodeMgt: Codeunit "BET FN Barcode Mgt";
                FormatAddressFunctions_LC: Codeunit "BET FN Format Address Funcs";
                FormatAddr_LC: Codeunit "Format Address";
                Language_LC: Codeunit Language;
                IsHandled: Boolean;
            begin
                PostedWhseShipmentHeader_GT.Reset();
                PostedWhseShipmentHeader_GT.SetFilter("Whse. Shipment No.", "Shipment No.");
                PostedWhseShipmentHeader_GT.FindFirst();

                if Customer_GT.Get(PostedWhseShipmentHeader_GT."BET FN Destination No") then
                    CurrReport.Language := Language_LC.GetLanguageIdOrDefault(Customer_GT."Language Code");

                Clear(ShipToAddr);
                Clear(FormatAddr_LC);
                // statt: FormatAddr_LC.PackageShipToAddr_FN(ShipToAddr,"Package Header");
                Clear(FormatAddressFunctions_LC);
                FormatAddressFunctions_LC.PackageArchiveShipToAddr_FN(ShipToAddr, "Package Header Archive");

                IsHandled := false;
                OnBeforeGetCompanyAddress(PostedWhseShipmentHeader_GT, "Package Header Archive", CompanyAddr_G, CompanyInf_GT, IsHandled);
                if not IsHandled then
                    FormatAddr_LC.Company(CompanyAddr_G, CompanyInf_GT);

                TotalQty_G := 0;

                BETFNFashionSetup.Get();
                if BETFNFashionSetup."Create Barcodes with BE-Code" then begin
                    BETCODFunctions.SetHeight(5); //adjust inches if size in rdlc changes
                    BETCODFunctions.SetWidth(22); //adjust inches if size in rdlc changes

                    Clear(DocNoBarcodeBase64);
                    DocNoBarcodeBase64 := BETFNBarcodeMgt.CreateBase64ForRDLC(BETCODFunctions.CreateCode128("Package Header Archive"."No."));
                end;

                if not PrintMatrix_G then begin
                    TempPackageLineArchive_GTT.Reset();
                    TempPackageLineArchive_GTT.DeleteAll();
                    FillTempPackageLines(TempPackageLineArchive_GTT, "No.");
                end else begin
                    TempPrintMatrixContainer_GTT.Reset();
                    TempPrintMatrixContainer_GTT.DeleteAll();
                    TempPrintMatrixContainerEntry_GTT.Reset();
                    TempPrintMatrixContainerEntry_GTT.DeleteAll();
                    TempPrintMatrixContainer_GTT.FillPrintContainerFromT5079424_FN("Package Header Archive"
                                                                                , TempPrintMatrixContainer_GTT
                                                                                , TempPrintMatrixContainerEntry_GTT
                                                                                , PrintAllSizes_G
                                                                                , CompressSizes_G
                                                                                );
                end;
            end;
        }
    }

    requestpage
    {
        SaveValues = true;

        layout
        {
            area(Content)
            {
                group(Options)
                {
                    Caption = 'Options';
                    field(PrintCompanyLogo; PrintCompanyLogo_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Print Company Logo';
                        ToolTip = 'Print Company Logo';
                    }
                    field(PrintMatrix; PrintMatrix_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Print Matrix';
                        ToolTip = 'Print Matrix';

                        trigger OnValidate()
                        begin
                            if not PrintMatrix_G then begin
                                PrintAllSizes_G := false;
                                CompressSizes_G := false;
                            end;
                        end;
                    }
                    field(PrintItemPicture; PrintItemPicture_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Print Item Picture';
                        ToolTip = 'Print Item Picture';
                    }
                    field(PrintAllSizes; PrintAllSizes_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Print all Sizes';
                        Enabled = PrintMatrix_G;
                        ToolTip = 'Print all Sizes';

                        trigger OnValidate()
                        begin
                            if PrintAllSizes_G then
                                CompressSizes_G := false;
                        end;
                    }
                    field(CompressSizes; CompressSizes_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Compress Sizes';
                        Enabled = PrintMatrix_G;
                        ToolTip = 'Compress Sizes.';

                        trigger OnValidate()
                        begin
                            if CompressSizes_G then
                                PrintAllSizes_G := false;
                        end;
                    }
                }
            }
        }

        actions
        {
        }
    }

    labels
    {
        ShipNo_lbl = 'Shipment No.';
    }

    trigger OnPreReport()
    begin
        SalesSetup_GT.Get();
        CompanyInf_GT.Get();
        if PrintCompanyLogo_G then
            CompanyInf_GT.CalcFields(Picture);
    end;

    var
        TempPackageLineArchive_GTT: Record "BET FN Package Line Archive" temporary;
        TempPrintMatrixContainerEntry_GTT: Record "BET FN Print Matrix Cntr Ent" temporary;
        TempPrintMatrixContainer_GTT: Record "BET FN Print Matrix Container" temporary;
        CompanyInf_GT: Record "Company Information";
        Customer_GT: Record Customer;
        Item_GT: Record Item;
        PostedWhseShipmentHeader_GT: Record "Posted Whse. Shipment Header";
        SalesSetup_GT: Record "Sales & Receivables Setup";
        TempTenantMedia_GTT: Record "Tenant Media" temporary;
        TempBlob_GC: Codeunit "Temp Blob";
        CompressSizes_G: Boolean;
        PrintAllSizes_G: Boolean;
        PrintCompanyLogo_G: Boolean;
        PrintFourthMatrixLine_G: Boolean;
        PrintItemPicture_G: Boolean;
        PrintMatrix_G: Boolean;
        PrintSecondMatrixLine_G: Boolean;
        PrintThirdMatrixLine_G: Boolean;
        ReportNo_G: Code[20];
        TotalQty_G: Decimal;
        article_numberCaptionLbl: Label 'Item No.';
        BarcodeCaptionLbl: Label 'Barcode';
        BoxCaptionLbl: Label 'Box';
        ColourCaptionLbl: Label 'Colour';
        DescriptionCaptionLbl: Label 'Description';
        kgCaptionLbl: Label 'kg';
        Package_ContentCaptionLbl: Label 'Package Content';
        PageLbl: Label 'Page';
        Quant_CaptionLbl: Label 'Quant.';
        Recipient_CaptionLbl: Label 'Recipient:';
        Sender_CaptionLbl: Label 'Sender:';
        SizeCaptionLbl: Label 'Size';
        SrLbl: Label 'SR';
        Total_CaptionLbl: Label 'Total:';
        WeightCaptionLbl: Label 'Weight';
        DocNoBarcodeBase64: Text;
        EANBarcodeBase64: Text;
        DocNoBarcode_G: Text[30];
        EANBarcode_G: Text[30];
        CompanyAddr_G: array[8] of Text[50];
        ShipToAddr: array[8] of Text[50];

    procedure FillTempPackageLines(var PackageLineArchive_PT: Record "BET FN Package Line Archive"; PackageHeaderNo_P: Code[20])
    var
        PackageLineArchive_LT: Record "BET FN Package Line Archive";
    begin
        PackageLineArchive_LT.SetRange(PackageLineArchive_LT."Document No.", PackageHeaderNo_P);

        if PackageLineArchive_LT.FindSet() then
            repeat
                PackageLineArchive_PT.Reset();
                PackageLineArchive_PT.Reset();
                PackageLineArchive_PT.SetRange("Document No.", PackageLineArchive_LT."Document No.");
                PackageLineArchive_PT.SetRange("Item No.", PackageLineArchive_LT."Item No.");

                PackageLineArchive_PT.SetRange(Colour, PackageLineArchive_LT.Colour);
                PackageLineArchive_PT.SetRange("Size Run", PackageLineArchive_LT."Size Run");
                PackageLineArchive_PT.SetRange(Size, PackageLineArchive_LT.Size);

                if PackageLineArchive_PT.FindFirst() then begin
                    PackageLineArchive_PT.Quantity += PackageLineArchive_LT.Quantity;
                    PackageLineArchive_PT.Modify();
                end else begin
                    PackageLineArchive_PT.Init();
                    PackageLineArchive_PT.TransferFields(PackageLineArchive_LT);
                    PackageLineArchive_PT.Insert();
                end;
            until PackageLineArchive_LT.Next() = 0;
    end;

    procedure GetReportNo(ItemNo_P: Code[20]): Code[20]
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
        Item_LT: Record Item;
    begin
        if not FashionSetup_LT.Get() then
            exit(ItemNo_P);

        if not Item_LT.Get(ItemNo_P) then
            exit(ItemNo_P);

        if FashionSetup_LT."Use Item No. 2 in Reports" then
            exit(Item_LT."No. 2");

        exit(ItemNo_P);
    end;

    local procedure GetDestinationNo(PostedWhseShipmentHeader: Record "Posted Whse. Shipment Header") DestNo: Code[20]
    var
        PostedWhseShipmentLine: Record "Posted Whse. Shipment Line";
        IsHandled: Boolean;
    begin
        IsHandled := false;
        OnBeforeGetDestinationNo(PostedWhseShipmentHeader, DestNo, IsHandled);
        if IsHandled then
            exit(DestNo);

        PostedWhseShipmentLine.Reset();
        PostedWhseShipmentLine.SetRange("No.", PostedWhseShipmentHeader."No.");
        if PostedWhseShipmentLine.FindFirst() then
            exit(PostedWhseShipmentLine."Destination No.");

        exit(PostedWhseShipmentHeader_GT."BET FN Destination No");
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeGetDestinationNo(PostedWhseShipmentHeader: Record "Posted Whse. Shipment Header"; var DestNo: Code[20]; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeGetCompanyAddress(PostedWhseShipmentHeader: Record "Posted Whse. Shipment Header"; BETFNPackageHeaderArchive: Record "BET FN Package Header Archive"; var CompanyAddr: array[8] of Text[50]; CompanyInformation: Record "Company Information"; var IsHandled: Boolean)
    begin
    end;

}

