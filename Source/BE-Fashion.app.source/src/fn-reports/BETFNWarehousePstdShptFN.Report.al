/// <summary>
/// [fn-reports]
/// Modules: 
/// </summary>
report 5079413 "BET FN Warehouse Pstd Shpt FN"
{
    // FN TB 09.07.14 Bericht 7309 kopiert und komplett umgebaut
    // FN TB 12.08.14 Artikelbild wird jetzt aus Fashion-Dokumenten geholt
    // FN SF 28.03.15 Artikelnr. 2 anhand von Einrichtung
    // BEDAV SF 18.02.16 Adressfelder (Geeignete Größe-->Abschneiten von Buchstaben wie g etc. vermeiden)
    // BEDAV HW 12.09.16 Picture umgestellt
    // FN CLI 27.06.17 Ticket #923: Fehlende Gesamtmenge Matrix ergänzt
    // FN CLI 15.03.18 Ticket #1066: Fieldcaptions durch Textkonstanten ersetzt
    // beterna ROP 14.06.2018 Ticket #1141: Anp. Posted Whse. Shipment Header - OnAfterGetRecord()
    // beterna LS  21.06.2018 : Footer, Code-Kapselung, Layout Anpassungen
    // beterna ROP 29.06.2018 #1139
    // beterna CLI 05.11.2018 #1087 PrintSize
    // beterna CLI 05.03.19 Code-Isolierung: Anpassung globale Variable in Fkt. "FormatAddressFields" (COD365 -> COD5079419)

    ApplicationArea = Warehouse;
    UsageCategory = ReportsAndAnalysis;
    DefaultLayout = RDLC;
    RDLCLayout = 'layout/WhsePostedShipmentFN.rdlc';

    Caption = 'Warehouse Posted Shipment';

    dataset
    {
        dataitem("Posted Whse. Shipment Header"; "Posted Whse. Shipment Header")
        {
            DataItemTableView = sorting("No.");
            RequestFilterFields = "No.";
            column(No_PostedWhseShptHeader; "No.")
            {
            }
            dataitem(SendHeaderFields; "Integer")
            {
                DataItemTableView = sorting(Number) where(Number = const(1));
                column(ShipToAddr1; ShipToAddr_G[1])
                {
                }
                column(ShipToAddr2; ShipToAddr_G[2])
                {
                }
                column(ShipToAddr3; ShipToAddr_G[3])
                {
                }
                column(ShipToAddr4; ShipToAddr_G[4])
                {
                }
                column(ShipToAddr5; ShipToAddr_G[5])
                {
                }
                column(ShipToAddr6; ShipToAddr_G[6])
                {
                }
                column(ShipToAddr7; ShipToAddr_G[7])
                {
                }
                column(ShipToAddr8; ShipToAddr_G[8])
                {
                }
                column(CompAddr1; CompAddr_G[1])
                {
                }
                column(CompAddr2; CompAddr_G[2])
                {
                }
                column(CompAddr3; CompAddr_G[3])
                {
                }
                column(CompAddr4; CompAddr_G[4])
                {
                }
                column(CompAddr5; CompAddr_G[5])
                {
                }
                column(CompAddr6; CompAddr_G[6])
                {
                }
                column(CompAddr7; CompAddr_G[7])
                {
                }
                column(CompAddr8; CompAddr_G[8])
                {
                }
                column(WarehousePostedShipmentCaption; WarehousePostedShipmentCaptionLbl)
                {
                }
                column(CurrReportPAGENOCaption; CurrReportPAGENOCaptionLbl)
                {
                }
                column(No_PostedWhseShptHeaderCaption; WarehouseShipmentNoLbl)
                {
                }
                column(PostingDate_PostedWhseShipmentHeaderCaption; PostingDateLbl)
                {
                }
                column(PostingDate_PostedWhseShipmentHeader; Format("Posted Whse. Shipment Header"."Posting Date", 0, 4))
                {
                }
                column(ShipmentDate_PostedWhseShipmentHeaderCaption; ShipmentDateLbl)
                {
                }
                column(ShipmentDate_PostedWhseShipmentHeader; Format("Posted Whse. Shipment Header"."Shipment Date", 0, 4))
                {
                }
                column(ExternalDocumentNo_PostedWhseShipmentHeaderCaption; ExternalDocumentNoLbl)
                {
                }
                column(ExternalDocumentNo_PostedWhseShipmentHeader; "Posted Whse. Shipment Header"."External Document No.")
                {
                }
                column(DestinationNo_PostedWhseShipmentHeaderCaption; DestinationNoCaption_G)
                {
                }
                column(DestinationNo_PostedWhseShipmentHeader; DestinationNo)
                {
                }
                column(Description_ShipmentMethodCaption; ShipmentMethodCaption_G)
                {
                }
                column(Description_ShipmentMethod; ShipmentMethod_GT.Description)
                {
                }
                column(PhoneNo_CompanyInformationCaption; PhoneNoLbl)
                {
                }
                column(PhoneNo_CompanyInformation; CompanyInformation_GT."Phone No.")
                {
                }
                column(FaxNo_CompanyInformationCaption; FaxNoLbl)
                {
                }
                column(FaxNo_CompanyInformation; CompanyInformation_GT."Fax No.")
                {
                }
                column(HomePage_CompanyInformationCaption; HomepageLbl)
                {
                }
                column(HomePage_CompanyInformation; CompanyInformation_GT."Home Page")
                {
                }
                column(EMail_CompanyInformationCaption; EmailLbl)
                {
                }
                column(EMail_CompanyInformation; CompanyInformation_GT."E-Mail")
                {
                }
                column(Picture_CompanyInformation; CompanyInformation_GT.Picture)
                {
                }
                column(LogoPositiononDocuments_SalesSetup; Format(SalesSetup_GT."Logo Position on Documents", 0, 2))
                {
                }
                column(Footer_1_1; FooterArray_G[1] [1])
                {
                }
                column(Footer_1_2; FooterArray_G[1] [2])
                {
                }
                column(Footer_1_3; FooterArray_G[1] [3])
                {
                }
                column(Footer_1_4; FooterArray_G[1] [4])
                {
                }
                column(Footer_2_1; FooterArray_G[2] [1])
                {
                }
                column(Footer_2_2; FooterArray_G[2] [2])
                {
                }
                column(Footer_2_3; FooterArray_G[2] [3])
                {
                }
                column(Footer_2_4; FooterArray_G[2] [4])
                {
                }
                column(Footer_3_1; FooterArray_G[3] [1])
                {
                }
                column(Footer_3_2; FooterArray_G[3] [2])
                {
                }
                column(Footer_3_3; FooterArray_G[3] [3])
                {
                }
                column(Footer_3_4; FooterArray_G[3] [4])
                {
                }
                column(Footer_4_1; FooterArray_G[4] [1])
                {
                }
                column(Footer_4_2; FooterArray_G[4] [2])
                {
                }
                column(Footer_4_3; FooterArray_G[4] [3])
                {
                }
                column(Footer_4_4; FooterArray_G[4] [4])
                {
                }
                column(UseEpostLayout; UseEpostLayout_G)
                {
                }
                column(FooterPicture; TempTenantMediaFooter_GTT.Content)
                {
                }
                column(UseFooterPicture; UseFooterPicture)
                {
                }
            }
            dataitem("Posted Whse. Shipment Line"; "Posted Whse. Shipment Line")
            {
                DataItemLink = "No." = field("No.");
                DataItemLinkReference = "Posted Whse. Shipment Header";
                DataItemTableView = sorting("No.", "Line No.");
                column(LineNo_PostedWhseShipmentLine; "Line No.")
                {
                }
                column(SourceDocumentCaption; SourceDocumentLbl)
                {
                }
                column(SourceDoc_PostedWhseShptLine; Format("Source Document", 0, 1))
                {
                }
                column(SourceNo_PostedWhseShptLine; "Source No.")
                {
                }
                column(ItemNo_PostedWhseShptLineCaption; ItemNoLbl)
                {
                }
                column(ItemNo_PostedWhseShptLine; ReportNo_G)
                {
                }
                column(Desc_PostedWhseShptLineCaption; DescriptionLbl)
                {
                }
                column(Desc_PostedWhseShptLine; Description)
                {
                }
                column(UOM_PostedWhseShptLineCaption; UomLbl)
                {
                }
                column(UOM_PostedWhseShptLine; "Unit of Measure Code")
                {
                }
                column(Qty_PostedWhseShptLineCaption; QuantityLbl)
                {
                }
                column(Qty_PostedWhseShptLine; Quantity)
                {
                }
                column(SizeRun_PostedWhseShipmentLineCaption; SrLbl)
                {
                }
                column(SizeRun_PostedWhseShipmentLine; "BET FN Size Run" + MatrixMgt_GC.GetSizeRunExtensionTranslationByCountry("BET FN Size Run", CountryCode_G, PrintReferenceSize_G))
                {
                }
                column(Size_PostedWhseShipmentLineCaption; SizeLbl)
                {
                }
                column(Size_PostedWhseShipmentLine; MatrixMgt_GC.GetSizeTranslationByCountry("BET FN Size Run", "BET FN Size", CountryCode_G, PrintReferenceSize_G))
                {
                }
                column(Colour_PostedWhseShipmentLineCaption; ColourLbl)
                {
                }
                column(Colour_PostedWhseShipmentLine; "BET FN Colour")
                {
                }
                column(ColourDescription_PostedWhseShipmentLine; "BET FN Colour Description")
                {
                }
                column(UnitPrice_PostedWhseShipmentLineCaption; UnitPriceCaption_G)
                {
                }
                column(UnitPrice_PostedWhseShipmentLine; "BET FN Unit Price")
                {
                }
                column(SuggestedUnitPriceCaption; SuggestedUnitPriceCaption_G)
                {
                }
                column(TotalAmountCaption; TotalAmountCaption_G)
                {
                }
                column(TotalAmount; TotalAmount_G)
                {
                }
                column(Picture_Item; TempTenantMedia_GTT.Content)
                {
                }
                column(PrintPrices; PrintPrices_G)
                {
                }

                trigger OnAfterGetRecord()
                var
                    SizesAssigned_LT: Record "BET FN Sizes Assigned";
                    FashionDocumentMgt_LC: Codeunit "BET FN Fashion Document Mgt";
                    RecRef_LTR: RecordRef;
                    InStream_L: InStream;
                    OutStream_L: OutStream;
                begin
                    // FN TB 12.08.14 ...
                    Clear(Item_GT);
                    Clear(TempBlob_GC);
                    TempTenantMedia_GTT.Reset();
                    TempTenantMedia_GTT.DeleteAll();
                    if Item_GT.Get("Item No.") then
                        if PrintItemPicture_G then begin
                            RecRef_LTR.GetTable(Item_GT);
                            if FashionDocumentMgt_LC.GetPictureForRecord(TempBlob_GC, RecRef_LTR) then begin
                                TempBlob_GC.CreateInStream(InStream_L);
                                TempTenantMedia_GTT.Content.CreateOutStream(OutStream_L);
                                CopyStream(OutStream_L, InStream_L);
                            end;
                        end;
                    // ... FN TB 12.08.14

                    if SizesAssigned_LT.Get("BET FN Size Run", "BET FN Size") then
                        if SizesAssigned_LT."Print Size" <> '' then
                            "BET FN Size" := SizesAssigned_LT."Print Size";

                    TotalAmount_G += Round(Quantity * "BET FN Unit Price");

                    ReportNo_G := FashionLayoutMgt_GC.GetItemNo("Posted Whse. Shipment Line"."Item No."); //BEDAV SF 28.03.15
                end;

                trigger OnPreDataItem()
                begin
                    if PrintMatrix_G then
                        CurrReport.Break();

                    TotalAmount_G := 0;
                end;
            }
            dataitem(PrintMatrixContainerLines; "Integer")
            {
                DataItemTableView = sorting(Number);
                column(MatrixLine_EntryNo; TempPrintMatrixContainer_GTT."Entry No.")
                {
                }
                column(MatrixLine_No; ReportNo_G)
                {
                }
                column(MatrixLine_Colour; TempPrintMatrixContainer_GTT.Colour)
                {
                }
                column(MatrixLine_SizeRun; TempPrintMatrixContainer_GTT."Size Run" + MatrixMgt_GC.GetSizeRunExtensionTranslationByCountry(TempPrintMatrixContainer_GTT."Size Run", CountryCode_G, PrintReferenceSize_G))
                {
                }
                column(MatrixLine_PriceCaption; UnitPriceCaption_G)
                {
                }
                column(MatrixLine_Price; TempPrintMatrixContainer_GTT.Price)
                {
                }
                column(MatrixLine_Description; TempPrintMatrixContainer_GTT.Description)
                {
                }
                column(MatrixLine_SourceDocumentCaption; SourceDocumentLbl)
                {
                }
                column(MatrixLine_Description2; TempPrintMatrixContainer_GTT."Description 2")
                {
                }
                column(MatrixLine_OrderNo; TempPrintMatrixContainer_GTT."Order No.")
                {
                }
                column(MatrixLine_UnitOfMeasure; TempPrintMatrixContainer_GTT."Unit of Measure")
                {
                }
                column(MatrixLine_SuggestedRetailPriceCaption; SuggestedUnitPriceCaption_G)
                {
                }
                column(MatrixLine_SuggestedRetailPrice; TempPrintMatrixContainer_GTT."Suggested Retail Price")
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
                column(MatrixLine_Size01; TempPrintMatrixContainer_GTT."Reference Size 1")
                {
                }
                column(MatrixLine_Size02; TempPrintMatrixContainer_GTT."Reference Size 2")
                {
                }
                column(MatrixLine_Size03; TempPrintMatrixContainer_GTT."Reference Size 3")
                {
                }
                column(MatrixLine_Size04; TempPrintMatrixContainer_GTT."Reference Size 4")
                {
                }
                column(MatrixLine_Size05; TempPrintMatrixContainer_GTT."Reference Size 5")
                {
                }
                column(MatrixLine_Size06; TempPrintMatrixContainer_GTT."Reference Size 6")
                {
                }
                column(MatrixLine_Size07; TempPrintMatrixContainer_GTT."Reference Size 7")
                {
                }
                column(MatrixLine_Size08; TempPrintMatrixContainer_GTT."Reference Size 8")
                {
                }
                column(MatrixLine_Size09; TempPrintMatrixContainer_GTT."Reference Size 9")
                {
                }
                column(MatrixLine_Size10; TempPrintMatrixContainer_GTT."Reference Size 10")
                {
                }
                column(MatrixLine_Size11; TempPrintMatrixContainer_GTT."Reference Size 11")
                {
                }
                column(MatrixLine_Size12; TempPrintMatrixContainer_GTT."Reference Size 12")
                {
                }
                column(MatrixLine_Size13; TempPrintMatrixContainer_GTT."Reference Size 13")
                {
                }
                column(MatrixLine_Size14; TempPrintMatrixContainer_GTT."Reference Size 14")
                {
                }
                column(MatrixLine_Size15; TempPrintMatrixContainer_GTT."Reference Size 15")
                {
                }
                column(MatrixLine_Size16; TempPrintMatrixContainer_GTT."Reference Size 16")
                {
                }
                column(MatrixLine_Size17; TempPrintMatrixContainer_GTT."Reference Size 17")
                {
                }
                column(MatrixLine_Size18; TempPrintMatrixContainer_GTT."Reference Size 18")
                {
                }
                column(MatrixLine_Size19; TempPrintMatrixContainer_GTT."Reference Size 19")
                {
                }
                column(MatrixLine_Size20; TempPrintMatrixContainer_GTT."Reference Size 20")
                {
                }
                column(MatrixLine_Size21; TempPrintMatrixContainer_GTT."Reference Size 21")
                {
                }
                column(MatrixLine_Size22; TempPrintMatrixContainer_GTT."Reference Size 22")
                {
                }
                column(MatrixLine_Size23; TempPrintMatrixContainer_GTT."Reference Size 23")
                {
                }
                column(MatrixLine_Size24; TempPrintMatrixContainer_GTT."Reference Size 24")
                {
                }
                column(MatrixLine_Size25; TempPrintMatrixContainer_GTT."Reference Size 25")
                {
                }
                column(MatrixLine_Size26; TempPrintMatrixContainer_GTT."Reference Size 26")
                {
                }
                column(MatrixLine_Size27; TempPrintMatrixContainer_GTT."Reference Size 27")
                {
                }
                column(MatrixLine_Size28; TempPrintMatrixContainer_GTT."Reference Size 28")
                {
                }
                column(MatrixLine_Size29; TempPrintMatrixContainer_GTT."Reference Size 29")
                {
                }
                column(MatrixLine_Size30; TempPrintMatrixContainer_GTT."Reference Size 30")
                {
                }
                column(MatrixLine_Size31; TempPrintMatrixContainer_GTT."Reference Size 31")
                {
                }
                column(MatrixLine_Size32; TempPrintMatrixContainer_GTT."Reference Size 32")
                {
                }
                column(MatrixLine_Size33; TempPrintMatrixContainer_GTT."Reference Size 33")
                {
                }
                column(MatrixLine_Size34; TempPrintMatrixContainer_GTT."Reference Size 34")
                {
                }
                column(MatrixLine_Size35; TempPrintMatrixContainer_GTT."Reference Size 35")
                {
                }
                column(MatrixLine_Size36; TempPrintMatrixContainer_GTT."Reference Size 36")
                {
                }
                column(MatrixLine_Size37; TempPrintMatrixContainer_GTT."Reference Size 37")
                {
                }
                column(MatrixLine_Size38; TempPrintMatrixContainer_GTT."Reference Size 38")
                {
                }
                column(MatrixLine_Size39; TempPrintMatrixContainer_GTT."Reference Size 39")
                {
                }
                column(MatrixLine_Size40; TempPrintMatrixContainer_GTT."Reference Size 40")
                {
                }
                column(MatrixLine_PrintSize1; TempPrintMatrixContainer_GTT."Print Size 1")
                {
                }
                column(MatrixLine_PrintSize2; TempPrintMatrixContainer_GTT."Print Size 2")
                {
                }
                column(MatrixLine_PrintSize3; TempPrintMatrixContainer_GTT."Print Size 3")
                {
                }
                column(MatrixLine_PrintSize4; TempPrintMatrixContainer_GTT."Print Size 4")
                {
                }
                column(MatrixLine_PrintSize5; TempPrintMatrixContainer_GTT."Print Size 5")
                {
                }
                column(MatrixLine_PrintSize6; TempPrintMatrixContainer_GTT."Print Size 6")
                {
                }
                column(MatrixLine_PrintSize7; TempPrintMatrixContainer_GTT."Print Size 7")
                {
                }
                column(MatrixLine_PrintSize8; TempPrintMatrixContainer_GTT."Print Size 8")
                {
                }
                column(MatrixLine_PrintSize9; TempPrintMatrixContainer_GTT."Print Size 9")
                {
                }
                column(MatrixLine_PrintSize10; TempPrintMatrixContainer_GTT."Print Size 10")
                {
                }
                column(MatrixLine_PrintSize11; TempPrintMatrixContainer_GTT."Print Size 11")
                {
                }
                column(MatrixLine_PrintSize12; TempPrintMatrixContainer_GTT."Print Size 12")
                {
                }
                column(MatrixLine_PrintSize13; TempPrintMatrixContainer_GTT."Print Size 13")
                {
                }
                column(MatrixLine_PrintSize14; TempPrintMatrixContainer_GTT."Print Size 14")
                {
                }
                column(MatrixLine_PrintSize15; TempPrintMatrixContainer_GTT."Print Size 15")
                {
                }
                column(MatrixLine_PrintSize16; TempPrintMatrixContainer_GTT."Print Size 16")
                {
                }
                column(MatrixLine_PrintSize17; TempPrintMatrixContainer_GTT."Print Size 17")
                {
                }
                column(MatrixLine_PrintSize18; TempPrintMatrixContainer_GTT."Print Size 18")
                {
                }
                column(MatrixLine_PrintSize19; TempPrintMatrixContainer_GTT."Print Size 19")
                {
                }
                column(MatrixLine_PrintSize20; TempPrintMatrixContainer_GTT."Print Size 20")
                {
                }
                column(MatrixLine_PrintSize21; TempPrintMatrixContainer_GTT."Print Size 21")
                {
                }
                column(MatrixLine_PrintSize22; TempPrintMatrixContainer_GTT."Print Size 22")
                {
                }
                column(MatrixLine_PrintSize23; TempPrintMatrixContainer_GTT."Print Size 23")
                {
                }
                column(MatrixLine_PrintSize24; TempPrintMatrixContainer_GTT."Print Size 24")
                {
                }
                column(MatrixLine_PrintSize25; TempPrintMatrixContainer_GTT."Print Size 25")
                {
                }
                column(MatrixLine_PrintSize26; TempPrintMatrixContainer_GTT."Print Size 26")
                {
                }
                column(MatrixLine_PrintSize27; TempPrintMatrixContainer_GTT."Print Size 27")
                {
                }
                column(MatrixLine_PrintSize28; TempPrintMatrixContainer_GTT."Print Size 28")
                {
                }
                column(MatrixLine_PrintSize29; TempPrintMatrixContainer_GTT."Print Size 29")
                {
                }
                column(MatrixLine_PrintSize30; TempPrintMatrixContainer_GTT."Print Size 30")
                {
                }
                column(MatrixLine_PrintSize31; TempPrintMatrixContainer_GTT."Print Size 31")
                {
                }
                column(MatrixLine_PrintSize32; TempPrintMatrixContainer_GTT."Print Size 32")
                {
                }
                column(MatrixLine_PrintSize33; TempPrintMatrixContainer_GTT."Print Size 33")
                {
                }
                column(MatrixLine_PrintSize34; TempPrintMatrixContainer_GTT."Print Size 34")
                {
                }
                column(MatrixLine_PrintSize35; TempPrintMatrixContainer_GTT."Print Size 35")
                {
                }
                column(MatrixLine_PrintSize36; TempPrintMatrixContainer_GTT."Print Size 36")
                {
                }
                column(MatrixLine_PrintSize37; TempPrintMatrixContainer_GTT."Print Size 37")
                {
                }
                column(MatrixLine_PrintSize38; TempPrintMatrixContainer_GTT."Print Size 38")
                {
                }
                column(MatrixLine_PrintSize39; TempPrintMatrixContainer_GTT."Print Size 39")
                {
                }
                column(MatrixLine_PrintSize40; TempPrintMatrixContainer_GTT."Print Size 40")
                {
                }
                column(MatrixLine_SumCaption; TotalLbl)
                {
                }
                column(MatrixLine_Sum; TempPrintMatrixContainer_GTT.Sum)
                {
                }
                column(MatrixLine_ColourDescription; TempPrintMatrixContainer_GTT."Colour Description")
                {
                }
                column(MatrixLine_TotalAmountCaption; TotalAmountCaption_G)
                {
                }
                column(MatrixLine_TotalAmount; TotalAmount_G)
                {
                }
                column(MatrixLine_Picture_Item; TempTenantMedia_GTT.Content)
                {
                }
                column(MatrixLine_QuantityCaption; QuantityLbl)
                {
                }
                column(MatrixLine_SizeCaption; SizeLbl)
                {
                }
                column(MatrixLine_PrintPrices; PrintPrices_G)
                {
                }
                column(MatrixLine_PrintSecondMatrixLine; PrintSecondMatrixLine_G)
                {
                }
                column(PrintThirdMatrixLine; PrintThirdMatrixLine_G)
                {
                }
                column(PrintFourthMatrixLine; PrintFourthMatrixLine_G)
                {
                }
                column(MatrixLine_TotalQty_Caption; TotalQuantityLbl)
                {
                }
                column(MatrixLine_TotalQty; TotalQty_G)
                {
                    DecimalPlaces = 0 : 2;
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

                    TempPrintMatrixContainer_GTT.TranslateSizes(TempPrintMatrixContainer_GTT, LanguageCode_G);

                    // FN TB 12.08.14 ...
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
                    // ... FN TB 12.08.14

                    TotalAmount_G += Round(TempPrintMatrixContainer_GTT.Sum * TempPrintMatrixContainer_GTT.Price);

                    PrintSecondMatrixLine_G := TempPrintMatrixContainer_GTT."Size 13" <> '';// 12 Größen pro Zeile
                    PrintThirdMatrixLine_G := (TempPrintMatrixContainer_GTT."Size 25" <> '');   // FN ROP 20.06.18
                    PrintFourthMatrixLine_G := (TempPrintMatrixContainer_GTT."Size 37" <> '');  // FN ROP 20.06.18

                    ReportNo_G := FashionLayoutMgt_GC.GetItemNo(TempPrintMatrixContainer_GTT."No."); //BEDAV SF 28.03.15

                    TotalQty_G := TotalQty_G + TempPrintMatrixContainer_GTT.Sum; //FN CLI 27.06.17
                end;

                trigger OnPreDataItem()
                begin
                    if not PrintMatrix_G then
                        CurrReport.Break();

                    TempPrintMatrixContainer_GTT.Reset();

                    SetRange(Number, 1, TempPrintMatrixContainer_GTT.Count());

                    TotalAmount_G := 0;

                    TotalQty_G := 0;  //FN CLI 27.06.17
                end;
            }

            trigger OnAfterGetRecord()
            var
                BETFNICDSShipmentMgt: Codeunit "BET FN ICDS Shipment Mgt.";
                Language_LC: Codeunit Language;
            begin
                case "BET FN Destination Type" of
                    "BET FN Destination Type"::" ":
                        begin
                            Clear(DestinationNoCaption_G);
                            Clear(LanguageCode_G);
                        end;
                    "BET FN Destination Type"::Customer:
                        begin
                            if not BETFNICDSShipmentMgt.SetFinalCustomerInPstdWhseShptPrint("Posted Whse. Shipment Header", DestinationNo) then
                                DestinationNo := "Posted Whse. Shipment Header"."BET FN Destination No";

                            if not Customer_GT.Get(DestinationNo) then
                                Clear(Customer_GT);
                            LanguageCode_G := Customer_GT."Language Code";
                            DestinationNoCaption_G := CustomerNoLbl;
                            CountryCode_G := Customer_GT."Country/Region Code";//FN ROP 29.06.18
                        end;
                    "BET FN Destination Type"::Vendor:
                        begin
                            if not Vendor_GT.Get("BET FN Destination No") then
                                Clear(Vendor_GT);
                            LanguageCode_G := Vendor_GT."Language Code";
                            DestinationNoCaption_G := VendorNoLbl;
                            CountryCode_G := Vendor_GT."Country/Region Code";//FN ROP 29.06.18
                        end;
                    "BET FN Destination Type"::Location:
                        begin
                            DestinationNoCaption_G := DestLocationLbl;
                            Clear(LanguageCode_G);
                            Clear(CountryCode_G);//FN ROP 29.06.18
                        end;
                end;

                CurrReport.Language := Language_LC.GetLanguageIdOrDefault(LanguageCode_G);

                //beterna LS 21.06.2018...
                FormatAddressFields("Posted Whse. Shipment Header");
                FormatDocumentFields("Posted Whse. Shipment Header");
                //...beterna LS 21.06.2018 statt:
                // FormatAddress_GC.PostedWhseShipmentAddr_FN(ShipToAddr_G,"Posted Whse. Shipment Header");
                //
                // if ShipmentMethod_GT.Get("Shipment Method Code") then
                //  ShipmentMethodCaption_G := ShipmentMethodLbl
                // else begin
                //  Clear(ShipmentMethod_GT);
                //  Clear(ShipmentMethodCaption_G);
                // end;
                //
                // if PrintPrices_G then begin
                //  UnitPriceCaption_G := PriceLbl;
                //  SuggestedUnitPriceCaption_G := SuggRetPriceLbl;
                //  TotalAmountCaption_G := TotalValueLbl;
                // end else begin
                //  Clear(UnitPriceCaption_G);
                //  Clear(SuggestedUnitPriceCaption_G);
                //  Clear(TotalAmountCaption_G);
                // end;

                if PrintMatrix_G then begin
                    TempPrintMatrixContainer_GTT.Reset();
                    TempPrintMatrixContainer_GTT.DeleteAll();
                    TempPrintMatrixContainerEntry_GTT.Reset();
                    TempPrintMatrixContainerEntry_GTT.DeleteAll();
                    TempPrintMatrixContainer_GTT.FillPrintContainerFromT7322("Posted Whse. Shipment Header"
                                                                            , TempPrintMatrixContainer_GTT
                                                                            , TempPrintMatrixContainerEntry_GTT
                                                                            , PrintAllSizes_G
                                                                            , CompressSizes_G //FN ROP 14.06.18...
                                                                            , PrintReferenceSize_G //FN ROP 29.06.18
                                                                            );
                end;
            end;
        }
    }

    requestpage
    {
        Caption = 'Whse. - Posted Shipment';
        SaveValues = true;

        layout
        {
            area(Content)
            {
                group(Options)
                {
                    Caption = 'Options';
                    field(PrintMatrix; PrintMatrix_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Print Matrix';
                        ToolTip = 'Specifies whether to print the matrix.';

                        trigger OnValidate()
                        begin
                            if not PrintMatrix_G then begin
                                PrintAllSizes_G := false;
                                CompressSizes_G := false;
                            end;
                        end;
                    }
                    field(PrintAllSizes; PrintAllSizes_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Print All Sizes';
                        Enabled = PrintMatrix_G;
                        ToolTip = 'Specifies whether to print all sizes.';

                        trigger OnValidate()
                        begin
                            //FN ROP 22.06.18...
                            if PrintAllSizes_G then
                                CompressSizes_G := false;
                            // ...FN ROP 22.06.18
                        end;
                    }
                    field(CompressSizes; CompressSizes_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Compress Sizes';
                        Enabled = PrintMatrix_G;
                        ToolTip = 'Specifies whether to compress sizes.';

                        trigger OnValidate()
                        begin
                            //FN ROP 14.06.18...
                            if CompressSizes_G then
                                PrintAllSizes_G := false;
                            // ...FN ROP 14.06.18
                        end;
                    }
                    field(PrintReferenceSize; PrintReferenceSize_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Print Reference Size';
                        ToolTip = 'Specifies whether to print the reference size.';
                    }
                    field(PrintLogo; PrintLogo_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Print Logo';
                        Enabled = ShowPrintLogo_G;
                        Visible = ShowPrintLogo_G;
                        ToolTip = 'Specifies whether to print the logo.';
                    }
                    field(PrintItemPicture; PrintItemPicture_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Print Item Picture';
                        ToolTip = 'Specifies whether to print the item picture.';
                    }
                    field(PrintPrices; PrintPrices_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Print Prices';
                        ToolTip = 'Specifies whether to print prices.';
                    }
                    field(PrintEpostLayout; UseEpostLayout_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Use E-Post Layout';
                        ToolTip = 'Specifies whether to use epost layout.';
                    }
                }
            }
        }

        actions
        {
        }

        trigger OnOpenPage()
        begin
            PrintReferenceSize_G := true;//FN ROP 29.06.18
        end;
    }

    labels
    {
    }

    trigger OnInitReport()
    begin
        SalesSetup_GT.Get();
        CompanyInformation_GT.Get();

        ShowPrintLogo_G := SalesSetup_GT."Logo Position on Documents" <> SalesSetup_GT."Logo Position on Documents"::"No Logo";
        if not ShowPrintLogo_G then
            PrintLogo_G := false;
    end;

    trigger OnPreReport()
    begin
        if PrintLogo_G then
            CompanyInformation_GT.CalcFields(Picture);

        //beterna LS 21.06.2018 verschoben nach FormatAddressFields
        //FormatAddress_GC.Company(CompAddr_G,CompanyInformation_GT);
        
        CurrReportNo := Report::"BET FN Warehouse Pstd Shpt FN";
    end;

    var
        TempPrintMatrixContainerEntry_GTT: Record "BET FN Print Matrix Cntr Ent" temporary;
        TempPrintMatrixContainer_GTT: Record "BET FN Print Matrix Container" temporary;
        TempTenantMediaFooter_GTT: Record "Tenant Media" temporary;
        CompanyInformation_GT: Record "Company Information";
        Customer_GT: Record Customer;
        Item_GT: Record Item;
        Location: Record Location;
        SalesSetup_GT: Record "Sales & Receivables Setup";
        ShipmentMethod_GT: Record "Shipment Method";
        TempTenantMedia_GTT: Record "Tenant Media" temporary;
        Vendor_GT: Record Vendor;
        FashionLayoutMgt_GC: Codeunit "BET FN Fashion Layout Mgt";
        FormatAddressFunctions_GC: Codeunit "BET FN Format Address Funcs";
        MatrixMgt_GC: Codeunit "BET FN Matrix Mgt";
        FormatAddress_GC: Codeunit "Format Address";
        FormatDocument_GC: Codeunit "Format Document";
        TempBlob_GC: Codeunit "Temp Blob";
        CompressSizes_G: Boolean;
        PrintAllSizes_G: Boolean;
        PrintFourthMatrixLine_G: Boolean;
        PrintItemPicture_G: Boolean;
        PrintLogo_G: Boolean;
        PrintMatrix_G: Boolean;
        PrintPrices_G: Boolean;
        PrintReferenceSize_G: Boolean;
        PrintSecondMatrixLine_G: Boolean;
        PrintThirdMatrixLine_G: Boolean;
        ShowPrintLogo_G: Boolean;
        UseEpostLayout_G: Boolean;
        UseFooterPicture: Boolean;
        CountryCode_G: Code[10];
        LanguageCode_G: Code[10];
        DestinationNo: Code[20];
        ReportNo_G: Code[20];
        TotalAmount_G: Decimal;
        TotalQty_G: Decimal;
        CurrReportNo: Integer;
        ColourLbl: Label 'Colour';
        CurrReportPAGENOCaptionLbl: Label 'Page';
        CustomerNoLbl: Label 'Customer No.';
        DescriptionLbl: Label 'Description';
        DestLocationLbl: Label 'Dest. Location';
        EmailLbl: Label 'E-Mail';
        ExternalDocumentNoLbl: Label 'External Document No.';
        FaxNoLbl: Label 'Fax No.';
        HomepageLbl: Label 'Homepage';
        ItemNoLbl: Label 'Item No.';
        PhoneNoLbl: Label 'Phone No.';
        PostingDateLbl: Label 'Posting Date';
        PriceLbl: Label 'Price';
        QuantityLbl: Label 'Quantity';
        ShipmentDateLbl: Label 'Shipment Date';
        ShipmentMethodLbl: Label 'Shipment Method';
        SizeLbl: Label 'Size';
        SourceDocumentLbl: Label 'Source Document';
        SrLbl: Label 'SR';
        SuggRetPriceLbl: Label 'sugg. Ret. Price';
        TotalLbl: Label 'Total';
        TotalQuantityLbl: Label 'Total Quantity';
        TotalValueLbl: Label 'Total Value';
        UomLbl: Label 'UOM';
        VendorNoLbl: Label 'Vendor No.';
        WarehousePostedShipmentCaptionLbl: Label 'Warehouse Posted Shipment';
        WarehouseShipmentNoLbl: Label 'Warehouse Shipment No.';
        CompAddr_G: array[8] of Text[50];
        DestinationNoCaption_G: Text[50];
        FooterArray_G: array[4, 4] of Text[50];
        ShipmentMethodCaption_G: Text[50];
        ShipToAddr_G: array[8] of Text[50];
        SuggestedUnitPriceCaption_G: Text[50];
        TotalAmountCaption_G: Text[50];
        UnitPriceCaption_G: Text[50];

    local procedure GetLocation(LocationCode: Code[10])
    begin
        if LocationCode = '' then
            Location.Init()
        else
            if Location.Code <> LocationCode then
                Location.Get(LocationCode);
    end;

    local procedure FormatAddressFields(var PostedWhseShipmentHeader_PT: Record "Posted Whse. Shipment Header")
    begin
        // beterna CLI 05.03.19...
        // statt: FormatAddress_GC.PostedWhseShipmentAddr_FN(ShipToAddr_G,"Posted Whse. Shipment Header");
        FormatAddressFunctions_GC.PostedWhseShipmentAddr_FN(ShipToAddr_G, "Posted Whse. Shipment Header");
        // ...beterna CLI 05.03.19
        FormatAddress_GC.Company(CompAddr_G, CompanyInformation_GT);

        //beterna LS 11.06.2018...
        if UseEpostLayout_G then
            CompressArray(ShipToAddr_G);
        //...beterna LS 11.06.2018
    end;

    local procedure FormatDocumentFields(PostedWhseShipmentHeader_PT: Record "Posted Whse. Shipment Header")
    var
        BETFNDocumentFooterSetup: Record "BET FN Document Footer Setup";
        Customer_LT: Record Customer;
        Vendor_LT: Record Vendor;
        LanguageCode_L: Code[10];
    begin
        Clear(LanguageCode_L);
        case PostedWhseShipmentHeader_PT."BET FN Destination Type" of
            PostedWhseShipmentHeader_PT."BET FN Destination Type"::Customer:
                if Customer_LT.Get(PostedWhseShipmentHeader_PT."BET FN Destination No") then
                    LanguageCode_L := Customer_LT."Language Code";
            PostedWhseShipmentHeader_PT."BET FN Destination Type"::Vendor:
                if Vendor_LT.Get(PostedWhseShipmentHeader_PT."BET FN Destination No") then
                    LanguageCode_L := Vendor_LT."Language Code";
        end;
        
        FashionLayoutMgt_GC.GetDocumentFooterAsArrayOrPicture(CurrReportNo, LanguageCode_L, PostedWhseShipmentHeader_PT."BET FN Ship To Cntry Rgn Code", FooterArray_G, TempTenantMediaFooter_GTT);

        ShipmentMethodCaption_G := CopyStr(FormatDocument_GC.SetText(ShipmentMethod_GT.Get(PostedWhseShipmentHeader_PT."Shipment Method Code"), ShipmentMethodLbl), 1, MaxStrLen(ShipmentMethodCaption_G));
        FormatDocument_GC.SetShipmentMethod(ShipmentMethod_GT, PostedWhseShipmentHeader_PT."Shipment Method Code", LanguageCode_G);

        UnitPriceCaption_G := CopyStr(FormatDocument_GC.SetText(PrintPrices_G, PriceLbl), 1, MaxStrLen(UnitPriceCaption_G));
        SuggestedUnitPriceCaption_G := CopyStr(FormatDocument_GC.SetText(PrintPrices_G, SuggRetPriceLbl), 1, MaxStrLen(SuggestedUnitPriceCaption_G));
        TotalAmountCaption_G := CopyStr(FormatDocument_GC.SetText(PrintPrices_G, TotalValueLbl), 1, MaxStrLen(TotalAmountCaption_G));

        if FashionLayoutMgt_GC.GetDocumentFooterSetup(CurrReportNo, LanguageCode_L, PostedWhseShipmentHeader_PT."BET FN Ship To Cntry Rgn Code", BETFNDocumentFooterSetup) then
            UseFooterPicture := BETFNDocumentFooterSetup.Type = BETFNDocumentFooterSetup.Type::Picture;
    end;
}

