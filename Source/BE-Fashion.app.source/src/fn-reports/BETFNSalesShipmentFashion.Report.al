/// <summary>
/// [fn-reports]
/// Modules: 
/// </summary>
report 5079402 "BET FN Sales Shipment Fashion"
{
    // FN TB 17.07.14 Bericht 208 kopiert und angepasst
    // FN TB 12.08.14 Artikelbild wird jetzt aus Fashion-Dokumenten geholt
    // FN TB 11.12.14 neuer Filter auf Kommentarzeilen "Delivery Note" = true
    // FN SF 28.03.15 Artikelnr. 2 anhand von Einrichtung
    // FN CLI 09.10.15 Ticket 547: RDLC-layout -> Absender einzeilig über Kundenadresse hinzugefügt
    // BEDAV SF 18.02.16 Adressfelder (Geeignete Größe-->Abschneiten von Buchstaben wie g etc. vermeiden)
    // 
    // BEDAV HW 12.09.16 Pictureaufruf angepasst
    // FN CLI 15.03.18 Ticket #1066: Fieldcaptions durch Textkonstanten ersetzt
    // FN CLI 23.04.18 Ticket #1065: Fehlende Gesamtmenge Matrix ergänzt
    // FN ROP 14.06.18 Ticket #1141: Anp.Sales Shipment Header - OnAfterGetRecord()
    // beterna LS 21.06.2018 : Code-Kapselung, Footer, Layout Anpassung
    // beterna LS 25.06.2018 : Matrixdruck bei "ShowInternalInfo" deaktivieren

    ApplicationArea = All;
    UsageCategory = None;
    DefaultLayout = RDLC;
    RDLCLayout = 'layout/SalesShipmentFN.rdlc';
    Caption = 'Sales - Shipment';
    PreviewMode = PrintLayout;

    dataset
    {
        dataitem("Sales Shipment Header"; "Sales Shipment Header")
        {
            DataItemTableView = sorting("No.");
            RequestFilterFields = "No.", "Sell-to Customer No.", "No. Printed";
            RequestFilterHeading = 'Posted Sales Shipment';
            column(No_SalesShptHeader; "No.")
            {
            }
            dataitem(CopyLoop; "Integer")
            {
                DataItemTableView = sorting(Number);
                column(Number_CopyLoop; Number)
                {
                }
                dataitem(SendHeaderFields; "Integer")
                {
                    DataItemTableView = sorting(Number) where(Number = const(1));
                    column(CompanyInfo2Picture; CompanyInfo2.Picture)
                    {
                    }
                    column(CompanyInfo1Picture; CompanyInfo1.Picture)
                    {
                    }
                    column(CompanyInfo3Picture; CompanyInfo3.Picture)
                    {
                    }
                    column(SalesShptCopyText; StrSubstNo(SalesShipmentLbl, CopyText))
                    {
                    }
                    column(ShipToAddr1; ShipToAddr[1])
                    {
                    }
                    column(CompanyAddr1; CompanyAddr[1])
                    {
                    }
                    column(ShipToAddr2; ShipToAddr[2])
                    {
                    }
                    column(CompanyAddr2; CompanyAddr[2])
                    {
                    }
                    column(ShipToAddr3; ShipToAddr[3])
                    {
                    }
                    column(CompanyAddr3; CompanyAddr[3])
                    {
                    }
                    column(ShipToAddr4; ShipToAddr[4])
                    {
                    }
                    column(CompanyAddr4; CompanyAddr[4])
                    {
                    }
                    column(ShipToAddr5; ShipToAddr[5])
                    {
                    }
                    column(CompanyInfoPhoneNo; CompanyInfo."Phone No.")
                    {
                    }
                    column(ShipToAddr6; ShipToAddr[6])
                    {
                    }
                    column(CompanyInfoHomePage; CompanyInfo."Home Page")
                    {
                    }
                    column(CompanyInfoEmail; CompanyInfo."E-Mail")
                    {
                    }
                    column(CompanyInfoFaxNo; CompanyInfo."Fax No.")
                    {
                    }
                    column(CompanyInfoVATRegtnNo; CompanyInfo."VAT Registration No.")
                    {
                    }
                    column(CompanyInfoGiroNo; CompanyInfo."Giro No.")
                    {
                    }
                    column(CompanyInfoBankName; CompanyInfo."Bank Name")
                    {
                    }
                    column(CompanyInfoBankAccountNo; CompanyInfo."Bank Account No.")
                    {
                    }
                    column(SelltoCustNo_SalesShptHeader; "Sales Shipment Header"."Sell-to Customer No.")
                    {
                    }
                    column(DocDate_SalesShptHeader; "Sales Shipment Header"."Document Date")
                    {
                    }
                    column(SalesPersonText; SalesPersonText)
                    {
                    }
                    column(SalesPurchPersonName; SalesPurchPerson.Name)
                    {
                    }
                    column(ReferenceText; ReferenceText)
                    {
                    }
                    column(YourRef_SalesShptHeader; "Sales Shipment Header"."Your Reference")
                    {
                    }
                    column(ShipToAddr7; ShipToAddr[7])
                    {
                    }
                    column(ShipToAddr8; ShipToAddr[8])
                    {
                    }
                    column(CompanyAddr5; CompanyAddr[5])
                    {
                    }
                    column(CompanyAddr6; CompanyAddr[6])
                    {
                    }
                    column(ShptDate_SalesShptHeader; "Sales Shipment Header"."Shipment Date")
                    {
                    }
                    column(ItemTrackingAppendixCaption; ItemTrackingAppendixCaptionLbl)
                    {
                    }
                    column(PhoneNoCaption; PhoneNoCaptionLbl)
                    {
                    }
                    column(VATRegNoCaption; VATRegNoCaptionLbl)
                    {
                    }
                    column(GiroNoCaption; GiroNoCaptionLbl)
                    {
                    }
                    column(BankNameCaption; BankNameCaptionLbl)
                    {
                    }
                    column(BankAccNoCaption; BankAccNoCaptionLbl)
                    {
                    }
                    column(ShipmentNoCaption; ShipmentNoCaptionLbl)
                    {
                    }
                    column(ShipmentDateCaption; ShipmentDateCaptionLbl)
                    {
                    }
                    column(HomePageCaption; HomePageCaptionLbl)
                    {
                    }
                    column(EmailCaption; EmailCaptionLbl)
                    {
                    }
                    column(DocumentDateCaption; DocumentDateCaptionLbl)
                    {
                    }
                    column(SelltoCustNo_SalesShptHeaderCaption; SellToCustomerNoLbl)
                    {
                    }
                    column(PageCaption; PageCaptionCapLbl)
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
                dataitem(DimensionLoop1; "Integer")
                {
                    DataItemLinkReference = "Sales Shipment Header";
                    DataItemTableView = sorting(Number) where(Number = filter(1 ..));
                    column(Number_DimensionLoop1; Number)
                    {
                    }
                    column(DimText; DimText)
                    {
                    }
                    column(HeaderDimensionsCaption; HeaderDimensionsCaptionLbl)
                    {
                    }

                    trigger OnAfterGetRecord()
                    begin
                        if Number = 1 then begin
                            if not DimSetEntry1.FindSet() then
                                CurrReport.Break();
                        end else
                            if not Continue then
                                CurrReport.Break();

                        Clear(DimText);
                        Continue := false;
                        repeat
                            OldDimText := CopyStr(DimText, 1, MaxStrLen(OldDimText));
                            if DimText = '' then
                                DimText := StrSubstNo('%1 - %2', DimSetEntry1."Dimension Code", DimSetEntry1."Dimension Value Code")
                            else
                                DimText :=
                                  CopyStr(StrSubstNo(
                                    '%1; %2 - %3', DimText,
                                    DimSetEntry1."Dimension Code", DimSetEntry1."Dimension Value Code"), 1, MaxStrLen(DimText));
                            if StrLen(DimText) > MaxStrLen(OldDimText) then begin
                                DimText := OldDimText;
                                Continue := true;
                                exit;
                            end;
                        until DimSetEntry1.Next() = 0;
                    end;

                    trigger OnPreDataItem()
                    begin
                        if not ShowInternalInfo then
                            CurrReport.Break();
                    end;
                }
                dataitem("Sales Comment Line"; "Sales Comment Line")
                {
                    DataItemLink = "No." = field("No.");
                    DataItemLinkReference = "Sales Shipment Header";
                    DataItemTableView = sorting("No.", "Document Line No.", "Line No.", "Document Type") where("Document Type" = const(Shipment), "Document Line No." = const(0), "BET FN Delivery Note" = const(true));
                    column(LineNo_SalesCommentLine; "Line No.")
                    {
                    }
                    column(Comment_SalesCommentLine; Comment)
                    {
                    }
                }
                dataitem("Sales Shipment Line"; "Sales Shipment Line")
                {
                    DataItemLink = "Document No." = field("No.");
                    DataItemLinkReference = "Sales Shipment Header";
                    DataItemTableView = sorting("Document No.", "Line No.");
                    column(Description_SalesShptLine; Description)
                    {
                    }
                    column(ShowInternalInformation; ShowInternalInfo)
                    {
                    }
                    column(Show_CorrectionLines; ShowCorrectionLines)
                    {
                    }
                    column(Type_SalesShptLine; Format(Type, 0, 2))
                    {
                    }
                    column(AssemblyHeaderExists; AsmHeaderExists)
                    {
                    }
                    column(DocumentNo_SalesShptLine; "Document No.")
                    {
                    }
                    column(Qty_SalesShptLine; Quantity)
                    {
                    }
                    column(UOM_SalesShptLine; "Unit of Measure")
                    {
                    }
                    column(No_SalesShptLine; ReportNo_G)
                    {
                    }
                    column(LineNo_SalesShptLine; "Line No.")
                    {
                    }
                    column(Description_SalesShptLineCaption; DescriptionLbl)
                    {
                    }
                    column(Qty_SalesShptLineCaption; QuantityLbl)
                    {
                    }
                    column(UOM_SalesShptLineCaption; UomLbl)
                    {
                    }
                    column(No_SalesShptLineCaption; NoLbl)
                    {
                    }
                    column(UnitPrice_SalesShipmentLineCaption; UnitPriceCaption_G)
                    {
                    }
                    column(UnitPrice_SalesShipmentLine; "Unit Price")
                    {
                    }
                    column(SuggestedRetailPrice_SalesShipmentLineCaption; SuggestedRetailPriceCaption_G)
                    {
                    }
                    column(SuggestedRetailPrice_SalesShipmentLine; "BET FN Suggested Retail Price")
                    {
                    }
                    column(SizeRun_SalesShipmentLineCaption; SrLbl)
                    {
                    }
                    column(SizeRun_SalesShipmentLine; "BET FN Size Run")
                    {
                    }
                    column(Size_SalesShipmentLineCaption; SizeLbl)
                    {
                    }
                    column(Size_SalesShipmentLine; "BET FN Size")
                    {
                    }
                    column(Colour_SalesShipmentLineCaption; ColourLbl)
                    {
                    }
                    column(Colour_SalesShipmentLine; "BET FN Colour")
                    {
                    }
                    column(ColourDescription_SalesShipmentLine; "BET FN Colour Description")
                    {
                    }
                    column(Picture_Item; TempTenantMedia_GTT.Content)
                    {
                    }
                    column(TotalAmountCaption; TotalAmountCaption_G)
                    {
                    }
                    column(TotalAmount; TotalAmount_G)
                    {
                    }
                    column(ItemRefNo_Caption; ItemReferenceNoCaption_G)
                    {
                    }
                    column(ItemRefNo_SalesShipmentLine; "Item Reference No.")
                    {
                    }
                    dataitem(DimensionLoop2; "Integer")
                    {
                        DataItemTableView = sorting(Number) where(Number = filter(1 ..));
                        column(Number_DimensionLoop2; Number)
                        {
                        }
                        column(DimText1; DimText)
                        {
                        }
                        column(LineDimensionsCaption; LineDimensionsCaptionLbl)
                        {
                        }

                        trigger OnAfterGetRecord()
                        begin
                            if Number = 1 then begin
                                if not DimSetEntry2.FindSet() then
                                    CurrReport.Break();
                            end else
                                if not Continue then
                                    CurrReport.Break();

                            Clear(DimText);
                            Continue := false;
                            repeat
                                OldDimText := CopyStr(DimText, 1, MaxStrLen(OldDimText));
                                if DimText = '' then
                                    DimText := StrSubstNo('%1 - %2', DimSetEntry2."Dimension Code", DimSetEntry2."Dimension Value Code")
                                else
                                    DimText :=
                                      CopyStr(StrSubstNo(
                                        '%1; %2 - %3', DimText,
                                        DimSetEntry2."Dimension Code", DimSetEntry2."Dimension Value Code"), 1, MaxStrLen(DimText));
                                if StrLen(DimText) > MaxStrLen(OldDimText) then begin
                                    DimText := OldDimText;
                                    Continue := true;
                                    exit;
                                end;
                            until DimSetEntry2.Next() = 0;
                        end;

                        trigger OnPreDataItem()
                        begin
                            if not ShowInternalInfo then
                                CurrReport.Break();
                        end;
                    }
                    dataitem(DisplayAsmInfo; "Integer")
                    {
                        DataItemTableView = sorting(Number);
                        column(PostedAsmLineItemNo; BlanksForIndent() + PostedAsmLine."No.")
                        {
                        }
                        column(PostedAsmLineDescription; BlanksForIndent() + PostedAsmLine.Description)
                        {
                        }
                        column(PostedAsmLineQuantity; PostedAsmLine.Quantity)
                        {
                            DecimalPlaces = 0 : 5;
                        }
                        column(PostedAsmLineUOMCode; GetUnitOfMeasureDescr(PostedAsmLine."Unit of Measure Code"))
                        {
                        }

                        trigger OnAfterGetRecord()
                        var
                            ItemTranslation: Record "Item Translation";
                        begin
                            if Number = 1 then
                                PostedAsmLine.FindSet()
                            else
                                PostedAsmLine.Next();

                            if ItemTranslation.Get(PostedAsmLine."No.",
                                 PostedAsmLine."Variant Code",
                                 "Sales Shipment Header"."Language Code")
                            then
                                PostedAsmLine.Description := ItemTranslation.Description;
                        end;

                        trigger OnPreDataItem()
                        begin
                            if not DisplayAssemblyInformation then
                                CurrReport.Break();
                            if not AsmHeaderExists then
                                CurrReport.Break();

                            PostedAsmLine.SetRange("Document No.", PostedAsmHeader."No.");
                            SetRange(Number, 1, PostedAsmLine.Count());
                        end;
                    }
                    dataitem("Sales Comment Line 2"; "Sales Comment Line")
                    {
                        DataItemLink = "No." = field("Document No."), "Document Line No." = field("Line No.");
                        DataItemTableView = sorting("No.", "Document Line No.", "Line No.", "Document Type") where("Document Type" = const(Shipment), "BET FN Delivery Note" = const(true));
                        column(LineNo_SalesCommentLine2; "Line No.")
                        {
                        }
                        column(Comment_SalesCommentLine2; Comment)
                        {
                        }
                    }

                    trigger OnAfterGetRecord()
                    var
                        SizesAssigned_LT: Record "BET FN Sizes Assigned";
                        FashionDocumentMgt_LC: Codeunit "BET FN Fashion Document Mgt";
                        RecRef_LTR: RecordRef;
                        InStream_L: InStream;
                        OutStream_L: OutStream;
                    begin
                        if not ShowCorrectionLines and Correction then
                            CurrReport.Skip();

                        DimSetEntry2.SetRange("Dimension Set ID", "Dimension Set ID");
                        if DisplayAssemblyInformation then
                            AsmHeaderExists := AsmToShipmentExists(PostedAsmHeader);

                        // FN TB 17.07.14 ...
                        if PrintUnitPrices_G then begin
                            UnitPriceCaption_G := PriceLbl;
                            SuggestedRetailPriceCaption_G := SuggRetailPriceLbl;
                            TotalAmountCaption_G := TotalValueLbl;
                        end else begin
                            Clear(UnitPriceCaption_G);
                            Clear(SuggestedRetailPriceCaption_G);
                            Clear(TotalAmountCaption_G);
                            "Unit Price" := 0;
                            "BET FN Suggested Retail Price" := 0;
                        end;

                        // FN TB 12.08.14 ...
                        //BEDAV HW 09.09.16
                        Clear(Item_GT);
                        Clear(TempBlob_GC);
                        TempTenantMedia_GTT.Reset();
                        TempTenantMedia_GTT.DeleteAll();
                        if Type = Type::Item then
                            if Item_GT.Get("No.") then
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

                        TotalAmount_G += Quantity * "Unit Price";
                        // ... FN TB 17.07.14

                        ItemReferenceNoCaption_G := CopyStr(FormatDocument.SetText("Item Reference No." = '', ItemReferenceNoLbl), 1, MaxStrLen(ItemReferenceNoCaption_G)); //beterna LS 21.06.2018

                        ReportNo_G := FashionLayoutMgt_GC.GetItemNo("Sales Shipment Line"."No."); //BEDAV SF 28.03.15
                    end;

                    trigger OnPostDataItem()
                    begin
                        // TB: wird trotz BREAK im OnPreDataItem ausgeführt

                        // Item Tracking:
                        if ShowLotSN then begin
                            ItemTrackingDocMgt.SetRetrieveAsmItemTracking(true);
                            TrackingSpecCount := ItemTrackingDocMgt.RetrieveDocumentItemTracking(TempTrackingSpecBuffer_GTT, "Sales Shipment Header"."No.",
                                Database::"Sales Shipment Header", 0);
                            ItemTrackingDocMgt.SetRetrieveAsmItemTracking(false);
                        end;
                    end;

                    trigger OnPreDataItem()
                    begin
                        // FN TB 17.07.14 ...
                        if PrintMatrix_G then
                            CurrReport.Break();
                        // ... FN TB 17.07.14

                        MoreLines := Find('+');
                        while MoreLines and (Description = '') and ("No." = '') and (Quantity = 0) do
                            MoreLines := Next(-1) <> 0;
                        if not MoreLines then
                            CurrReport.Break();
                        SetRange("Line No.", 0, "Line No.");

                        TotalAmount_G := 0;
                    end;
                }
                dataitem("Print Matrix Loop"; "Integer")
                {
                    DataItemTableView = sorting(Number);
                    column(MatrixLine_EntryNo; TempPrintMatrixContainer_GTT."Entry No.")
                    {
                    }
                    column(MatrixLine_Type; Format(TempPrintMatrixContainer_GTT.Type, 0, 2))
                    {
                    }
                    column(MatrixLine_NoCaption; NoLbl)
                    {
                    }
                    column(MatrixLine_No; ReportNo_G)
                    {
                    }
                    column(MatrixLine_ColourCaption; ColourLbl)
                    {
                    }
                    column(MatrixLine_Colour; TempPrintMatrixContainer_GTT.Colour)
                    {
                    }
                    column(MatrixLine_SizeRunCaption; SrLbl)
                    {
                    }
                    column(MatrixLine_SizeRun; TempPrintMatrixContainer_GTT."Size Run")
                    {
                    }
                    column(MatrixLine_DescriptionCaption; DescriptionLbl)
                    {
                    }
                    column(MatrixLine_Description; TempPrintMatrixContainer_GTT.Description)
                    {
                    }
                    column(MatrixLine_UnitOfMeasureCaption; UomLbl)
                    {
                    }
                    column(MatrixLine_UnitOfMeasure; TempPrintMatrixContainer_GTT."Unit of Measure")
                    {
                    }
                    column(MatrixLine_PriceCaption; UnitPriceCaption_G)
                    {
                    }
                    column(MatrixLine_Price; TempPrintMatrixContainer_GTT.Price)
                    {
                    }
                    column(MatrixLine_SuggestedRetailPriceCaption; SuggestedRetailPriceCaption_G)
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
                    column(MatrixLine_SumCaption; TotalLbl)
                    {
                    }
                    column(Matrix_TotalQtyCaption; TotalQuantityLbl)
                    {
                    }
                    column(MatrixLine_Sum; TempPrintMatrixContainer_GTT.Sum)
                    {
                    }
                    column(MatrixLine_ColourDescription; TempPrintMatrixContainer_GTT."Colour Description")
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
                    column(MatrixLine_PrintSecondMatrixLine; PrintSecondMatrixLine_G)
                    {
                    }
                    column(MatrixLine_PrintThirdMatrixLine; PrintThirdMatrixLine_G)
                    {
                    }
                    column(MatrixLine_PrintFourthMatrixLine; PrintFourthMatrixLine_G)
                    {
                    }
                    column(MatrixLine_PrintNonItemLineCaptions; PrintNonItemLineCaptions_G)
                    {
                    }
                    column(MatrixLine_TotalAmountCaption; TotalAmountCaption_G)
                    {
                    }
                    column(MatrixLine_TotalAmount; TotalAmount_G)
                    {
                    }
                    column(MatrixLine_TotalQty; TotalQty_G)
                    {
                        DecimalPlaces = 0 : 2;
                    }
                    dataitem("Print Matrix Entry Loop"; "Integer")
                    {
                        DataItemTableView = sorting(Number);
                        column(MartixLine_Size_SalesShipmentLine; SalesShipmentLine_GT."BET FN Size")
                        {
                        }
                        dataitem(DimensionLoop3; "Integer")
                        {
                            DataItemTableView = sorting(Number) where(Number = filter(1 ..));
                            column(Number_DimensionLoop3; Number)
                            {
                            }
                            column(DimText2; DimText)
                            {
                            }
                            column(MatrixLineDimensionsCaption; LineDimensionsCaptionLbl)
                            {
                            }

                            trigger OnAfterGetRecord()
                            begin
                                if Number = 1 then begin
                                    if not DimSetEntry2.FindSet() then
                                        CurrReport.Break();
                                end else
                                    if not Continue then
                                        CurrReport.Break();

                                Clear(DimText);
                                Continue := false;
                                repeat
                                    OldDimText := CopyStr(DimText, 1, MaxStrLen(OldDimText));
                                    if DimText = '' then
                                        DimText := StrSubstNo('%1 - %2', DimSetEntry2."Dimension Code", DimSetEntry2."Dimension Value Code")
                                    else
                                        DimText :=
                                          CopyStr(StrSubstNo(
                                            '%1; %2 - %3', DimText,
                                            DimSetEntry2."Dimension Code", DimSetEntry2."Dimension Value Code"), 1, MaxStrLen(DimText));
                                    if StrLen(DimText) > MaxStrLen(OldDimText) then begin
                                        DimText := OldDimText;
                                        Continue := true;
                                        exit;
                                    end;
                                until DimSetEntry2.Next() = 0;
                            end;

                            trigger OnPreDataItem()
                            begin
                                if not ShowInternalInfo then
                                    CurrReport.Break();

                                DimSetEntry2.SetRange("Dimension Set ID", SalesShipmentLine_GT."Dimension Set ID");
                            end;
                        }
                        dataitem(DisplayAsmInfo2; "Integer")
                        {
                            DataItemTableView = sorting(Number);
                            column(PostedAsmLineItemNo2; BlanksForIndent() + PostedAsmLine."No.")
                            {
                            }
                            column(PostedAsmLineDescription2; BlanksForIndent() + PostedAsmLine.Description)
                            {
                            }
                            column(PostedAsmLineQuantity2; PostedAsmLine.Quantity)
                            {
                                DecimalPlaces = 0 : 5;
                            }
                            column(PostedAsmLineUOMCode2; GetUnitOfMeasureDescr(PostedAsmLine."Unit of Measure Code"))
                            {
                            }

                            trigger OnAfterGetRecord()
                            var
                                ItemTranslation: Record "Item Translation";
                            begin
                                if Number = 1 then
                                    PostedAsmLine.FindSet()
                                else
                                    PostedAsmLine.Next();

                                if ItemTranslation.Get(PostedAsmLine."No.",
                                     PostedAsmLine."Variant Code",
                                     "Sales Shipment Header"."Language Code")
                                then
                                    PostedAsmLine.Description := ItemTranslation.Description;
                            end;

                            trigger OnPreDataItem()
                            begin
                                if not DisplayAssemblyInformation then
                                    CurrReport.Break();
                                if not AsmHeaderExists then
                                    CurrReport.Break();

                                PostedAsmLine.SetRange("Document No.", PostedAsmHeader."No.");
                                SetRange(Number, 1, PostedAsmLine.Count());
                            end;
                        }
                        dataitem("Sales Comment Line 3"; "Sales Comment Line")
                        {
                            DataItemTableView = sorting("No.", "Document Line No.", "Line No.", "Document Type");
                            column(SizeFromComment; SizeFromComment_G)
                            {
                            }
                            column(LineNo_SalesCommentLine3; "Line No.")
                            {
                            }
                            column(Comment_SalesCommentLine3; Comment)
                            {
                            }

                            trigger OnAfterGetRecord()
                            begin
                                if FirstComment_G then begin
                                    SizeFromComment_G := StrSubstNo('%1 %2', SizeLbl, SalesShipmentLine_GT."BET FN Size");
                                    FirstComment_G := false;
                                end else
                                    Clear(SizeFromComment_G);
                            end;

                            trigger OnPreDataItem()
                            begin
                                SetRange("Document Type", "Document Type"::Shipment);
                                SetRange("No.", SalesShipmentLine_GT."Document No.");
                                SetRange("Document Line No.", SalesShipmentLine_GT."Line No.");
                                SetRange("BET FN Delivery Note", true);

                                FirstComment_G := true;
                            end;
                        }

                        trigger OnAfterGetRecord()
                        var
                            SizesAssigned_LT: Record "BET FN Sizes Assigned";
                        begin
                            if Number = 1 then
                                TempPrintMatrixContainerEntry_GTT.FindSet()
                            else
                                TempPrintMatrixContainerEntry_GTT.Next();

                            SalesShipmentLine_GT.Get(TempPrintMatrixContainerEntry_GTT."Document No.", TempPrintMatrixContainerEntry_GTT."Document Line No.");

                            if SizesAssigned_LT.Get(SalesShipmentLine_GT."BET FN Size Run", SalesShipmentLine_GT."BET FN Size") then
                                if SizesAssigned_LT."Print Size" <> '' then
                                    SalesShipmentLine_GT."BET FN Size" := SizesAssigned_LT."Print Size";

                            if DisplayAssemblyInformation then
                                AsmHeaderExists := SalesShipmentLine_GT.AsmToShipmentExists(PostedAsmHeader);
                        end;

                        trigger OnPreDataItem()
                        begin
                            TempPrintMatrixContainerEntry_GTT.SetRange("Entry No.", TempPrintMatrixContainer_GTT."Entry No.");

                            SetRange(Number, 1, TempPrintMatrixContainerEntry_GTT.Count());
                        end;
                    }

                    trigger OnAfterGetRecord()
                    var
                        FashionDocumentMgt_LC: Codeunit "BET FN Fashion Document Mgt";
                        RecRef_LTR: RecordRef;
                        LastLineWasItemLine_L: Boolean;
                        InStream_L: InStream;
                        OutStream_L: OutStream;
                    begin
                        if Number = 1 then begin
                            TempPrintMatrixContainer_GTT.FindSet();
                            PrintNonItemLineCaptions_G := not (TempPrintMatrixContainer_GTT.Type in [TempPrintMatrixContainer_GTT.Type::Item, TempPrintMatrixContainer_GTT.Type::" "]);
                        end else begin // Nichtartikelzeilen-Überschriften drucken, wenn nach einer Artikelzeile eine Nichtartikelzeile kommt
                            LastLineWasItemLine_L := TempPrintMatrixContainer_GTT.Type in [TempPrintMatrixContainer_GTT.Type::Item, TempPrintMatrixContainer_GTT.Type::" "];
                            TempPrintMatrixContainer_GTT.Next();
                            PrintNonItemLineCaptions_G := LastLineWasItemLine_L and not (TempPrintMatrixContainer_GTT.Type in [TempPrintMatrixContainer_GTT.Type::Item, TempPrintMatrixContainer_GTT.Type::" "]);
                        end;

                        TempPrintMatrixContainer_GTT.TranslateSizes(TempPrintMatrixContainer_GTT, "Sales Shipment Header"."Language Code");

                        PrintSecondMatrixLine_G := TempPrintMatrixContainer_GTT."Size 13" <> ''; // 12 Größen pro Zeile
                        PrintThirdMatrixLine_G := (TempPrintMatrixContainer_GTT."Size 25" <> '');   // FN ROP 20.06.18
                        PrintFourthMatrixLine_G := (TempPrintMatrixContainer_GTT."Size 37" <> '');  // FN ROP 20.06.18

                        if (TempPrintMatrixContainer_GTT.Type = TempPrintMatrixContainer_GTT.Type::"G/L Account") and (not ShowInternalInfo) then
                            TempPrintMatrixContainer_GTT."No." := '';

                        if PrintUnitPrices_G then begin
                            UnitPriceCaption_G := PriceLbl;
                            SuggestedRetailPriceCaption_G := SuggRetailPriceLbl;
                            TotalAmountCaption_G := TotalValueLbl;
                        end else begin
                            Clear(UnitPriceCaption_G);
                            Clear(SuggestedRetailPriceCaption_G);
                            Clear(TotalAmountCaption_G);
                            TempPrintMatrixContainer_GTT.Price := 0;
                            TempPrintMatrixContainer_GTT."Suggested Retail Price" := 0;
                        end;

                        // FN TB 12.08.14 ...
                        Clear(Item_GT);
                        Clear(TempBlob_GC);
                        TempTenantMedia_GTT.Reset();
                        TempTenantMedia_GTT.DeleteAll();
                        if TempPrintMatrixContainer_GTT.Type = TempPrintMatrixContainer_GTT.Type::Item then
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

                        TotalAmount_G += TempPrintMatrixContainer_GTT.Price * TempPrintMatrixContainer_GTT.Sum;
                        ReportNo_G := FashionLayoutMgt_GC.GetItemNo(TempPrintMatrixContainer_GTT."No."); //BEDAV SF 28.03.15

                        TotalQty_G := TotalQty_G + TempPrintMatrixContainer_GTT.Sum; //FN CLI 23.04.18
                    end;

                    trigger OnPreDataItem()
                    begin
                        if not PrintMatrix_G then
                            CurrReport.Break();

                        TempPrintMatrixContainer_GTT.Reset();

                        SetRange(Number, 1, TempPrintMatrixContainer_GTT.Count());

                        TotalAmount_G := 0;
                    end;
                }
                dataitem(Total; "Integer")
                {
                    DataItemTableView = sorting(Number) where(Number = const(1));
                }
                dataitem(Total2; "Integer")
                {
                    DataItemTableView = sorting(Number) where(Number = const(1));
                    column(BilltoCustNo_SalesShptHeader; "Sales Shipment Header"."Bill-to Customer No.")
                    {
                    }
                    column(CustAddr1; CustAddr[1])
                    {
                    }
                    column(CustAddr2; CustAddr[2])
                    {
                    }
                    column(CustAddr3; CustAddr[3])
                    {
                    }
                    column(CustAddr4; CustAddr[4])
                    {
                    }
                    column(CustAddr5; CustAddr[5])
                    {
                    }
                    column(CustAddr6; CustAddr[6])
                    {
                    }
                    column(CustAddr7; CustAddr[7])
                    {
                    }
                    column(CustAddr8; CustAddr[8])
                    {
                    }
                    column(BilltoAddressCaption; BilltoAddressCaptionLbl)
                    {
                    }
                    column(BilltoCustNo_SalesShptHeaderCaption; BillToCustomerNoLbl)
                    {
                    }

                    trigger OnPreDataItem()
                    begin
                        if not ShowCustAddr then
                            CurrReport.Break();
                    end;
                }
                dataitem(ItemTrackingLine; "Integer")
                {
                    DataItemTableView = sorting(Number);
                    column(TempTrackingSpecBuffer_GTTNo; TempTrackingSpecBuffer_GTT."Item No.")
                    {
                    }
                    column(TempTrackingSpecBuffer_GTTDesc; TempTrackingSpecBuffer_GTT.Description)
                    {
                    }
                    column(TempTrackingSpecBuffer_GTTLotNo; TempTrackingSpecBuffer_GTT."Lot No.")
                    {
                    }
                    column(TempTrackingSpecBuffer_GTTSerNo; TempTrackingSpecBuffer_GTT."Serial No.")
                    {
                    }
                    column(TempTrackingSpecBuffer_GTTQty; TempTrackingSpecBuffer_GTT."Quantity (Base)")
                    {
                    }
                    column(ShowTotal; ShowTotal)
                    {
                    }
                    column(ShowGroup; ShowGroup)
                    {
                    }
                    column(QuantityCaption; QuantityCaptionLbl)
                    {
                    }
                    column(SerialNoCaption; SerialNoCaptionLbl)
                    {
                    }
                    column(LotNoCaption; LotNoCaptionLbl)
                    {
                    }
                    column(DescriptionCaption; DescriptionCaptionLbl)
                    {
                    }
                    column(NoCaption; NoCaptionLbl)
                    {
                    }
                    dataitem(TotalItemTracking; "Integer")
                    {
                        DataItemTableView = sorting(Number) where(Number = const(1));
                        column(Quantity1; TotalQty)
                        {
                        }
                    }

                    trigger OnAfterGetRecord()
                    begin
                        if Number = 1 then
                            TempTrackingSpecBuffer_GTT.FindSet()
                        else
                            TempTrackingSpecBuffer_GTT.Next();

                        if not ShowCorrectionLines and TempTrackingSpecBuffer_GTT.Correction then
                            CurrReport.Skip();
                        if TempTrackingSpecBuffer_GTT.Correction then
                            TempTrackingSpecBuffer_GTT."Quantity (Base)" := -TempTrackingSpecBuffer_GTT."Quantity (Base)";

                        ShowTotal := false;
                        if ItemTrackingAppendix.IsStartNewGroup(TempTrackingSpecBuffer_GTT) then
                            ShowTotal := true;

                        ShowGroup := false;
                        if (TempTrackingSpecBuffer_GTT."Source Ref. No." <> OldRefNo) or
                           (TempTrackingSpecBuffer_GTT."Item No." <> OldNo)
                        then begin
                            OldRefNo := TempTrackingSpecBuffer_GTT."Source Ref. No.";
                            OldNo := TempTrackingSpecBuffer_GTT."Item No.";
                            TotalQty := 0;
                        end else
                            ShowGroup := true;
                        TotalQty += TempTrackingSpecBuffer_GTT."Quantity (Base)";
                    end;

                    trigger OnPreDataItem()
                    begin
                        if TrackingSpecCount = 0 then
                            CurrReport.Break();
                        // CurrReport.NewPage;
                        SetRange(Number, 1, TrackingSpecCount);
                        TempTrackingSpecBuffer_GTT.SetCurrentKey("Source ID", "Source Type", "Source Subtype", "Source Batch Name",
                          "Source Prod. Order Line", "Source Ref. No.");
                    end;
                }

                trigger OnAfterGetRecord()
                begin
                    if Number > 1 then
                        CopyText := CopyLbl;
                    TotalQty := 0;           // Item Tracking

                    // FN TB 17.07.14 ... aus OnPreDataItem vom PageLoop verschoben (DataItem nicht mehr vorhanden)
                    // Item Tracking:
                    if ShowLotSN then begin
                        TrackingSpecCount := 0;
                        OldRefNo := 0;
                        ShowGroup := false;
                    end;
                    // ... FN TB 17.07.14

                    TotalQty_G := 0;  //FN CLI 23.04.18
                end;

                trigger OnPostDataItem()
                begin
                    if not CurrReport.Preview() then
                        ShptCountPrinted.Run("Sales Shipment Header");
                end;

                trigger OnPreDataItem()
                begin
                    NoOfLoops := 1 + Abs(NoOfCopies);
                    //CopyText := ''; beterna LS 21.06.2018
                    SetRange(Number, 1, NoOfLoops);
                end;
            }

            trigger OnAfterGetRecord()
            var
                Language_LC: Codeunit Language;
            begin
                // FN TB 17.07.14 ...
                if not Customer_GT.Get("Sell-to Customer No.") then
                    Clear(Customer_GT);
                "Language Code" := Customer_GT."Language Code";
                // ... FN TB 17.07.14
                CurrReport.Language := Language_LC.GetLanguageIdOrDefault("Language Code");

                //beterna LS 21.06.2018...
                FormatAddressFields("Sales Shipment Header");
                FormatDocumentFields("Sales Shipment Header");
                //...beterna LS 21.06.2018 statt:
                // if RespCenter.Get("Responsibility Center") then begin
                //  FormatAddr.RespCenter(CompanyAddr,RespCenter);
                //  CompanyInfo."Phone No." := RespCenter."Phone No.";
                //  CompanyInfo."Fax No." := RespCenter."Fax No.";
                // end else
                //  FormatAddr.Company(CompanyAddr,CompanyInfo);

                DimSetEntry1.SetRange("Dimension Set ID", "Dimension Set ID");

                //beterna LS 21.06.2018
                // if "Salesperson Code" = '' then begin
                //  SalesPurchPerson.Init();
                //  SalesPersonText := '';
                // end else begin
                //  SalesPurchPerson.Get("Salesperson Code");
                //  SalesPersonText := Text000;
                // end;
                // if "Your Reference" = '' then
                //  ReferenceText := ''
                // else
                //  //FN CLI 15.03.18 ...
                //  //statt:  ReferenceText := FIELDCAPTION("Your Reference");
                //  ReferenceText := YourReferenceLbl;
                //  //... FN CLI 15.03.18
                // FormatAddr.SalesShptShipTo(ShipToAddr,"Sales Shipment Header");
                //
                // FormatAddr.SalesShptBillTo(CustAddr,ShipToAddr,"Sales Shipment Header"); //BEDAV HW 09.09.16 +ShipToAddr
                // ShowCustAddr := "Bill-to Customer No." <> "Sell-to Customer No.";
                // for i := 1 to ArrayLen(CustAddr) do
                //  if CustAddr[i] <> ShipToAddr[i] then
                //    ShowCustAddr := true;

                if LogInteraction then
                    if not CurrReport.Preview() then
                        SegManagement.LogDocument(
                          5, "No.", 0, 0, Database::Customer, "Sell-to Customer No.", "Salesperson Code",
                          "Campaign No.", "Posting Description", '');

                // FN TB 17.07.14 ...
                if PrintMatrix_G then begin
                    TempPrintMatrixContainer_GTT.Reset();
                    TempPrintMatrixContainer_GTT.DeleteAll();
                    TempPrintMatrixContainerEntry_GTT.Reset();
                    TempPrintMatrixContainerEntry_GTT.DeleteAll();
                    TempPrintMatrixContainer_GTT.FillPrintContainerFromT110("Sales Shipment Header"
                                                                            , TempPrintMatrixContainer_GTT
                                                                            , TempPrintMatrixContainerEntry_GTT
                                                                            , PrintAllSizes_G
                                                                            , CompressSizes_G //FN ROP 14.06.18...
                                                                            );
                end;
                // ... FN TB 17.07.14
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
                    field("Number of Copies"; NoOfCopies)
                    {
                        ApplicationArea = All;
                        Caption = 'No. of Copies';
                        ToolTip = 'Specifies the number of copies.';
                    }
                    field("Show Internal Information"; ShowInternalInfo)
                    {
                        ApplicationArea = All;
                        Caption = 'Show Internal Information';
                        ToolTip = 'Specifies whether to show internal information.';

                        trigger OnValidate()
                        begin
                            //beterna LS 25.06.2018
                            if ShowInternalInfo then
                                PrintMatrix_G := false;
                        end;
                    }
                    field("Log Interaction"; LogInteraction)
                    {
                        ApplicationArea = All;
                        Caption = 'Log Interaction';
                        Enabled = LogInteractionEnable;
                        ToolTip = 'Specifies whether to log interaction.';
                    }
                    field("Show Correction Lines"; ShowCorrectionLines)
                    {
                        ApplicationArea = All;
                        Caption = 'Show Correction Lines';
                        ToolTip = 'Specifies whether to show correction lines.';
                    }
                    field("Show Serial/Lot Number Appendix"; ShowLotSN)
                    {
                        ApplicationArea = All;
                        Caption = 'Show Serial/Lot Number Appendix';
                        ToolTip = 'Specifies whether to show serial/lot number appendix.';
                    }
                    field(DisplayAsmInfo; DisplayAssemblyInformation)
                    {
                        ApplicationArea = All;
                        Caption = 'Show Assembly Components';
                        ToolTip = 'Specifies whether to show assembly components.';
                    }
                    field(PrintMatrix; PrintMatrix_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Print Matrix';
                        Enabled = not ShowInternalInfo;
                        ToolTip = 'Specifies whether to print the matrix.';

                        trigger OnValidate()
                        begin
                            if not PrintMatrix_G then begin
                                PrintAllSizes_G := false;
                                CompressSizes_G := false;//FN ROP 22.06.18
                            end;
                        end;
                    }
                    field(PrintAllSizes; PrintAllSizes_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Print all sizes';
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
                    field(PrintUnitPrices; PrintUnitPrices_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Print Unit Prices';
                        ToolTip = 'Specifies whether to print unit prices.';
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

        trigger OnInit()
        begin
            LogInteractionEnable := true;
        end;

        trigger OnOpenPage()
        begin
            InitLogInteraction();
            LogInteractionEnable := LogInteraction;

            //beterna LS 25.06.2018
            if ShowInternalInfo then
                PrintMatrix_G := false;
        end;
    }

    labels
    {
    }

    trigger OnInitReport()
    begin
        CompanyInfo.Get();
        SalesSetup.Get();

        // FN TB 17.07.14 ...
        ShowPrintLogo_G := SalesSetup."Logo Position on Documents" <> SalesSetup."Logo Position on Documents"::"No Logo";
        if not ShowPrintLogo_G then
            PrintLogo_G := false;
        // ... FN TB 17.07.14
    end;

    trigger OnPreReport()
    begin
        if not CurrReport.UseRequestPage() then
            InitLogInteraction();
        AsmHeaderExists := false;

        //beterna LS 21.06.2018...
        if PrintLogo_G then
            FashionLayoutMgt_GC.SetLogoPosition(SalesSetup."Logo Position on Documents",
                                                CompanyInfo3, CompanyInfo1, CompanyInfo2);
        //...beterna LS 21.06.2018 statt:
        // FN TB 17.07.14 ...
        // if PrintLogo_G then
        //  // aus OnInitReport verschoben
        //  case SalesSetup."Logo Position on Documents" of
        //    SalesSetup."Logo Position on Documents"::"No Logo":
        //      ;
        //    SalesSetup."Logo Position on Documents"::Left:
        //      BEGIN
        //        CompanyInfo3.Get();
        //        CompanyInfo3.CalcFields(Picture);
        //      end;
        //    SalesSetup."Logo Position on Documents"::Center:
        //      BEGIN
        //        CompanyInfo1.Get();
        //        CompanyInfo1.CalcFields(Picture);
        //      end;
        //    SalesSetup."Logo Position on Documents"::Right:
        //      BEGIN
        //        CompanyInfo2.Get();
        //        CompanyInfo2.CalcFields(Picture);
        //      end;
        // end;
        // ... FN TB 17.07.14

        CurrReportNo := Report::"BET FN Sales Shipment Fashion";
    end;

    var
        TempPrintMatrixContainerEntry_GTT: Record "BET FN Print Matrix Cntr Ent" temporary;
        TempPrintMatrixContainer_GTT: Record "BET FN Print Matrix Container" temporary;
        TempTenantMediaFooter_GTT: Record "Tenant Media" temporary;
        CompanyInfo: Record "Company Information";
        CompanyInfo1: Record "Company Information";
        CompanyInfo2: Record "Company Information";
        CompanyInfo3: Record "Company Information";
        Customer_GT: Record Customer;
        DimSetEntry1: Record "Dimension Set Entry";
        DimSetEntry2: Record "Dimension Set Entry";
        Item_GT: Record Item;
        PostedAsmHeader: Record "Posted Assembly Header";
        PostedAsmLine: Record "Posted Assembly Line";
        RespCenter: Record "Responsibility Center";
        SalesSetup: Record "Sales & Receivables Setup";
        SalesPurchPerson: Record "Salesperson/Purchaser";
        SalesShipmentLine_GT: Record "Sales Shipment Line";
        TempTenantMedia_GTT: Record "Tenant Media" temporary;
        TempTrackingSpecBuffer_GTT: Record "Tracking Specification" temporary;
        ItemTrackingAppendix: Report "Item Tracking Appendix";
        FashionLayoutMgt_GC: Codeunit "BET FN Fashion Layout Mgt";
        FormatAddr: Codeunit "Format Address";
        FormatDocument: Codeunit "Format Document";
        ItemTrackingDocMgt: Codeunit "Item Tracking Doc. Management";
        ShptCountPrinted: Codeunit "Sales Shpt.-Printed";
        SegManagement: Codeunit SegManagement;
        TempBlob_GC: Codeunit "Temp Blob";
        AsmHeaderExists: Boolean;
        CompressSizes_G: Boolean;
        Continue: Boolean;
        DisplayAssemblyInformation: Boolean;
        FirstComment_G: Boolean;
        LogInteraction: Boolean;
        LogInteractionEnable: Boolean;
        MoreLines: Boolean;
        PrintAllSizes_G: Boolean;
        PrintFourthMatrixLine_G: Boolean;
        PrintItemPicture_G: Boolean;
        PrintLogo_G: Boolean;
        PrintMatrix_G: Boolean;
        PrintNonItemLineCaptions_G: Boolean;
        PrintSecondMatrixLine_G: Boolean;
        PrintThirdMatrixLine_G: Boolean;
        PrintUnitPrices_G: Boolean;
        ShowCorrectionLines: Boolean;
        ShowCustAddr: Boolean;
        ShowGroup: Boolean;
        ShowInternalInfo: Boolean;
        ShowLotSN: Boolean;
        ShowPrintLogo_G: Boolean;
        ShowTotal: Boolean;
        UseEpostLayout_G: Boolean;
        UseFooterPicture: Boolean;
        OldNo: Code[20];
        ReportNo_G: Code[20];
        TotalAmount_G: Decimal;
        TotalQty: Decimal;
        TotalQty_G: Decimal;
        CurrReportNo: Integer;
        NoOfCopies: Integer;
        NoOfLoops: Integer;
        OldRefNo: Integer;
        TrackingSpecCount: Integer;
        BankAccNoCaptionLbl: Label 'Account No.';
        BankNameCaptionLbl: Label 'Bank';
        BilltoAddressCaptionLbl: Label 'Bill-to Address';
        BillToCustomerNoLbl: Label 'Bill-to Customer No.';
        ColourLbl: Label 'Colour';
        CopyLbl: Label 'COPY';
        DescriptionCaptionLbl: Label 'Description';
        DescriptionLbl: Label 'Description';
        DocumentDateCaptionLbl: Label 'Document Date';
        EmailCaptionLbl: Label 'E-Mail';
        GiroNoCaptionLbl: Label 'Giro No.';
        HeaderDimensionsCaptionLbl: Label 'Header Dimensions';
        HomePageCaptionLbl: Label 'Home Page';
        ItemReferenceNoLbl: Label 'Item Reference No.';
        ItemTrackingAppendixCaptionLbl: Label 'Item Tracking - Appendix';
        LineDimensionsCaptionLbl: Label 'Line Dimensions';
        LotNoCaptionLbl: Label 'Lot No.';
        NoCaptionLbl: Label 'No.';
        NoLbl: Label 'No.';
        PageCaptionCapLbl: Label 'Page %1 of %2', Comment = '%1 %2';
        PhoneNoCaptionLbl: Label 'Phone No.';
        PriceLbl: Label 'Price';
        QuantityCaptionLbl: Label 'Quantity';
        QuantityLbl: Label 'Quantity';
        SalesShipmentLbl: Label 'Sales - Shipment %1', Comment = '%1';
        SellToCustomerNoLbl: Label 'Sell-to Customer No.';
        SerialNoCaptionLbl: Label 'Serial No.';
        ShipmentDateCaptionLbl: Label 'Shipment Date';
        ShipmentNoCaptionLbl: Label 'Shipment No.';
        SizeLbl: Label 'Size';
        SrLbl: Label 'SR';
        SuggRetailPriceLbl: Label 'Sugg. Retail Price';
        TotalLbl: Label 'Total';
        TotalQuantityLbl: Label 'Total Quantity';
        TotalValueLbl: Label 'Total Value';
        UomLbl: Label 'UOM';
        VATRegNoCaptionLbl: Label 'VAT Reg. No.';
        YourReferenceLbl: Label 'Your Reference';
        SalesPersonText: Text[20];
        CopyText: Text[30];
        CompanyAddr: array[8] of Text[50];
        CustAddr: array[8] of Text[50];
        FooterArray_G: array[4, 4] of Text[50];
        ItemReferenceNoCaption_G: Text[50];
        ShipToAddr: array[8] of Text[50];
        SizeFromComment_G: Text[50];
        SuggestedRetailPriceCaption_G: Text[50];
        TotalAmountCaption_G: Text[50];
        UnitPriceCaption_G: Text[50];
        OldDimText: Text[75];
        ReferenceText: Text[80];
        DimText: Text[120];

    /// <summary>
    /// InitLogInteraction.
    /// </summary>
    procedure InitLogInteraction()
    begin
        LogInteraction := SegManagement.FindInteractionTemplateCode(Enum::"Interaction Log Entry Document Type"::"Sales Shpt. Note") <> '';
    end;

    /// <summary>
    /// InitializeRequest.
    /// </summary>
    /// <param name="NewNoOfCopies">Integer.</param>
    /// <param name="NewShowInternalInfo">Boolean.</param>
    /// <param name="NewLogInteraction">Boolean.</param>
    /// <param name="NewShowCorrectionLines">Boolean.</param>
    /// <param name="NewShowLotSN">Boolean.</param>
    /// <param name="DisplayAsmInfoParam">Boolean.</param>
    procedure InitializeRequest(NewNoOfCopies: Integer; NewShowInternalInfo: Boolean; NewLogInteraction: Boolean; NewShowCorrectionLines: Boolean; NewShowLotSN: Boolean; DisplayAsmInfoParam: Boolean)
    begin
        NoOfCopies := NewNoOfCopies;
        ShowInternalInfo := NewShowInternalInfo;
        LogInteraction := NewLogInteraction;
        ShowCorrectionLines := NewShowCorrectionLines;
        ShowLotSN := NewShowLotSN;
        DisplayAssemblyInformation := DisplayAsmInfoParam;
    end;

    local procedure FormatAddressFields(var SalesShipmentHeader_PT: Record "Sales Shipment Header")
    begin
        FormatAddr.GetCompanyAddr(SalesShipmentHeader_PT."Responsibility Center", RespCenter, CompanyInfo, CompanyAddr);
        FormatAddr.SalesShptShipTo(ShipToAddr, "Sales Shipment Header");
        ShowCustAddr := FormatAddr.SalesShptBillTo(CustAddr, ShipToAddr, "Sales Shipment Header");

        //beterna LS 21.06.2018...
        if UseEpostLayout_G then
            CompressArray(ShipToAddr);
        //...beterna LS 21.06.2018
    end;

    local procedure FormatDocumentFields(SalesShipmentHeader_PT: Record "Sales Shipment Header")
    var
        BETFNDocumentFooterSetup: Record "BET FN Document Footer Setup";
        CurrSalesPersText: Text[50];
    begin
        FashionLayoutMgt_GC.SetSalesPerson(SalesPurchPerson, SalesShipmentHeader_PT."Salesperson Code", CurrSalesPersText);
        SalesPersonText := CopyStr(CurrSalesPersText, 1, maxstrlen(SalesPersonText));

        FashionLayoutMgt_GC.GetDocumentFooterAsArrayOrPicture(CurrReportNo, SalesShipmentHeader_PT."Language Code", SalesShipmentHeader_PT."Sell-to Country/Region Code", FooterArray_G, TempTenantMediaFooter_GTT);

        ReferenceText := FormatDocument.SetText(SalesShipmentHeader_PT."Your Reference" <> '', YourReferenceLbl);
        CopyText := CopyStr(FormatDocument.SetText(SalesShipmentHeader_PT."No. Printed" <> 0, CopyLbl), 1, MaxStrLen(CopyText));

        if FashionLayoutMgt_GC.GetDocumentFooterSetup(CurrReportNo, SalesShipmentHeader_PT."Language Code", SalesShipmentHeader_PT."Sell-to Country/Region Code", BETFNDocumentFooterSetup) then
            UseFooterPicture := BETFNDocumentFooterSetup.Type = BETFNDocumentFooterSetup.Type::Picture;
    end;

    /// <summary>
    /// GetUnitOfMeasureDescr.
    /// </summary>
    /// <param name="UOMCode">Code[10].</param>
    /// <returns>Return value of type Text[10].</returns>
    procedure GetUnitOfMeasureDescr(UOMCode: Code[10]): Text[10]
    var
        UnitOfMeasure: Record "Unit of Measure";
    begin
        if not UnitOfMeasure.Get(UOMCode) then
            exit(UOMCode);
        exit(CopyStr(UnitOfMeasure.Description, 1, 10));
    end;

    /// <summary>
    /// BlanksForIndent.
    /// </summary>
    /// <returns>Return value of type Text[10].</returns>
    procedure BlanksForIndent(): Text[10]
    begin
        exit(PadStr('', 2, ' '));
    end;
}

