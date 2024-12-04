/// <summary>
/// [fn-reports]
/// Modules: 
/// </summary>
report 5079401 "BET FN Sales Invoice Fashion"
{
    // FN TB 02.06.14.. : Bericht 206 kopiert und für Matrixdruck angepasst
    //                    in Funktion CollectAsmInformation neuen Parameter eingefügt, Aufrufe (nur dieser Bericht) angepasst
    // FN TB 13.06.14 an Änderungen von Betragsfeldern in Matrix Container angepasst
    // FN TB 12.08.14 Artikelbild wird jetzt aus Fashion-Dokumenten geholt
    // FN TB 11.12.14 neuer Filter auf Kommentarzeilen Invoice = true
    // FN TB 12.01.15 Zollinformationen
    // FN SF 28.03.15 Artikelnr. 2 anhand von Einrichtung
    // FN CLI 09.10.15 Ticket 547: RDLC-layout -> Absender einzeilig über Kundenadresse hinzugefügt
    // BEDAV SF 18.02.16 Adressfelder (Geeignete Größe-->Abschneiten von Buchstaben wie g etc. vermeiden)
    // BEDAV SF 17.03.16 Bei Vorauszahlung Preis/Menge nicht andrucken, da Sachkonto etc. (wichtig:Betrag)
    // BEDAV USC 17.06.16 Quellcode in Fkt. GenerateBufferFromShipment optimiert
    // 
    // BEDAV HW 12.09.16 Sales Invoice Header - OAfterGetRecord +CustAddr, Picture als MediaSet
    // 
    // FN CLI 27.06.17 Ticket #923: Fehlende Gesamtmenge Matrix ergänzt
    // FN CLI 15.03.18 Ticket #1066: Fieldcaptions durch Textkonstanten ersetzt
    // FN CLI 17.04.18 Ticket #791: Textkonstanten in DataItem SendHeaderFields verschoben, RDLC-Layout angepasst
    // 
    // beterna LS  07.06.2018 : Fußzeile eingefügt, Referenznr. andrucken wenn vorhanden, Anp. KOPIE-Kennzeichung, Layout Anpassungen
    // beterna LS  14.06.2018 : Gewicht aus dem Artikel füllen wenn in Sales Line leer, Layoutanpassungen
    // beterna LS  18.06.2018 : Layout Anpassungen, Zolltinfo-Zusammenfassungstabelle (für Zeilen), Code-Kapselung
    // beterna LS  19.06.2018 : Korrektur Zollinfo-Tabelle (Zeilen)
    // beterna LS  25.06.2018 : Bugfix - Zolltabelle bei Stapeldruck mit Matrix
    // beterna ROP 29.06.2018 #1139, Ländergrößen
    // beterna CLI 05.11.2018 #1087 PrintSize
    // beterna CLI 24.05.19 Upgrade BC140RTM: - Variablen auf neue Objekt-IDs gesetzt
    // beterna CLI 02.10.19 Entfernung OPP-Modul, Globale Variablen (OPPDisc2_G..OPPDisc5_G) angelegt, Dataset angepasst, Code auskommentiert

    ApplicationArea = All;
    UsageCategory = None;
    DefaultLayout = RDLC;
    RDLCLayout = 'layout/SalesInvoiceFN.rdlc';
    EnableHyperlinks = true;
    Caption = 'Sales - Invoice';
    Permissions = tabledata "Sales Shipment Buffer" = rimd;
    PreviewMode = PrintLayout;

    dataset
    {
        dataitem("Sales Invoice Header"; "Sales Invoice Header")
        {
            DataItemTableView = sorting("No.");
            RequestFilterFields = "No.", "Sell-to Customer No.", "No. Printed";
            RequestFilterHeading = 'Posted Sales Invoice';
            column(No_SalesInvHdr; "No.")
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
                    column(DocumentCaption; StrSubstNo(DocumentCaption(), CopyText))
                    {
                    }
                    column(CustAddr1; CustAddr[1])
                    {
                    }
                    column(CompanyAddr1; CompanyAddr[1])
                    {
                    }
                    column(CustAddr2; CustAddr[2])
                    {
                    }
                    column(CompanyAddr2; CompanyAddr[2])
                    {
                    }
                    column(CustAddr3; CustAddr[3])
                    {
                    }
                    column(CompanyAddr3; CompanyAddr[3])
                    {
                    }
                    column(CustAddr4; CustAddr[4])
                    {
                    }
                    column(CompanyAddr4; CompanyAddr[4])
                    {
                    }
                    column(CustAddr5; CustAddr[5])
                    {
                    }
                    column(CompanyInfoPhoneNo; CompanyInfo."Phone No.")
                    {
                    }
                    column(CustAddr6; CustAddr[6])
                    {
                    }
                    column(CompanyInfoHomePage; CompanyInfo."Home Page")
                    {
                    }
                    column(CompanyInfoEMail; CompanyInfo."E-Mail")
                    {
                    }
                    column(CompanyInfoVATRegNo; CompanyInfo."VAT Registration No.")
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
                    column(PaymentTermsDescription; PaymentTerms.Description)
                    {
                    }
                    column(ShipmentMethodDescription; ShipmentMethod.Description)
                    {
                    }
                    column(BillToCustNo_SalesInvHdr; "Sales Invoice Header"."Bill-to Customer No.")
                    {
                    }
                    column(PostingDate_SalesInvHdr; Format("Sales Invoice Header"."Posting Date", 0, 4))
                    {
                    }
                    column(VATNoText; VATNoText)
                    {
                    }
                    column(VATRegNo_SalesInvHeader; "Sales Invoice Header"."VAT Registration No.")
                    {
                    }
                    column(DueDate_SalesInvHeader; Format("Sales Invoice Header"."Due Date", 0, 4))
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
                    column(YourReference_SalesInvHdr; "Sales Invoice Header"."Your Reference")
                    {
                    }
                    column(OrderNoText; OrderNoText)
                    {
                    }
                    column(OrderNo_SalesInvHeader; "Sales Invoice Header"."Order No.")
                    {
                    }
                    column(CustAddr7; CustAddr[7])
                    {
                    }
                    column(CustAddr8; CustAddr[8])
                    {
                    }
                    column(CompanyAddr5; CompanyAddr[5])
                    {
                    }
                    column(CompanyAddr6; CompanyAddr[6])
                    {
                    }
                    column(DocDate_SalesInvoiceHdr; Format("Sales Invoice Header"."Document Date", 0, 4))
                    {
                    }
                    column(PricesInclVATYesNo; Format("Sales Invoice Header"."Prices Including VAT"))
                    {
                    }
                    column(RemainingAmountText; RemainingAmountTxt)
                    {
                    }
                    column(PageCaption; PageCaptionCapLbl)
                    {
                    }
                    column(CompanyInfoRegNo; CompanyInfo."Registration No.")
                    {
                    }
                    column(PhoneNoCaption; PhoneNoCaptionLbl)
                    {
                    }
                    column(HomePageCaption; HomePageCaptionLbl)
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
                    column(BankAccountNoCaption; BankAccountNoCaptionLbl)
                    {
                    }
                    column(DueDateCaption; DueDateCaptionLbl)
                    {
                    }
                    column(InvoiceNoCaption; InvoiceNoCaptionLbl)
                    {
                    }
                    column(PostingDateCaption; PostingDateCaptionLbl)
                    {
                    }
                    column(RegNoCaption; RegNoCaptionLbl)
                    {
                    }
                    column(BillToCustNo_SalesInvHdrCaption; BillToCustNoLbl)
                    {
                    }
                    column(PricesInclVAT_SalesInvHdrCaption; PricesInclVatLbl)
                    {
                    }
                    column(EMailCaption; EMailCaptionLbl)
                    {
                    }
                    column(PaymentTermsCaption; PaymentTermsCaptionLbl)
                    {
                    }
                    column(ShipmentMethodCaption; ShipmentMethodCaptionLbl)
                    {
                    }
                    column(DocumentDateCaption; DocumentDateCaptionLbl)
                    {
                    }
                    column(DimensionsCaption; DimensionsCaptionLbl)
                    {
                    }
                    column(UnitPriceCaption; UnitPriceCaptionLbl)
                    {
                    }
                    column(DiscountCaption; DiscountCaptionLbl)
                    {
                    }
                    column(PostedShipmentDateCaption; PostedShipmentDateCaptionLbl)
                    {
                    }
                    column(SubtotalCaption; SubtotalCaptionLbl)
                    {
                    }
                    column(PaymentDiscVATCaption; PaymentDiscVATCaptionLbl)
                    {
                    }
                    column(Description_SalesInvLineCaption; DescriptionLbl)
                    {
                    }
                    column(No_SalesInvoiceLineCaption; NumberLbl)
                    {
                    }
                    column(UOM_SalesInvoiceLineCaption; UomLbl)
                    {
                    }
                    column(VATIdent_SalesInvLineCaption; VatIdentifierLbl)
                    {
                    }
                    column(InvDiscountAmountCaption; InvDiscountAmountCaptionLbl)
                    {
                    }
                    column(SizeRun_SalesInvoiceLine_Caption; SrLbl)
                    {
                    }
                    column(Size_SalesInvoiceLine_Caption; SizeLbl)
                    {
                    }
                    column(Colour_SalesInvoiceLine_Caption; ColourLbl)
                    {
                    }
                    column(ShipmentCaption; ShipmentCaptionLbl)
                    {
                    }
                    column(LineDimensionsCaption; LineDimensionsCaptionLbl)
                    {
                    }
                    column(MatrixLine_No_Caption; NumberLbl)
                    {
                    }
                    column(MatrixLine_Colour_Caption; ColourLbl)
                    {
                    }
                    column(MatrixLine_SizeRun_Caption; SrLbl)
                    {
                    }
                    column(MatrixLine_PostedShipmentDate_Caption; ShptDateLbl)
                    {
                    }
                    column(MatrixLine_UnitPrice_Caption; PriceLbl)
                    {
                    }
                    column(MatrixLine_LineDiscount_Caption; DiscLbl)
                    {
                    }
                    column(MatrixLine_LocationCode_Caption; LocLbl)
                    {
                    }
                    column(MatrixLine_Description_Caption; DescriptionLbl)
                    {
                    }
                    column(MatrixLine_UnitOfMeasure_Caption; UomLbl)
                    {
                    }
                    column(MatrixLine_Quantity_Caption; QtyLbl)
                    {
                    }
                    column(MatrixLine_Size_Caption; SizeLbl)
                    {
                    }
                    column(MatrixLine_Sum_Caption; SubtotalLbl)
                    {
                    }
                    column(MatrixLine_LineAmount_Caption; AmountLbl)
                    {
                    }
                    column(MatrixLine_SubtotalCaption; SubtotalCaptionLbl)
                    {
                    }
                    column(MatrixLine_InvDiscountAmountCaption; InvDiscountAmountCaptionLbl)
                    {
                    }
                    column(MatrixLine_TotalPaymentDiscountOnVAT; TotalPaymentDiscountOnVAT)
                    {
                        AutoFormatExpression = "Sales Invoice Header"."Currency Code";
                        AutoFormatType = 1;
                    }
                    column(MatrixLine_TariffNoCaption; ItemTarifNoLbl)
                    {
                    }
                    column(MatrixLine_NetWeightCaption; NetWeightLbl)
                    {
                    }
                    column(MatrixLine_CountryRegionOfOrigin_Caption; CountryOfOriginLbl)
                    {
                    }
                    column(MatrixLine_TotalQty_Caption; TotalQuantityLbl)
                    {
                    }
                    column(MatrixLine_ShipmentCaption; ShipmentCaptionLbl)
                    {
                    }
                    column(LineDimensions2Caption; LineDimensionsCaptionLbl)
                    {
                    }
                    column(SalesInvoiceLineMatrixEntry_ItemReferenceNo_Caption; ItemRefNoLbl)
                    {
                    }
                    column(VATAmntSpecificCaption; VATAmntSpecificCaptionLbl)
                    {
                    }
                    column(InvDiscBaseAmtCaption; InvDiscBaseAmtCaptionLbl)
                    {
                    }
                    column(LineAmountCaption; LineAmountCaptionLbl)
                    {
                    }
                    column(InvDiscountAmountCaption2; InvDiscountAmountCaptionLbl)
                    {
                    }
                    column(VATCaption; VATCaptionLbl)
                    {
                    }
                    column(VATBaseCaption; VATBaseCaptionLbl)
                    {
                    }
                    column(VATAmountCaption; VATAmountCaptionLbl)
                    {
                    }
                    column(VATIdentifierCaption; VATIdentifierCaptionLbl)
                    {
                    }
                    column(TotalCaption; TotalCaptionLbl)
                    {
                    }
                    column(VATClausesCaption; VATClausesLbl)
                    {
                    }
                    column(VATClauseVATIdentifierCaption; VATIdentifierCaptionLbl)
                    {
                    }
                    column(VATClauseVATAmtCaption; VATAmountCaptionLbl)
                    {
                    }
                    column(VATLCYCaption; VATCaptionLbl)
                    {
                    }
                    column(VATBaseLCYCaption; VATBaseCaptionLbl)
                    {
                    }
                    column(VATAmountLCYCaption; VATAmountCaptionLbl)
                    {
                    }
                    column(VATIdentifierLCYCaption; VATIdentifierCaptionLbl)
                    {
                    }
                    column(TotalLCYCaption; TotalCaptionLbl)
                    {
                    }
                    column(TariffNoLoop_TariffNoCaption; ItemTariffNoLbl)
                    {
                    }
                    column(TariffNoLoop_TariffDescriptionCaption; DescriptionLbl)
                    {
                    }
                    column(TariffNoLoop_CountryOfOriginCaption; CountryOfOriginLbl)
                    {
                    }
                    column(TariffNoLoop_NetWeightCaption; WeightLbl)
                    {
                    }
                    column(TariffNoLoop_QuantityCaption; QuantitiyLbl)
                    {
                    }
                    column(TariffNoLoop_AmountCaption; AmountLbl)
                    {
                    }
                    column(TariffNoLoop_TotalCaption; TotalCaptionLbl)
                    {
                    }
                    column(ShipToAddressCaption; ShipToAddressCaptionLbl)
                    {
                    }
                    column(SellToCustNo_SalesInvHdrCaption; SellToCustNoLbl)
                    {
                    }
                    column(ItemRefNo_Caption; ItemRefNoLbl)
                    {
                    }
                    column(Item_TariffNoCaption; ItemTariffNoLbl)
                    {
                    }
                    column(NetWeight_SalesInvoiceLineCaption; WeightLbl)
                    {
                    }
                    column(Quantity_SalesInvoiceLineCaption; QuantitiyLbl)
                    {
                    }
                    column(CountryRegionOfOrigin_Caption; CountryOfOriginLbl)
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
                    column(AmountCaption; AmountCaptionLbl)
                    {
                    }
                }
                dataitem(DimensionLoop1; "Integer")
                {
                    DataItemLinkReference = "Sales Invoice Header";
                    DataItemTableView = sorting(Number) where(Number = filter(1 ..));
                    column(DimText; DimText)
                    {
                    }
                    column(Number_Integer; Number)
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
                                DimText := StrSubstNo('%1 %2', DimSetEntry1."Dimension Code", DimSetEntry1."Dimension Value Code")
                            else
                                DimText :=
                                  CopyStr(StrSubstNo(
                                    '%1, %2 %3', DimText,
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
                    DataItemLinkReference = "Sales Invoice Header";
                    DataItemTableView = sorting("No.", "Document Line No.", "Line No.", "Document Type") where("Document Type" = const("Posted Invoice"), "Document Line No." = const(0), "BET FN Invoice" = const(true));
                    column(LineNo_SalesCommentLine; "Line No.")
                    {
                    }
                    column(Comment_SalesCommentLine; Comment)
                    {
                    }
                }
                dataitem("Sales Invoice Line"; "Sales Invoice Line")
                {
                    DataItemLink = "Document No." = field("No.");
                    DataItemLinkReference = "Sales Invoice Header";
                    DataItemTableView = sorting("Document No.", "Line No.");
                    column(LineAmt_SalesInvoiceLine; "Line Amount")
                    {
                        AutoFormatExpression = "Sales Invoice Line".GetCurrencyCode();
                        AutoFormatType = 1;
                    }
                    column(Description_SalesInvLine; Description)
                    {
                    }
                    column(No_SalesInvoiceLine; ReportNo_G)
                    {
                    }
                    column(Quantity_SalesInvoiceLine; Quantity)
                    {
                    }
                    column(UOM_SalesInvoiceLine; "Unit of Measure")
                    {
                    }
                    column(UnitPrice_SalesInvLine; "Unit Price")
                    {
                        AutoFormatExpression = "Sales Invoice Line".GetCurrencyCode();
                        AutoFormatType = 2;
                    }
                    column(LineDisc_SalesInvoiceLine; "Line Discount %")
                    {
                    }
                    column(VATIdent_SalesInvLine; "VAT Identifier")
                    {
                    }
                    column(PostedShipmentDate; Format(PostedShipmentDate))
                    {
                    }
                    column(SalesLineType; Format("Sales Invoice Line".Type))
                    {
                    }
                    column(InvDiscountAmount; -"Inv. Discount Amount")
                    {
                        AutoFormatExpression = "Sales Invoice Line".GetCurrencyCode();
                        AutoFormatType = 1;
                    }
                    column(TotalSubTotal; TotalSubTotal)
                    {
                        AutoFormatExpression = "Sales Invoice Header"."Currency Code";
                        AutoFormatType = 1;
                    }
                    column(TotalInvoiceDiscountAmt; TotalInvoiceDiscountAmt)
                    {
                        AutoFormatExpression = "Sales Invoice Header"."Currency Code";
                        AutoFormatType = 1;
                    }
                    column(TotalText; TotalText)
                    {
                    }
                    column(Amount_SalesInvoiceLine; Amount)
                    {
                        AutoFormatExpression = "Sales Invoice Line".GetCurrencyCode();
                        AutoFormatType = 1;
                    }
                    column(TotalAmount; TotalAmount)
                    {
                        AutoFormatExpression = "Sales Invoice Header"."Currency Code";
                        AutoFormatType = 1;
                    }
                    column(AmountIncludingVATAmount; "Amount Including VAT" - Amount)
                    {
                        AutoFormatExpression = "Sales Invoice Line".GetCurrencyCode();
                        AutoFormatType = 1;
                    }
                    column(AmtInclVAT_SalesInvLine; "Amount Including VAT")
                    {
                        AutoFormatExpression = "Sales Invoice Line".GetCurrencyCode();
                        AutoFormatType = 1;
                    }
                    column(VATAmtLineVATAmtText; TempVATAmountLine.VATAmountText())
                    {
                    }
                    column(TotalExclVATText; TotalExclVATText)
                    {
                    }
                    column(TotalInclVATText; TotalInclVATText)
                    {
                    }
                    column(TotalAmountInclVAT; TotalAmountInclVAT)
                    {
                        AutoFormatExpression = "Sales Invoice Header"."Currency Code";
                        AutoFormatType = 1;
                    }
                    column(TotalAmountVAT; TotalAmountVAT)
                    {
                        AutoFormatExpression = "Sales Invoice Header"."Currency Code";
                        AutoFormatType = 1;
                    }
                    column(VATBaseDisc_SalesInvHdr; "Sales Invoice Header"."VAT Base Discount %")
                    {
                        AutoFormatType = 1;
                    }
                    column(TotalPaymentDiscountOnVAT; TotalPaymentDiscountOnVAT)
                    {
                        AutoFormatType = 1;
                    }
                    column(LineNo_SalesInvoiceLine; "Line No.")
                    {
                    }
                    column(PricesInclVAT_SalesInvHdr; "Sales Invoice Header"."Prices Including VAT")
                    {
                    }
                    column(SizeRun_SalesInvoiceLine; "Sales Invoice Line"."BET FN Size Run" + MatrixMgt_GC.GetSizeRunExtensionTranslationByCountry("Sales Invoice Line"."BET FN Size Run", Customer_GT."Country/Region Code", PrintReferenceSize_G))
                    {
                    }
                    column(Size_SalesInvoiceLine; MatrixMgt_GC.GetSizeTranslationByCountry("Sales Invoice Line"."BET FN Size Run", "Sales Invoice Line"."BET FN Size", Customer_GT."Country/Region Code", PrintReferenceSize_G))
                    {
                    }
                    column(Colour_SalesInvoiceLine; "Sales Invoice Line"."BET FN Colour")
                    {
                    }
                    column(ColourDescription_SalesInvoiceLine; "Sales Invoice Line"."BET FN Colour Description")
                    {
                    }
                    column(Picture_Item; TempTenantMedia_GTT.Content)
                    {
                    }
                    column(Item_TariffNo; Item_GT."Tariff No.")
                    {
                    }
                    column(TariffNumber_Description; TariffNumber_GT.Description)
                    {
                    }
                    column(NetWeight_SalesInvoiceLine; "Net Weight")
                    {
                    }
                    column(CountryRegionOfOrigin_Code; Item_GT."Country/Region of Origin Code")
                    {
                    }
                    column(CountryRegionOfOrigin_Name; CountryRegionOfOrigin_GT.Name)
                    {
                    }
                    column(PrepaymentLine_SalesInvoiceLine; "Sales Invoice Line"."Prepayment Line")
                    {
                    }
                    column(ItemRefNo_SalesInvoiceLine; "Item Reference No.")
                    {
                    }
                    dataitem("Sales Shipment Buffer"; "Integer")
                    {
                        DataItemTableView = sorting(Number);
                        column(SalesShpBufferPostingDate; Format(TempSalesShipmentBuffer."Posting Date"))
                        {
                        }
                        column(SalesShpBufferQuantity; TempSalesShipmentBuffer.Quantity)
                        {
                            DecimalPlaces = 0 : 5;
                        }

                        trigger OnAfterGetRecord()
                        begin
                            if Number = 1 then
                                TempSalesShipmentBuffer.Find('-')
                            else
                                TempSalesShipmentBuffer.Next();
                        end;

                        trigger OnPreDataItem()
                        begin
                            TempSalesShipmentBuffer.SetRange("Document No.", "Sales Invoice Line"."Document No.");
                            TempSalesShipmentBuffer.SetRange("Line No.", "Sales Invoice Line"."Line No.");

                            SetRange(Number, 1, TempSalesShipmentBuffer.Count());
                        end;
                    }
                    dataitem(DimensionLoop2; "Integer")
                    {
                        DataItemTableView = sorting(Number) where(Number = filter(1 ..));
                        column(Number_DimensionLoop2; Number)
                        {
                        }
                        column(DimText_DimensionLoop2; DimText)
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
                                    DimText := StrSubstNo('%1 %2', DimSetEntry2."Dimension Code", DimSetEntry2."Dimension Value Code")
                                else
                                    DimText :=
                                      CopyStr(StrSubstNo(
                                        '%1, %2 %3', DimText,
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

                            DimSetEntry2.SetRange("Dimension Set ID", "Sales Invoice Line"."Dimension Set ID");
                        end;
                    }
                    dataitem(AsmLoop; "Integer")
                    {
                        DataItemTableView = sorting(Number);
                        column(TempPostedAsmLineUOMCode; GetUOMText(TempPostedAsmLine."Unit of Measure Code"))
                        {
                        }
                        column(TempPostedAsmLineQuantity; TempPostedAsmLine.Quantity)
                        {
                            DecimalPlaces = 0 : 5;
                        }
                        column(TempPostedAsmLineVariantCode; BlanksForIndent() + TempPostedAsmLine."Variant Code")
                        {
                        }
                        column(TempPostedAsmLineDesc; BlanksForIndent() + TempPostedAsmLine.Description)
                        {
                        }
                        column(TempPostedAsmLineNo; BlanksForIndent() + TempPostedAsmLine."No.")
                        {
                        }

                        trigger OnAfterGetRecord()
                        var
                            ItemTranslation: Record "Item Translation";
                        begin
                            if Number = 1 then
                                TempPostedAsmLine.FindSet()
                            else
                                TempPostedAsmLine.Next();

                            if ItemTranslation.Get(TempPostedAsmLine."No.",
                                 TempPostedAsmLine."Variant Code",
                                 "Sales Invoice Header"."Language Code")
                            then
                                TempPostedAsmLine.Description := ItemTranslation.Description;
                        end;

                        trigger OnPreDataItem()
                        begin
                            Clear(TempPostedAsmLine);
                            if not DisplayAssemblyInformation then
                                CurrReport.Break();
                            CollectAsmInformation("Sales Invoice Line");
                            Clear(TempPostedAsmLine);
                            SetRange(Number, 1, TempPostedAsmLine.Count());
                        end;
                    }
                    dataitem("Sales Comment Line 2"; "Sales Comment Line")
                    {
                        DataItemLink = "No." = field("Document No."), "Document Line No." = field("Line No.");
                        DataItemTableView = sorting("No.", "Document Line No.", "Line No.", "Document Type") where("Document Type" = const("Posted Invoice"), "BET FN Invoice" = const(true));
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
                        PostedShipmentDate := 0D;
                        if Quantity <> 0 then
                            PostedShipmentDate := FindPostedShipmentDate();

                        if (Type = Type::"G/L Account") and (not ShowInternalInfo) then
                            "No." := '';

                        TempVATAmountLine.Init();
                        TempVATAmountLine."VAT Identifier" := "VAT Identifier";
                        TempVATAmountLine."VAT Calculation Type" := "VAT Calculation Type";
                        TempVATAmountLine."Tax Group Code" := "Tax Group Code";
                        TempVATAmountLine."VAT %" := "VAT %";
                        TempVATAmountLine."VAT Base" := Amount;
                        TempVATAmountLine."Amount Including VAT" := "Amount Including VAT";
                        TempVATAmountLine."Line Amount" := "Line Amount";
                        if "Allow Invoice Disc." then
                            TempVATAmountLine."Inv. Disc. Base Amount" := "Line Amount";
                        TempVATAmountLine."Invoice Discount Amount" := "Inv. Discount Amount";
                        TempVATAmountLine."VAT Clause Code" := "VAT Clause Code";
                        TempVATAmountLine.InsertLine();

                        TotalSubTotal += "Line Amount";
                        TotalInvoiceDiscountAmt -= "Inv. Discount Amount";
                        TotalAmount += Amount;
                        TotalAmountVAT += "Amount Including VAT" - Amount;
                        TotalAmountInclVAT += "Amount Including VAT";
                        TotalPaymentDiscountOnVAT += -("Line Amount" - "Inv. Discount Amount" - "Amount Including VAT");

                        // FN TB 12.08.14 ...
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

                        // FN TB 02.06.14 ...
                        //beterna LS 18.06.2018...
                        ItemReferenceNoCaption_G := CopyStr(FormatDocument.SetText("Item Reference No." <> '', YourRefLbl), 1, MaxStrLen(ItemReferenceNoCaption_G));
                        //...beterna LS 18.06.2018 statt:
                        // if "Cross-Reference No." = '' then
                        //  Clear(CrossReferenceNoCaption_G)
                        // else
                        //  CrossReferenceNoCaption_G := Text5079211_G;

                        if not SizesAssigned_LT.Get("BET FN Size Run", "BET FN Size") then
                            Clear(SizesAssigned_LT);
                        if SizesAssigned_LT."Print Size" <> '' then
                            "BET FN Size" := SizesAssigned_LT."Print Size";
                        // ... FN TB 02.06.14

                        // FN TB 12.01.15 ...
                        if PrintTarifInfo_G and (Type = Type::Item) then begin
                            //beterna LS 19.06.2018...
                            TempTariffBufferInvoiceLine_GTT.Init();
                            TempTariffBufferInvoiceLine_GTT := "Sales Invoice Line";

                            //beterna LS 14.06.2018...
                            case true of
                                ("Net Weight" <> 0):
                                    TempTariffBufferInvoiceLine_GTT."Net Weight" := "Net Weight" * Quantity;
                                (Item_GT."Net Weight" <> 0):
                                    begin
                                        "Net Weight" := Item_GT."Net Weight";
                                        TempTariffBufferInvoiceLine_GTT."Net Weight" := "Net Weight" * Quantity;
                                    end;
                            end;
                            //...beterna LS 14.06.2018

                            if not TempTariffBufferInvoiceLine_GTT.Get("Document No.", "Line No.") then
                                TempTariffBufferInvoiceLine_GTT.Insert();
                            //...beterna LS 19.06.2018

                            if not TariffNumber_GT.Get(Item_GT."Tariff No.") then
                                Clear(TariffNumber_GT);
                            if not CountryRegionOfOrigin_GT.Get(Item_GT."Country/Region of Origin Code") then
                                Clear(CountryRegionOfOrigin_GT);
                        end else begin
                            Item_GT."Tariff No." := '';
                            Clear(TariffNumber_GT);
                            Clear(CountryRegionOfOrigin_GT);
                        end;
                        // ... FN TB 12.01.15

                        ReportNo_G := FashionLayoutMgt_GC.GetItemNo("Sales Invoice Line"."No.");//BEDAV SF 28.03.15
                    end;

                    trigger OnPreDataItem()
                    begin
                        // FN TB 02.06.14 ...
                        if PrintMatrix_G then
                            CurrReport.Break();
                        // ... FN TB 02.06.14
                        TempVATAmountLine.DeleteAll();
                        TempSalesShipmentBuffer.Reset();
                        TempSalesShipmentBuffer.DeleteAll();
                        FirstValueEntryNo := 0;

                        // FN TB 16.06.14 ... aus OnAfterGetRecord von CopyLoop verschoben
                        TotalSubTotal := 0;
                        TotalInvoiceDiscountAmt := 0;
                        TotalAmount := 0;
                        TotalAmountVAT := 0;
                        TotalAmountInclVAT := 0;
                        TotalPaymentDiscountOnVAT := 0;
                        // ... FN TB 16.06.14

                        MoreLines := Find('+');
                        while MoreLines and (Description = '') and ("No." = '') and (Quantity = 0) and (Amount = 0) do
                            MoreLines := Next(-1) <> 0;
                        if not MoreLines then
                            CurrReport.Break();
                        SetRange("Line No.", 0, "Line No.");
                    end;
                }
                dataitem(Line_TariffLoop; "Integer")
                {
                    DataItemTableView = sorting(Number);
                    column(TariffTable_Caption; TariffTableLbl)
                    {
                    }
                    column(Total_Caption; TotalCaptionLbl)
                    {
                    }
                    column(TariffNo_TariffLoop; Item_GT."Tariff No.")
                    {
                    }
                    column(Description_TariffLoop; TariffNumber_GT.Description)
                    {
                    }
                    column(NetWeightProd_TariffLoop; TempTariffBufferInvoiceLine_GTT."Net Weight")
                    {
                    }
                    column(CountryCode_TariffLoop; Item_GT."Country/Region of Origin Code")
                    {
                    }
                    column(CountryName_TariffLoop; CountryRegionOfOrigin_GT.Name)
                    {
                    }
                    column(LineAmt_TariffLoop; TempTariffBufferInvoiceLine_GTT."Line Amount")
                    {
                        AutoFormatExpression = "Sales Invoice Line".GetCurrencyCode();
                        AutoFormatType = 1;
                    }
                    column(Quantity_TariffLoop; TempTariffBufferInvoiceLine_GTT.Quantity)
                    {
                    }

                    trigger OnAfterGetRecord()
                    begin
                        if Number = 1 then
                            TempTariffBufferInvoiceLine_GTT.FindSet()
                        else
                            TempTariffBufferInvoiceLine_GTT.Next();

                        if not Item_GT.Get(TempTariffBufferInvoiceLine_GTT."No.") then
                            Clear(Item_GT);
                        if not TariffNumber_GT.Get(Item_GT."Tariff No.") then
                            Clear(TariffNumber_GT);
                        if not CountryRegionOfOrigin_GT.Get(Item_GT."Country/Region of Origin Code") then
                            Clear(CountryRegionOfOrigin_GT);
                    end;

                    trigger OnPreDataItem()
                    begin
                        if not PrintTarifInfo_G then
                            CurrReport.Break();

                        TempTariffBufferInvoiceLine_GTT.Reset();
                        SetRange(Number, 1, TempTariffBufferInvoiceLine_GTT.Count());
                    end;
                }
                dataitem("Payment Terms"; "Payment Terms")
                {
                    DataItemLink = Code = field("Payment Terms Code");
                    DataItemLinkReference = "Sales Invoice Header";
                    DataItemTableView = sorting(Code);
                    column(LCY_GLSetup; CurrencyCode_G)
                    {
                    }
                    column(DiscountCaption_PaymentTerms; DiscountLongCaptionLbl)
                    {
                    }
                    column(Discount_PaymentTerms; "Payment Terms"."Discount %")
                    {
                    }
                    column(PayDate1_PaymentTerms; PayDate1_G)
                    {
                    }
                    column(PayDate2_PaymentTerms; PayDate2_G)
                    {
                    }
                    column(PayDate3_PaymentTerms; PayDate3_G)
                    {
                    }
                    column(PayDate4_PaymentTerms; PayDate4_G)
                    {
                    }
                    column(PayDate5_PaymentTerms; PayDate5_G)
                    {
                    }
                    column(DueDate_PaymentTerms; DueDate_G)
                    {
                    }
                    column(Discount2_PaymentTerms; OPPDisc2_G)
                    {
                    }
                    column(Discount3_PaymentTerms; OPPDisc3_G)
                    {
                    }
                    column(Discount4_PaymentTerms; OPPDisc4_G)
                    {
                    }
                    column(Discount5_PaymentTerms; OPPDisc5_G)
                    {
                    }
                    column(DueDateCalculation_PaymentTerms; "Payment Terms"."Due Date Calculation")
                    {
                    }
                    column(PaymentDate_Caption; PaymentDateLbl)
                    {
                    }
                    column(PayableAmount_Caption; PayableAmountLbl)
                    {
                    }
                    column(LastLine_PaymentTerms; LastLine_PaymentTerms_G)
                    {
                    }
                    column(TotalAmountInclVAT_PaymentTerms; TotalAmountInclVAT)
                    {
                        AutoFormatExpression = "Sales Invoice Header"."Currency Code";
                        AutoFormatType = 1;
                    }

                    trigger OnAfterGetRecord()
                    begin
                        //beterna LS 07.06.2018...
                        LastLine_PaymentTerms_G := 1;
                        //DueDate_G := CalcDate("Due Date Calculation", "Sales Invoice Header"."Document Date");
                        DueDate_G := "Sales Invoice Header"."Due Date";


                        if (TotalAmountInclVAT <> 0) then begin
                            if ("Payment Terms"."Discount %" > 0) then begin
                                //PayDate1_G := CalcDate("Discount Date Calculation", "Sales Invoice Header"."Document Date");
                                PayDate1_G := "Sales Invoice Header"."Pmt. Discount Date";
                                LastLine_PaymentTerms_G += 1;
                                // beterna CLI 02.10.19...
                                //    if ("Payment Terms"."OPP Discount % 2" > 0) then begin
                                //      PayDate2_G := CALCDATE("OPP Discount Date Calc. 2","Sales Invoice Header"."Document Date");
                                //      LastLine_PaymentTerms_G += 1;
                                //
                                //      if ("Payment Terms"."OPP Discount % 3" > 0) then begin
                                //        PayDate3_G := CALCDATE("OPP Discount Date Calc. 3","Sales Invoice Header"."Document Date");
                                //        LastLine_PaymentTerms_G += 1;
                                //
                                //        if ("Payment Terms"."OPP Discount % 4" > 0) then begin
                                //          PayDate4_G := CALCDATE("OPP Discount Date Calc. 4","Sales Invoice Header"."Document Date");
                                //          LastLine_PaymentTerms_G += 1;
                                //
                                //          if ("Payment Terms"."OPP Discount % 5" > 0) then begin
                                //            PayDate5_G := CALCDATE("OPP Discount Date Calc. 5","Sales Invoice Header"."Document Date");
                                //            LastLine_PaymentTerms_G += 1;
                                //          end;
                                //        end;
                                //      end;
                                //    end;
                                // ...beterna CLI 02.10.19
                            end;
                        end else
                            "Payment Terms"."Discount %" := 0;
                        // beterna CLI 02.10.19...
                        //  "Payment Terms"."OPP Discount % 2" := 0;
                        //  "Payment Terms"."OPP Discount % 3" := 0;
                        //  "Payment Terms"."OPP Discount % 4" := 0;
                        //  "Payment Terms"."OPP Discount % 5" := 0;
                        // ...beterna CLI 02.10.19
                        //...beterna LS 07.06.2018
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
                    column(MatrixLine_No; ReportNo_G)
                    {
                    }
                    column(MatrixLine_Colour; TempPrintMatrixContainer_GTT.Colour)
                    {
                    }
                    column(MatrixLine_ColourDescription; TempPrintMatrixContainer_GTT."Colour Description")
                    {
                    }
                    column(MatrixLine_SizeRun; TempPrintMatrixContainer_GTT."Size Run" + MatrixMgt_GC.GetSizeRunExtensionTranslationByCountry(TempPrintMatrixContainer_GTT."Size Run", Customer_GT."Country/Region Code", PrintReferenceSize_G))
                    {
                    }
                    column(MatrixLine_PostedShipmentDate; Format(PostedShipmentDate))
                    {
                    }
                    column(MatrixLine_UnitPrice; TempPrintMatrixContainer_GTT.Price)
                    {
                    }
                    column(MatrixLine_LineDiscount; TempPrintMatrixContainer_GTT."Line Discount %")
                    {
                    }
                    column(MatrixLine_LocationCode; TempPrintMatrixContainer_GTT."Location Code")
                    {
                    }
                    column(MatrixLine_Description; TempPrintMatrixContainer_GTT.Description)
                    {
                    }
                    column(MatrixLine_UnitOfMeasure; TempPrintMatrixContainer_GTT."Unit of Measure")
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
                    column(MatrixLine_Sum; TempPrintMatrixContainer_GTT.Sum)
                    {
                    }
                    column(MatrixLine_Item_Picture; TempTenantMedia_GTT.Content)
                    {
                    }
                    column(MatrixLine_LineAmount; TempPrintMatrixContainer_GTT."Line Amount")
                    {
                        AutoFormatExpression = "Sales Invoice Header"."Currency Code";
                        AutoFormatType = 1;
                    }
                    column(PrintNonItemLineCaptions; PrintNonItemLineCaptions_G)
                    {
                    }
                    column(PrintNonItemDiscountCaption; PrintNonItemDiscountCaption_G)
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
                    column(MatrixLine_TotalSubTotal; TotalSubTotal)
                    {
                        AutoFormatExpression = "Sales Invoice Header"."Currency Code";
                        AutoFormatType = 1;
                    }
                    column(MatrixLine_TotalInvoiceDiscountAmt; TotalInvoiceDiscountAmt)
                    {
                        AutoFormatExpression = "Sales Invoice Header"."Currency Code";
                        AutoFormatType = 1;
                    }
                    column(MatrixLine_TotalText; TotalText)
                    {
                    }
                    column(MatrixLine_TotalExclVATText; TotalExclVATText)
                    {
                    }
                    column(MatrixLine_TotalAmount; TotalAmount)
                    {
                        AutoFormatExpression = "Sales Invoice Header"."Currency Code";
                        AutoFormatType = 1;
                    }
                    column(MatrixLine_VATAmtLineVATAmtText; TempVATAmountLine.VATAmountText())
                    {
                    }
                    column(MatrixLine_TotalAmountVAT; TotalAmountVAT)
                    {
                        AutoFormatExpression = "Sales Invoice Header"."Currency Code";
                        AutoFormatType = 1;
                    }
                    column(MatrixLine_TotalInclVATText; TotalInclVATText)
                    {
                    }
                    column(MatrixLine_TotalAmountInclVAT; TotalAmountInclVAT)
                    {
                        AutoFormatExpression = "Sales Invoice Header"."Currency Code";
                        AutoFormatType = 1;
                    }
                    column(MatrixLine_PaymentDiscVATCaption; PaymentDiscVATCaptionLbl)
                    {
                    }
                    column(MatrixLine_PricesInclVAT_SalesInvoiceHeader; "Sales Invoice Header"."Prices Including VAT")
                    {
                    }
                    column(MatrixLine_CurrencyCode; CurrencyCode_G)
                    {
                    }
                    column(MatrixLine_TariffNo; Item_GT."Tariff No.")
                    {
                    }
                    column(MatrixLine_TariffNumber_Description; TariffNumber_GT.Description)
                    {
                    }
                    column(MatrixLine_NetWeight; Item_GT."Net Weight")
                    {
                    }
                    column(MatrixLine_CountryRegionOfOrigin_Code; Item_GT."Country/Region of Origin Code")
                    {
                    }
                    column(MatrixLine_CountryRegionOfOrigin_Name; CountryRegionOfOrigin_GT.Name)
                    {
                    }
                    column(MatrixLine_TotalQty; TotalQty_G)
                    {
                        DecimalPlaces = 0 : 2;
                    }
                    column(Matrix_PrintTariffInfo; PrintTarifInfo_G)
                    {
                    }
                    dataitem("Print Matrix Entry Loop"; "Integer")
                    {
                        DataItemTableView = sorting(Number);
                        PrintOnlyIfDetail = true;
                        column(MatrixLine_Size_SalesInvoiceLine; SalesInvoiceLine_GT."BET FN Size")
                        {
                        }
                        dataitem("Sales Shipment Buffer 2"; "Integer")
                        {
                            DataItemTableView = sorting(Number);
                            column(MatrixLine_SalesShpBufferPostingDate; Format(TempSalesShipmentBuffer."Posting Date"))
                            {
                            }
                            column(MatrixLine_SalesShpBufferQuantity; TempSalesShipmentBuffer.Quantity)
                            {
                                DecimalPlaces = 0 : 5;
                            }

                            trigger OnAfterGetRecord()
                            begin
                                if Number = 1 then
                                    TempSalesShipmentBuffer.Find('-')
                                else
                                    TempSalesShipmentBuffer.Next();
                            end;

                            trigger OnPreDataItem()
                            begin
                                TempSalesShipmentBuffer.SetRange("Document No.", SalesInvoiceLine_GT."Document No.");
                                TempSalesShipmentBuffer.SetRange("Line No.", SalesInvoiceLine_GT."Line No.");

                                SetRange(Number, 1, TempSalesShipmentBuffer.Count());
                            end;
                        }
                        dataitem(DimensionLoop3; "Integer")
                        {
                            DataItemTableView = sorting(Number) where(Number = filter(1 ..));
                            column(Number_DimensionLoop3; Number)
                            {
                            }
                            column(DimText_DimensionLoop3; DimText)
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
                                        DimText := StrSubstNo('%1 %2', DimSetEntry2."Dimension Code", DimSetEntry2."Dimension Value Code")
                                    else
                                        DimText :=
                                          CopyStr(StrSubstNo(
                                            '%1, %2 %3', DimText,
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

                                DimSetEntry2.SetRange("Dimension Set ID", SalesInvoiceLine_GT."Dimension Set ID");
                            end;
                        }
                        dataitem(AsmLoop2; "Integer")
                        {
                            DataItemTableView = sorting(Number);
                            column(MatrixLine_TempPostedAsmLineUOMCode; GetUOMText(TempPostedAsmLine."Unit of Measure Code"))
                            {
                            }
                            column(MatrixLine_TempPostedAsmLineQuantity; TempPostedAsmLine.Quantity)
                            {
                                DecimalPlaces = 0 : 5;
                            }
                            column(MatrixLine_TempPostedAsmLineVariantCode; BlanksForIndent() + TempPostedAsmLine."Variant Code")
                            {
                            }
                            column(MatrixLine_TempPostedAsmLineDesc; BlanksForIndent() + TempPostedAsmLine.Description)
                            {
                            }
                            column(MatrixLine_TempPostedAsmLineNo; BlanksForIndent() + TempPostedAsmLine."No.")
                            {
                            }

                            trigger OnAfterGetRecord()
                            var
                                ItemTranslation: Record "Item Translation";
                            begin
                                if Number = 1 then
                                    TempPostedAsmLine.FindSet()
                                else
                                    TempPostedAsmLine.Next();

                                if ItemTranslation.Get(TempPostedAsmLine."No.",
                                     TempPostedAsmLine."Variant Code",
                                     "Sales Invoice Header"."Language Code")
                                then
                                    TempPostedAsmLine.Description := ItemTranslation.Description;
                            end;

                            trigger OnPreDataItem()
                            begin
                                Clear(TempPostedAsmLine);
                                if not DisplayAssemblyInformation then
                                    CurrReport.Break();
                                CollectAsmInformation(SalesInvoiceLine_GT);
                                Clear(TempPostedAsmLine);
                                SetRange(Number, 1, TempPostedAsmLine.Count());
                            end;
                        }
                        dataitem("Sales Comment Line 3"; "Sales Comment Line")
                        {
                            DataItemTableView = sorting("No.", "Document Line No.", "Line No.", "Document Type");
                            column(SizeFromComment; SizeFromComment_G)
                            {
                            }
                            column(Comment_SalesCommentLine3; Comment)
                            {
                            }

                            trigger OnAfterGetRecord()
                            begin
                                if FirstComment_G then begin
                                    SizeFromComment_G := StrSubstNo('%1 %2', SizeLbl, SalesInvoiceLine_GT."BET FN Size");
                                    FirstComment_G := false;
                                end else
                                    Clear(SizeFromComment_G);
                            end;

                            trigger OnPreDataItem()
                            begin
                                SetRange("Document Type", "Document Type"::"Posted Invoice");
                                SetRange("No.", SalesInvoiceLine_GT."Document No.");
                                SetRange("Document Line No.", SalesInvoiceLine_GT."Line No.");
                                SetRange("BET FN Invoice", true);

                                FirstComment_G := true;
                            end;
                        }

                        trigger OnAfterGetRecord()
                        begin
                            if Number = 1 then
                                TempPrintMatrixContainerEntry_GTT.FindSet()
                            else
                                TempPrintMatrixContainerEntry_GTT.Next();

                            SalesInvoiceLine_GT.Get(TempPrintMatrixContainerEntry_GTT."Document No.", TempPrintMatrixContainerEntry_GTT."Document Line No.");
                        end;

                        trigger OnPreDataItem()
                        begin
                            TempPrintMatrixContainerEntry_GTT.SetRange("Entry No.", TempPrintMatrixContainer_GTT."Entry No.");

                            SetRange(Number, 1, TempPrintMatrixContainerEntry_GTT.Count());
                        end;
                    }
                    dataitem("Print Matrix Reference Loop"; "Integer")
                    {
                        DataItemTableView = sorting(Number);
                        column(SalesInvoiceLineMatrixEntry_Size; SalesInvoiceLine_GT."BET FN Size")
                        {
                        }
                        column(SalesInvoiceLineMatrixEntry_ItemReferenceNo; SalesInvoiceLine_GT."Item Reference No.")
                        {
                        }

                        trigger OnAfterGetRecord()
                        var
                            SizesAssigned_LT: Record "BET FN Sizes Assigned";
                        begin
                            // FN TB 16.06.14 ...
                            if Number = 1 then
                                TempPrintMatrixContainerEntry_GTT.FindSet()
                            else
                                TempPrintMatrixContainerEntry_GTT.Next();

                            SalesInvoiceLine_GT.Get(TempPrintMatrixContainerEntry_GTT."Document No.", TempPrintMatrixContainerEntry_GTT."Document Line No.");

                            if SalesInvoiceLine_GT."Item Reference No." = '' then
                                CurrReport.Skip();

                            if not SizesAssigned_LT.Get(SalesInvoiceLine_GT."BET FN Size Run", SalesInvoiceLine_GT."BET FN Size") then
                                Clear(SizesAssigned_LT);
                            if SizesAssigned_LT."Print Size" <> '' then
                                SalesInvoiceLine_GT."BET FN Size" := SizesAssigned_LT."Print Size";
                            // ... FN TB 16.06.14
                        end;

                        trigger OnPreDataItem()
                        begin
                            // FN TB 16.06.14 ...
                            TempPrintMatrixContainerEntry_GTT.SetRange("Entry No.", TempPrintMatrixContainer_GTT."Entry No.");

                            SetRange(Number, 1, TempPrintMatrixContainerEntry_GTT.Count());
                            // ... FN TB 16.06.14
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
                        // FN TB 10.06.14 ...
                        if Number = 1 then begin
                            TempPrintMatrixContainer_GTT.FindSet();
                            PrintNonItemLineCaptions_G := not (TempPrintMatrixContainer_GTT.Type in [TempPrintMatrixContainer_GTT.Type::Item, TempPrintMatrixContainer_GTT.Type::" "]);
                        end else begin // Nichtartikelzeilen-Überschriften drucken, wenn nach einer Artikelzeile eine Nichtartikelzeile kommt
                            LastLineWasItemLine_L := TempPrintMatrixContainer_GTT.Type in [TempPrintMatrixContainer_GTT.Type::Item, TempPrintMatrixContainer_GTT.Type::" "];
                            TempPrintMatrixContainer_GTT.Next();
                            PrintNonItemLineCaptions_G := LastLineWasItemLine_L and not (TempPrintMatrixContainer_GTT.Type in [TempPrintMatrixContainer_GTT.Type::Item, TempPrintMatrixContainer_GTT.Type::" "]);
                        end;

                        if TempPrintMatrixContainer_GTT.Sum <> 0 then
                            PostedShipmentDate := FindPostedShipmentDateForMatrixLine(TempPrintMatrixContainer_GTT, TempPrintMatrixContainerEntry_GTT);

                        // FN TB 12.08.14 ...
                        Clear(Item_GT);
                        Clear(TempBlob_GC);
                        TempTenantMedia_GTT.Reset();
                        TempTenantMedia_GTT.DeleteAll();
                        if TempPrintMatrixContainer_GTT.Type = TempPrintMatrixContainer_GTT.Type::Item then begin
                            if Item_GT.Get(TempPrintMatrixContainer_GTT."No.") then
                                if PrintItemPicture_G then begin
                                    RecRef_LTR.GetTable(Item_GT);
                                    if FashionDocumentMgt_LC.GetPictureForRecord(TempBlob_GC, RecRef_LTR) then begin
                                        TempBlob_GC.CreateInStream(InStream_L);
                                        TempTenantMedia_GTT.Content.CreateOutStream(OutStream_L);
                                        CopyStream(OutStream_L, InStream_L);
                                    end;
                                end;
                        end else
                            PrintNonItemDiscountCaption_G := PrintNonItemDiscountCaption_G or (TempPrintMatrixContainer_GTT."Line Discount %" <> 0);
                        // ... FN TB 12.08.14

                        if (TempPrintMatrixContainer_GTT.Type = TempPrintMatrixContainer_GTT.Type::"G/L Account") and (not ShowInternalInfo) then
                            TempPrintMatrixContainer_GTT."No." := '';

                        TempPrintMatrixContainer_GTT.TranslateSizes(TempPrintMatrixContainer_GTT, "Sales Invoice Header"."Language Code");

                        PrintSecondMatrixLine_G := (TempPrintMatrixContainer_GTT."Size 13" <> ''); // 12 Größen in einer Zeile
                        PrintThirdMatrixLine_G := (TempPrintMatrixContainer_GTT."Size 25" <> '');   // FN ROP 20.06.18
                        PrintFourthMatrixLine_G := (TempPrintMatrixContainer_GTT."Size 37" <> '');  // FN ROP 20.06.18

                        // Summen werden in Funktion CalcVATAmountLines gebildet. Aufruf im Header
                        // ... FN TB 10.06.14

                        // FN TB 12.01.15 ...
                        if PrintTarifInfo_G and (TempPrintMatrixContainer_GTT.Type = TempPrintMatrixContainer_GTT.Type::Item) then begin
                            if not TariffNumber_GT.Get(Item_GT."Tariff No.") then
                                Clear(TariffNumber_GT);
                            if not CountryRegionOfOrigin_GT.Get(Item_GT."Country/Region of Origin Code") then
                                Clear(CountryRegionOfOrigin_GT);
                        end else begin
                            Clear(TariffNumber_GT);
                            Clear(CountryRegionOfOrigin_GT);
                        end;
                        // ... FN TB 12.01.15

                        ReportNo_G := FashionLayoutMgt_GC.GetItemNo(TempPrintMatrixContainer_GTT."No.");//BEDAV SF 28.03.15

                        TotalQty_G := TotalQty_G + TempPrintMatrixContainer_GTT.Sum; //FN CLI 27.06.17
                    end;

                    trigger OnPreDataItem()
                    begin
                        // FN TB 10.06.14 ...
                        if not PrintMatrix_G then
                            CurrReport.Break();

                        FirstValueEntryNo := 0;

                        TempPrintMatrixContainer_GTT.Reset();
                        SetRange(Number, 1, TempPrintMatrixContainer_GTT.Count());
                        // ... FN TB 10.06.14
                    end;
                }
                dataitem(VATCounter; "Integer")
                {
                    DataItemTableView = sorting(Number);
                    column(VATAmountLineVATBase; TempVATAmountLine."VAT Base")
                    {
                        AutoFormatExpression = "Sales Invoice Line".GetCurrencyCode();
                        AutoFormatType = 1;
                    }
                    column(VATAmountLineVATAmount; TempVATAmountLine."VAT Amount")
                    {
                        AutoFormatExpression = "Sales Invoice Header"."Currency Code";
                        AutoFormatType = 1;
                    }
                    column(VATAmountLineLineAmount; TempVATAmountLine."Line Amount")
                    {
                        AutoFormatExpression = "Sales Invoice Header"."Currency Code";
                        AutoFormatType = 1;
                    }
                    column(VATAmtLineInvDiscBaseAmt; TempVATAmountLine."Inv. Disc. Base Amount")
                    {
                        AutoFormatExpression = "Sales Invoice Header"."Currency Code";
                        AutoFormatType = 1;
                    }
                    column(VATAmtLineInvDiscountAmt; TempVATAmountLine."Invoice Discount Amount")
                    {
                        AutoFormatExpression = "Sales Invoice Header"."Currency Code";
                        AutoFormatType = 1;
                    }
                    column(VATAmountLineVAT; TempVATAmountLine."VAT %")
                    {
                        DecimalPlaces = 0 : 5;
                    }
                    column(VATAmtLineVATIdentifier; TempVATAmountLine."VAT Identifier")
                    {
                    }

                    trigger OnAfterGetRecord()
                    begin
                        TempVATAmountLine.GetLine(Number);
                    end;

                    trigger OnPreDataItem()
                    begin
                        SetRange(Number, 1, TempVATAmountLine.Count());
                    end;
                }
                dataitem(VATClauseEntryCounter; "Integer")
                {
                    DataItemTableView = sorting(Number);
                    column(VATClauseVATIdentifier; TempVATAmountLine."VAT Identifier")
                    {
                    }
                    column(VATClauseCode; TempVATAmountLine."VAT Clause Code")
                    {
                    }
                    column(VATClauseDescription; VATClause.Description)
                    {
                    }
                    column(VATClauseDescription2; VATClause."Description 2")
                    {
                    }
                    column(VATClauseAmount; TempVATAmountLine."VAT Amount")
                    {
                        AutoFormatExpression = "Sales Invoice Header"."Currency Code";
                        AutoFormatType = 1;
                    }

                    trigger OnAfterGetRecord()
                    begin
                        TempVATAmountLine.GetLine(Number);
                        if not VATClause.Get(TempVATAmountLine."VAT Clause Code") then
                            CurrReport.Skip();
                        VATClause.TranslateDescription("Sales Invoice Header"."Language Code");
                    end;

                    trigger OnPreDataItem()
                    begin
                        Clear(VATClause);
                        SetRange(Number, 1, TempVATAmountLine.Count());
                    end;
                }
                dataitem(VatCounterLCY; "Integer")
                {
                    DataItemTableView = sorting(Number);
                    column(VALSpecLCYHeader; VALSpecLCYHeader)
                    {
                    }
                    column(VALExchRate; VALExchRate)
                    {
                    }
                    column(VALVATBaseLCY; VALVATBaseLCY)
                    {
                        AutoFormatType = 1;
                    }
                    column(VALVATAmountLCY; VALVATAmountLCY)
                    {
                        AutoFormatType = 1;
                    }
                    column(VATAmountLineVAT_VatCounterLCY; TempVATAmountLine."VAT %")
                    {
                        DecimalPlaces = 0 : 5;
                    }
                    column(VATAmtLineVATIdentifier_VatCounterLCY; TempVATAmountLine."VAT Identifier")
                    {
                    }

                    trigger OnAfterGetRecord()
                    begin
                        TempVATAmountLine.GetLine(Number);
                        VALVATBaseLCY :=
                          TempVATAmountLine.GetBaseLCY(
                            "Sales Invoice Header"."Posting Date", "Sales Invoice Header"."Currency Code",
                            "Sales Invoice Header"."Currency Factor");
                        VALVATAmountLCY :=
                          TempVATAmountLine.GetAmountLCY(
                            "Sales Invoice Header"."Posting Date", "Sales Invoice Header"."Currency Code",
                            "Sales Invoice Header"."Currency Factor");
                    end;

                    trigger OnPreDataItem()
                    begin
                        if (not GLSetup."Print VAT specification in LCY") or
                           ("Sales Invoice Header"."Currency Code" = '')
                        then
                            CurrReport.Break();

                        SetRange(Number, 1, TempVATAmountLine.Count());

                        if GLSetup."LCY Code" = '' then
                            VALSpecLCYHeader := VatAmountSpecLbl + LocalCurrencyLbl
                        else
                            VALSpecLCYHeader := VatAmountSpecLbl + Format(GLSetup."LCY Code");

                        CurrExchRate.FindCurrency("Sales Invoice Header"."Posting Date", "Sales Invoice Header"."Currency Code", 1);
                        CalculatedExchRate := Round(1 / "Sales Invoice Header"."Currency Factor" * CurrExchRate."Exchange Rate Amount", 0.000001);
                        VALExchRate := StrSubstNo(ExchangeRateLbl, CalculatedExchRate, CurrExchRate."Exchange Rate Amount");
                    end;
                }
                dataitem(TariffNoLoop; "Integer")
                {
                    DataItemTableView = sorting(Number);
                    column(TariffLoopTable_Caption; TariffTableLbl)
                    {
                    }
                    column(TariffNoLoop_TariffNo; TariffNumber_GT."No.")
                    {
                    }
                    column(TariffNoLoop_TariffDescription; TariffNumber_GT.Description)
                    {
                    }
                    column(TariffNoLoop_CountryOfOriginCode; CountryRegionOfOrigin_GT.Code)
                    {
                    }
                    column(TariffNoLoop_CountryOfOriginDescription; CountryRegionOfOrigin_GT.Name)
                    {
                    }
                    column(TariffNoLoop_NetWeight; TempTariffNoBuffer_GTT."Quantity 2")
                    {
                        DecimalPlaces = 0 : 5;
                    }
                    column(TariffNoLoop_Quantity; Quantity_G)
                    {
                        DecimalPlaces = 0 : 5;
                    }
                    column(TariffNoLoop_Amount; TempTariffNoBuffer_GTT."Line Discount %")
                    {
                        AutoFormatExpression = "Sales Invoice Header"."Currency Code";
                        AutoFormatType = 1;
                    }

                    trigger OnAfterGetRecord()
                    begin
                        // FN TB 12.01.15 ...
                        if Number = 1 then
                            TempTariffNoBuffer_GTT.FindSet()
                        else
                            TempTariffNoBuffer_GTT.Next();

                        if not TariffNumber_GT.Get(TempTariffNoBuffer_GTT."No.") then
                            Clear(TariffNumber_GT);
                        if not CountryRegionOfOrigin_GT.Get(TempTariffNoBuffer_GTT.Colour) then
                            Clear(CountryRegionOfOrigin_GT);

                        Quantity_G := TempTariffNoBuffer_GTT.Price; // damit das AutoFormat raus ist
                        // ... FN TB 12.01.15
                    end;

                    trigger OnPreDataItem()
                    begin
                        if not PrintTarifInfo_G then
                            CurrReport.Break();

                        TempTariffNoBuffer_GTT.Reset();
                        SetRange(Number, 1, TempTariffNoBuffer_GTT.Count());
                    end;
                }
                dataitem(Total; "Integer")
                {
                    DataItemTableView = sorting(Number) where(Number = const(1));
                }
                dataitem(Total2; "Integer")
                {
                    DataItemTableView = sorting(Number) where(Number = const(1));
                    column(BillToCustNo_SalesInvHdr2; "Sales Invoice Header"."Bill-to Customer No.")
                    {
                    }
                    column(SellToCustNo_SalesInvHdr; "Sales Invoice Header"."Sell-to Customer No.")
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

                    trigger OnPreDataItem()
                    begin
                        if not ShowShippingAddr then
                            CurrReport.Break();
                    end;
                }

                trigger OnAfterGetRecord()
                begin
                    if Number > 1 then
                        CopyText := CopyLbl;

                    // FN TB 16.06.14: Total-Variablen auf 0 setzen in On PreData von Sales Invoice Line

                    TotalQty_G := 0;  //FN CLI 27.06.17
                end;

                trigger OnPostDataItem()
                begin
                    if not CurrReport.Preview() then
                        SalesInvCountPrinted.Run("Sales Invoice Header");
                end;

                trigger OnPreDataItem()
                begin
                    NoOfLoops := Abs(NoOfCopies) + Cust."Invoice Copies" + 1;
                    if NoOfLoops <= 0 then
                        NoOfLoops := 1;
                    //CopyText := ''; beterna LS 07.06.2018
                    SetRange(Number, 1, NoOfLoops);
                end;
            }

            trigger OnAfterGetRecord()
            var
                Language_LC: Codeunit Language;
            begin
                if not Cust.Get("Bill-to Customer No.") then
                    Clear(Cust);
                "Language Code" := Cust."Language Code";

                CurrReport.Language := Language_LC.GetLanguageIdOrDefault("Language Code");

                //beterna LS 18.06.2018...
                FormatAddressFields("Sales Invoice Header");
                FormatDocumentFields("Sales Invoice Header");
                //...beterna LS 18.06.2018 statt:
                // if RespCenter.Get("Responsibility Center") then begin
                //  FormatAddr.RespCenter(CompanyAddr,RespCenter);
                //  CompanyInfo."Phone No." := RespCenter."Phone No.";
                //  CompanyInfo."Fax No." := RespCenter."Fax No.";
                // end else
                //  FormatAddr.Company(CompanyAddr,CompanyInfo);

                DimSetEntry1.SetRange("Dimension Set ID", "Dimension Set ID");

                //beterna LS 18.06.2018
                // if "Order No." = '' then
                //  OrderNoText := ''
                // else
                //  //FN CLI 15.03.18 ...
                //  //statt:  OrderNoText := FIELDCAPTION("Order No.");
                //  OrderNoText := Text5079223_G;
                //  //... FN CLI 15.03.18
                //
                // if "Salesperson Code" = '' then begin
                //  SalesPurchPerson.Init();
                //  SalesPersonText := '';
                // end else begin
                //  SalesPurchPerson.Get("Salesperson Code");
                //  SalesPersonText := Text000;
                // end;
                //
                // if "Your Reference" = '' then
                //  ReferenceText := ''
                // else
                //  //FN CLI 15.03.18 ...
                //  //statt:  ReferenceText := FIELDCAPTION("Your Reference");
                //  ReferenceText := Text5079211_G;
                //  //... FN CLI 15.03.18
                //
                // if "VAT Registration No." = '' then
                //  VATNoText := ''
                // else
                //  //FN CLI 15.03.18 ...
                //  //statt:  VATNoText := FIELDCAPTION("VAT Registration No.");
                //  VATNoText := Text5079225_G;
                //  //... FN CLI 15.03.18
                //
                // if "Currency Code" = '' then begin
                //  GLSetup.TestField("LCY Code");
                //  TotalText := StrSubstNo(Text001,GLSetup."LCY Code");
                //  TotalInclVATText := StrSubstNo(Text002,GLSetup."LCY Code");
                //  TotalExclVATText := StrSubstNo(Text006,GLSetup."LCY Code");
                //  CurrencyCode_G := GLSetup."LCY Code"; // FN TB 02.06.14
                // end else begin
                //  TotalText := StrSubstNo(Text001,"Currency Code");
                //  TotalInclVATText := StrSubstNo(Text002,"Currency Code");
                //  TotalExclVATText := StrSubstNo(Text006,"Currency Code");
                //  CurrencyCode_G := "Currency Code"; // FN TB 02.06.14
                // end;
                //
                // FormatAddr.SalesInvBillTo(CustAddr,"Sales Invoice Header");
                // //beterna LS 13.06.2018...
                // if UseEpostLayout_G then
                //  COMPRESSARRAY(CustAddr);
                // //...beterna LS 13.06.2018
                //
                // if "Payment Terms Code" = '' then
                //  PaymentTerms.Init()
                // else begin
                //  PaymentTerms.Get("Payment Terms Code");
                //  PaymentTerms.TranslateDescription(PaymentTerms,"Language Code");
                // end;
                //
                // if "Shipment Method Code" = '' then
                //  ShipmentMethod.Init()
                // else begin
                //  ShipmentMethod.Get("Shipment Method Code");
                //  ShipmentMethod.TranslateDescription(ShipmentMethod,"Language Code");
                // end;
                //
                // FormatAddr.SalesInvShipTo(ShipToAddr,CustAddr,"Sales Invoice Header"); //BEDAV HW 09.09.16 +CustAddr
                // ShowShippingAddr := "Sell-to Customer No." <> "Bill-to Customer No.";
                // for i := 1 to ArrayLen(ShipToAddr) do
                //  if ShipToAddr[i] <> CustAddr[i] then
                //    ShowShippingAddr := true;

                if LogInteraction then
                    if not CurrReport.Preview() then
                        if "Bill-to Contact No." <> '' then
                            SegManagement.LogDocument(
                              4, "No.", 0, 0, Database::Contact, "Bill-to Contact No.", "Salesperson Code",
                              "Campaign No.", "Posting Description", '')
                        else
                            SegManagement.LogDocument(
                              4, "No.", 0, 0, Database::Customer, "Bill-to Customer No.", "Salesperson Code",
                              "Campaign No.", "Posting Description", '');

                //beterna LS 18.06.2018
                // FN TB 02.06.14 ...
                // if "External Document No." <> '' then
                //  ExternalDocumentNoCaption_G := Text5079209_G
                // else
                //  Clear(ExternalDocumentNoCaption_G);

                //beterna LS 25.06.2018...
                if PrintTarifInfo_G then begin
                    TempTariffNoBuffer_GTT.Reset();
                    TempTariffNoBuffer_GTT.DeleteAll();
                end;
                //...beterna LS 25.06.2018

                CalcFields("Amount Including VAT");
                RemainingAmount := GetRemainingAmount();
                if RemainingAmount = 0 then
                    RemainingAmountTxt := AlreadyPaidLbl
                else
                    if RemainingAmount <> "Amount Including VAT" then
                        RemainingAmountTxt := StrSubstNo(PartiallyPaidLbl, Format(RemainingAmount, 0, '<Precision,2><Standard Format,0>'))
                    else
                        RemainingAmountTxt := '';

                if PrintMatrix_G then begin
                    TempPrintMatrixContainer_GTT.Reset();
                    TempPrintMatrixContainer_GTT.DeleteAll();
                    TempPrintMatrixContainerEntry_GTT.Reset();
                    TempPrintMatrixContainerEntry_GTT.DeleteAll();
                    TempPrintMatrixContainer_GTT.FillPrintContainerFromT112("Sales Invoice Header", TempPrintMatrixContainer_GTT
                                                                            , TempPrintMatrixContainerEntry_GTT, TempTariffNoBuffer_GTT
                                                                            , PrintAllSizes_G
                                                                            , CompressSizes_G
                                                                            , PrintReferenceSize_G
                                                                            );  //beterna LS 14.06.2018
                    CalcVATAmountLines("Sales Invoice Header", TempVATAmountLine);
                end;
                // ... FN TB 02.06.14

                //beterna LS 18.06.2018
                // //beterna LS 07.06.2018...
                // FashionLayoutMgt_GC.GetFooterFromSalesInvoice(Report::"Sales - Invoice FN","Sales Invoice Header",FooterArray_G);
                //
                // if ("No. Printed" = 0) then
                //  CopyText := ''
                // else
                //  CopyText := Text003;
                //...beterna LS 07.06.2018

                //beterna LS 19.06.2018...
                if PrintTarifInfo_G then begin
                    TempTariffBufferInvoiceLine_GTT.Reset();
                    TempTariffBufferInvoiceLine_GTT.DeleteAll();
                end;
                //...beterna LS 19.06.2018

                Clear(Customer_GT);
                if Customer_GT.Get("Bill-to Customer No.") then;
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
                    field("No. Of Copies"; NoOfCopies)
                    {
                        ApplicationArea = All;
                        Caption = 'No. of Copies';
                        ToolTip = 'Specifies the number of copies.';
                    }
                    field("Show Internal Info"; ShowInternalInfo)
                    {
                        ApplicationArea = All;
                        Caption = 'Show Internal Information';
                        ToolTip = 'Specifies whether to show internal information.';

                        trigger OnValidate()
                        begin
                            //beterna LS 14.06.2018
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
                    field("Display Assembly Information"; DisplayAssemblyInformation)
                    {
                        ApplicationArea = All;
                        Caption = 'Show Assembly Components';
                        ToolTip = 'Specifies whether to show assembly components.';
                    }
                    field("Print Matrix"; PrintMatrix_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Print Matrix';
                        Enabled = not ShowInternalInfo;
                        ToolTip = 'Specifies whether to print the matrix.';

                        trigger OnValidate()
                        begin
                            if not PrintMatrix_G then begin
                                PrintAllSizes_G := false;
                                CompressSizes_G := false;//FN ROP 21.06.18
                            end;
                        end;
                    }
                    field("Print all Sizes"; PrintAllSizes_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Print All Sizes';
                        Enabled = PrintMatrix_G;
                        ToolTip = 'Specifies whether to print all sizes.';

                        trigger OnValidate()
                        begin
                            //FN ROP 21.06.18...
                            if PrintAllSizes_G then
                                CompressSizes_G := false;
                            // ...FN ROP 21.06.18
                        end;
                    }
                    field("Compress Sizes"; CompressSizes_G)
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
                    field("Print Reference Size"; PrintReferenceSize_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Print Reference Size';
                        ToolTip = 'Specifies whether to print the reference size.';
                    }
                    field("Print Item Picture"; PrintItemPicture_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Print Item Picture';
                        ToolTip = 'Specifies whether to print the item picture.';
                    }
                    field("Print Company Logo"; PrintCompanyLogo_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Print Company Logo';
                        Visible = ShowPrintCompanyLogo_G;
                        ToolTip = 'Specifies whether to print the company logo.';
                    }
                    field("Print Tariff Information"; PrintTarifInfo_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Print Tariff Information';
                        ToolTip = 'Specifies whether to print tariff information.';
                    }
                    field("Use Epost Layout"; UseEpostLayout_G)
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

            //beterna LS 14.06.2018
            if ShowInternalInfo then
                PrintMatrix_G := false;

            PrintReferenceSize_G := true;//FN ROP 29.06.18
        end;
    }

    labels
    {
    }

    trigger OnInitReport()
    begin
        GLSetup.Get();
        CompanyInfo.Get();
        SalesSetup.Get();

        // FN TB 02.06.14 ...
        FashionSetup_GT.Get();

        ShowPrintCompanyLogo_G := not (SalesSetup."Logo Position on Documents" = SalesSetup."Logo Position on Documents"::"No Logo");
        if not ShowPrintCompanyLogo_G then
            PrintCompanyLogo_G := false;
        // ... FN TB 02.06.14
        CompanyInfo.VerifyAndSetPaymentInfo();
    end;

    trigger OnPreReport()
    begin
        //beterna LS 18.06.2018...
        if PrintCompanyLogo_G then
            FashionLayoutMgt_GC.SetLogoPosition(SalesSetup."Logo Position on Documents",
                                                CompanyInfo3, CompanyInfo1, CompanyInfo2);
        //...beterna LS 18.06.2018 statt:
        // FN TB 02.06.14 ... aus OnInitReport verschoben
        // if PrintCompanyLogo_G then
        //  case SalesSetup."Logo Position on Documents" of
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
        //  end;
        // ... FN TB 02.06.14

        if not CurrReport.UseRequestPage() then
            InitLogInteraction();

        CurrReportNo := Report::"BET FN Sales Invoice Fashion";
    end;

    var
        FashionSetup_GT: Record "BET FN Fashion Setup";
        TempPrintMatrixContainerEntry_GTT: Record "BET FN Print Matrix Cntr Ent" temporary;
        TempPrintMatrixContainer_GTT: Record "BET FN Print Matrix Container" temporary;
        TempTariffNoBuffer_GTT: Record "BET FN Print Matrix Container" temporary;
        TempTenantMediaFooter_GTT: Record "Tenant Media" temporary;
        CompanyInfo: Record "Company Information";
        CompanyInfo1: Record "Company Information";
        CompanyInfo2: Record "Company Information";
        CompanyInfo3: Record "Company Information";
        CountryRegionOfOrigin_GT: Record "Country/Region";
        CurrExchRate: Record "Currency Exchange Rate";
        Cust: Record Customer;
        Customer_GT: Record Customer;
        DimSetEntry1: Record "Dimension Set Entry";
        DimSetEntry2: Record "Dimension Set Entry";
        GLSetup: Record "General Ledger Setup";
        Item_GT: Record Item;
        PaymentTerms: Record "Payment Terms";
        TempPostedAsmLine: Record "Posted Assembly Line" temporary;
        RespCenter: Record "Responsibility Center";
        SalesSetup: Record "Sales & Receivables Setup";
        SalesInvoiceLine_GT: Record "Sales Invoice Line";
        TempTariffBufferInvoiceLine_GTT: Record "Sales Invoice Line" temporary;
        SalesPurchPerson: Record "Salesperson/Purchaser";
        TempSalesShipmentBuffer: Record "Sales Shipment Buffer" temporary;
        ShipmentMethod: Record "Shipment Method";
        TariffNumber_GT: Record "Tariff Number";
        TempTenantMedia_GTT: Record "Tenant Media" temporary;
        TempVATAmountLine: Record "VAT Amount Line" temporary;
        VATClause: Record "VAT Clause";
        FashionLayoutMgt_GC: Codeunit "BET FN Fashion Layout Mgt";
        MatrixMgt_GC: Codeunit "BET FN Matrix Mgt";
        FormatAddr: Codeunit "Format Address";
        FormatDocument: Codeunit "Format Document";
        SalesInvCountPrinted: Codeunit "Sales Inv.-Printed";
        SegManagement: Codeunit SegManagement;
        TempBlob_GC: Codeunit "Temp Blob";
        CompressSizes_G: Boolean;
        Continue: Boolean;
        DisplayAssemblyInformation: Boolean;
        FirstComment_G: Boolean;
        LogInteraction: Boolean;
        LogInteractionEnable: Boolean;
        MoreLines: Boolean;
        PrintAllSizes_G: Boolean;
        PrintCompanyLogo_G: Boolean;
        PrintFourthMatrixLine_G: Boolean;
        PrintItemPicture_G: Boolean;
        PrintMatrix_G: Boolean;
        PrintNonItemDiscountCaption_G: Boolean;
        PrintNonItemLineCaptions_G: Boolean;
        PrintReferenceSize_G: Boolean;
        PrintSecondMatrixLine_G: Boolean;
        PrintTarifInfo_G: Boolean;
        PrintThirdMatrixLine_G: Boolean;
        ShowInternalInfo: Boolean;
        ShowPrintCompanyLogo_G: Boolean;
        ShowShippingAddr: Boolean;
        UseEpostLayout_G: Boolean;
        UseFooterPicture: Boolean;
        CurrencyCode_G: Code[10];
        ReportNo_G: Code[20];
        DueDate_G: Date;
        PayDate1_G: Date;
        PayDate2_G: Date;
        PayDate3_G: Date;
        PayDate4_G: Date;
        PayDate5_G: Date;
        PostedShipmentDate: Date;
        CalculatedExchRate: Decimal;
        OPPDisc2_G: Decimal;
        OPPDisc3_G: Decimal;
        OPPDisc4_G: Decimal;
        OPPDisc5_G: Decimal;
        Quantity_G: Decimal;
        RemainingAmount: Decimal;
        TotalAmount: Decimal;
        TotalAmountInclVAT: Decimal;
        TotalAmountVAT: Decimal;
        TotalInvoiceDiscountAmt: Decimal;
        TotalPaymentDiscountOnVAT: Decimal;
        TotalQty_G: Decimal;
        TotalSubTotal: Decimal;
        VALVATAmountLCY: Decimal;
        VALVATBaseLCY: Decimal;
        CurrReportNo: Integer;
        FirstValueEntryNo: Integer;
        LastLine_PaymentTerms_G: Integer;
        NextEntryNo: Integer;
        NoOfCopies: Integer;
        NoOfLoops: Integer;
        AlreadyPaidLbl: Label 'The invoice has been paid.';
        AmountCaptionLbl: Label 'Amount';
        AmountLbl: Label 'Amount';
        BankAccountNoCaptionLbl: Label 'Account No.';
        BankNameCaptionLbl: Label 'Bank';
        BillToCustNoLbl: Label 'Bill-to Customer No.';
        ColourLbl: Label 'Colour';
        CopyLbl: Label ' COPY';
        CountryOfOriginLbl: Label 'Country of Origin';
        DescriptionLbl: Label 'Description';
        DimensionsCaptionLbl: Label 'Header Dimensions';
        DiscLbl: Label 'Disc. %';
        DiscountCaptionLbl: Label 'Disc. %';
        DiscountLongCaptionLbl: Label 'Discount %';
        DocumentDateCaptionLbl: Label 'Document Date';
        DueDateCaptionLbl: Label 'Due Date';
        EMailCaptionLbl: Label 'E-Mail';
        ExchangeRateLbl: Label 'Exchange rate: %1/%2', Comment = '%1 %2';
        ExtDocNoLbl: Label 'Ext. Doc. No.';
        GiroNoCaptionLbl: Label 'Giro No.';
        HomePageCaptionLbl: Label 'Home Page';
        InvDiscBaseAmtCaptionLbl: Label 'Invoice Discount Base Amount';
        InvDiscountAmountCaptionLbl: Label 'Invoice Discount Amount';
        InvoiceNoCaptionLbl: Label 'Invoice No.';
        ItemRefNoLbl: Label 'Item Reference No.';
        ItemTariffNoLbl: Label 'Item Tariff No.';
        ItemTarifNoLbl: Label 'Item Tarif No.:';
        LineAmountCaptionLbl: Label 'Line Amount';
        LineDimensionsCaptionLbl: Label 'Line Dimensions';
        LocalCurrencyLbl: Label 'Local Currency';
        LocLbl: Label 'Loc';
        NetWeightLbl: Label 'Net Weight:';
        NumberLbl: Label 'No.';
        OrderNoLbl: Label 'Order No.';
        PageCaptionCapLbl: Label 'Page %1 of %2', Comment = '%1 %2';
        PartiallyPaidLbl: Label 'The invoice has been partially paid. The remaining amount is %1', Comment = '%1=an amount';
        PayableAmountLbl: Label 'Payable Amount';
        PaymentDateLbl: Label 'Payment Date';
        PaymentDiscVATCaptionLbl: Label 'Payment Discount on VAT';
        PaymentTermsCaptionLbl: Label 'Payment Terms';
        PhoneNoCaptionLbl: Label 'Phone No.';
        PostedShipmentDateCaptionLbl: Label 'Ship. Date';
        PostingDateCaptionLbl: Label 'Posting Date';
        PriceLbl: Label 'Price';
        PricesInclVatLbl: Label 'Prices Including VAT';
        QtyLbl: Label 'Qty';
        QuantitiyLbl: Label 'Quantity';
        RegNoCaptionLbl: Label 'Registration No.';
        SalesInvoiceLbl: Label 'Sales - Invoice%1', Comment = '%1';
        SalesPrepInvoiceLbl: Label 'Sales - Prepayment Invoice %1', Comment = '%1';
        SellToCustNoLbl: Label 'Sell-to Customer No.';
        ShipmentCaptionLbl: Label 'Shipment';
        ShipmentMethodCaptionLbl: Label 'Shipment Method';
        ShipToAddressCaptionLbl: Label 'Ship-to Address';
        ShptDateLbl: Label 'Shpt. Date';
        SizeLbl: Label 'Size';
        SrLbl: Label 'SR';
        SubtotalCaptionLbl: Label 'Subtotal';
        SubtotalLbl: Label 'Subtotal';
        TariffTableLbl: Label 'Summing up for Customs Clearance';
        TotalCaptionLbl: Label 'Total';
        TotalQuantityLbl: Label 'Total Quantity';
        UnitPriceCaptionLbl: Label 'Price';
        UomLbl: Label 'UOM';
        VATAmntSpecificCaptionLbl: Label 'VAT Amount Specification';
        VATAmountCaptionLbl: Label 'VAT Amount';
        VatAmountSpecLbl: Label 'VAT Amount Specification in ';
        VATBaseCaptionLbl: Label 'VAT Base';
        VATCaptionLbl: Label 'VAT %';
        VATClausesLbl: Label 'VAT Clause';
        VATIdentifierCaptionLbl: Label 'VAT Identifier';
        VatIdentifierLbl: Label 'VAT Identifier';
        VATRegNoCaptionLbl: Label 'VAT Registration No.';
        VatRegNoLbl: Label 'VAT Registration No.';
        WeightLbl: Label 'Weight';
        YourRefLbl: Label 'Your Reference';
        RemainingAmountTxt: Text;
        CopyText: Text[30];
        SalesPersonText: Text[30];
        CompanyAddr: array[8] of Text[50];
        CustAddr: array[8] of Text[50];
        ExternalDocumentNoCaption_G: Text[50];
        FooterArray_G: array[4, 4] of Text[50];
        ItemReferenceNoCaption_G: Text[50];
        ShipToAddr: array[8] of Text[50];
        SizeFromComment_G: Text[50];
        TotalExclVATText: Text[50];
        TotalInclVATText: Text[50];
        TotalText: Text[50];
        VALExchRate: Text[50];
        OldDimText: Text[75];
        OrderNoText: Text[80];
        ReferenceText: Text[80];
        VALSpecLCYHeader: Text[80];
        VATNoText: Text[80];
        DimText: Text[120];

    /// <summary>
    /// InitLogInteraction.
    /// </summary>
    procedure InitLogInteraction()
    begin
        LogInteraction := SegManagement.FindInteractionTemplateCode(Enum::"Interaction Log Entry Document Type"::"Sales Inv.") <> '';
    end;

    /// <summary>
    /// FindPostedShipmentDate.
    /// </summary>
    /// <returns>Return value of type Date.</returns>
    procedure FindPostedShipmentDate(): Date
    var
        TempSalesShipmentBuffer2: Record "Sales Shipment Buffer" temporary;
        SalesShipmentHeader: Record "Sales Shipment Header";
    begin
        NextEntryNo := 1;
        if "Sales Invoice Line"."Shipment No." <> '' then
            if SalesShipmentHeader.Get("Sales Invoice Line"."Shipment No.") then
                exit(SalesShipmentHeader."Posting Date");

        if "Sales Invoice Header"."Order No." = '' then
            exit("Sales Invoice Header"."Posting Date");

        case "Sales Invoice Line".Type of
            "Sales Invoice Line".Type::Item:
                GenerateBufferFromValueEntry("Sales Invoice Line");
            "Sales Invoice Line".Type::"G/L Account", "Sales Invoice Line".Type::Resource,
          "Sales Invoice Line".Type::"Charge (Item)", "Sales Invoice Line".Type::"Fixed Asset":
                GenerateBufferFromShipment("Sales Invoice Line");
            "Sales Invoice Line".Type::" ":
                exit(0D);
        end;

        TempSalesShipmentBuffer.Reset();
        TempSalesShipmentBuffer.SetRange("Document No.", "Sales Invoice Line"."Document No.");
        TempSalesShipmentBuffer.SetRange("Line No.", "Sales Invoice Line"."Line No.");
        if TempSalesShipmentBuffer.Find('-') then begin
            TempSalesShipmentBuffer2 := TempSalesShipmentBuffer;
            if TempSalesShipmentBuffer.Next() = 0 then begin
                TempSalesShipmentBuffer.Get(
                  TempSalesShipmentBuffer2."Document No.", TempSalesShipmentBuffer2."Line No.", TempSalesShipmentBuffer2."Entry No.");
                TempSalesShipmentBuffer.Delete();
                exit(TempSalesShipmentBuffer2."Posting Date");
            end;
            TempSalesShipmentBuffer.CalcSums(Quantity);
            if TempSalesShipmentBuffer.Quantity <> "Sales Invoice Line".Quantity then begin
                TempSalesShipmentBuffer.DeleteAll();
                exit("Sales Invoice Header"."Posting Date");
            end;
        end else
            exit("Sales Invoice Header"."Posting Date");
    end;

    /// <summary>
    /// GenerateBufferFromValueEntry.
    /// </summary>
    /// <param name="SalesInvoiceLine2">Record "Sales Invoice Line".</param>
    procedure GenerateBufferFromValueEntry(SalesInvoiceLine2: Record "Sales Invoice Line")
    var
        ItemLedgerEntry: Record "Item Ledger Entry";
        ValueEntry: Record "Value Entry";
        Quantity: Decimal;
        TotalQuantity: Decimal;
    begin
        TotalQuantity := SalesInvoiceLine2."Quantity (Base)";
        ValueEntry.SetCurrentKey("Document No.");
        ValueEntry.SetRange("Document No.", SalesInvoiceLine2."Document No.");
        ValueEntry.SetRange("Posting Date", "Sales Invoice Header"."Posting Date");
        ValueEntry.SetRange("Item Charge No.", '');
        ValueEntry.SetFilter("Entry No.", '%1..', FirstValueEntryNo);
        if ValueEntry.Find('-') then
            repeat
                if ItemLedgerEntry.Get(ValueEntry."Item Ledger Entry No.") then begin
                    if SalesInvoiceLine2."Qty. per Unit of Measure" <> 0 then
                        Quantity := ValueEntry."Invoiced Quantity" / SalesInvoiceLine2."Qty. per Unit of Measure"
                    else
                        Quantity := ValueEntry."Invoiced Quantity";
                    AddBufferEntry(
                      SalesInvoiceLine2,
                      -Quantity,
                      ItemLedgerEntry."Posting Date");
                    TotalQuantity := TotalQuantity + ValueEntry."Invoiced Quantity";
                end;
                FirstValueEntryNo := ValueEntry."Entry No." + 1;
            until (ValueEntry.Next() = 0) or (TotalQuantity = 0);
    end;

    /// <summary>
    /// GenerateBufferFromShipment.
    /// </summary>
    /// <param name="SalesInvoiceLine">Record "Sales Invoice Line".</param>
    procedure GenerateBufferFromShipment(SalesInvoiceLine: Record "Sales Invoice Line")
    var
        SalesInvoiceHeader: Record "Sales Invoice Header";
        SalesInvoiceLine2: Record "Sales Invoice Line";
        SalesShipmentHeader: Record "Sales Shipment Header";
        SalesShipmentLine: Record "Sales Shipment Line";
        Quantity: Decimal;
        TotalQuantity: Decimal;
    begin
        TotalQuantity := 0;

        SalesShipmentLine.SetCurrentKey("Order No.", "Order Line No.");
        SalesShipmentLine.SetRange("Order No.", "Sales Invoice Header"."Order No.");
        SalesShipmentLine.SetRange("Order Line No.", SalesInvoiceLine."Line No.");
        SalesShipmentLine.SetRange("Line No.", SalesInvoiceLine."Line No.");
        SalesShipmentLine.SetRange(Type, SalesInvoiceLine.Type);
        SalesShipmentLine.SetRange("No.", SalesInvoiceLine."No.");
        SalesShipmentLine.SetRange("Unit of Measure Code", SalesInvoiceLine."Unit of Measure Code");
        SalesShipmentLine.SetFilter(Quantity, '<>%1', 0);
        if not SalesShipmentLine.IsEmpty() then begin
            SalesInvoiceHeader.SetCurrentKey("Order No.");
            SalesInvoiceHeader.SetFilter("No.", '..%1', "Sales Invoice Header"."No.");
            SalesInvoiceHeader.SetRange("Order No.", "Sales Invoice Header"."Order No.");
            if SalesInvoiceHeader.Find('-') then
                repeat
                    SalesInvoiceLine2.SetRange("Document No.", SalesInvoiceHeader."No.");
                    SalesInvoiceLine2.SetRange("Line No.", SalesInvoiceLine."Line No.");
                    SalesInvoiceLine2.SetRange(Type, SalesInvoiceLine.Type);
                    SalesInvoiceLine2.SetRange("No.", SalesInvoiceLine."No.");
                    SalesInvoiceLine2.SetRange("Unit of Measure Code", SalesInvoiceLine."Unit of Measure Code");
                    if SalesInvoiceLine2.Find('-') then
                        repeat
                            TotalQuantity := TotalQuantity + SalesInvoiceLine2.Quantity;
                        until SalesInvoiceLine2.Next() = 0;
                until SalesInvoiceHeader.Next() = 0;

            if SalesShipmentLine.Find('-') then
                repeat
                    if "Sales Invoice Header"."Get Shipment Used" then
                        CorrectShipment(SalesShipmentLine);
                    if Abs(SalesShipmentLine.Quantity) <= Abs(TotalQuantity - SalesInvoiceLine.Quantity) then
                        TotalQuantity := TotalQuantity - SalesShipmentLine.Quantity
                    else begin
                        if Abs(SalesShipmentLine.Quantity) > Abs(TotalQuantity) then
                            SalesShipmentLine.Quantity := TotalQuantity;
                        Quantity :=
                          SalesShipmentLine.Quantity - (TotalQuantity - SalesInvoiceLine.Quantity);

                        TotalQuantity := TotalQuantity - SalesShipmentLine.Quantity;
                        SalesInvoiceLine.Quantity := SalesInvoiceLine.Quantity - Quantity;

                        if SalesShipmentHeader.Get(SalesShipmentLine."Document No.") then
                            AddBufferEntry(
                              SalesInvoiceLine,
                              Quantity,
                              SalesShipmentHeader."Posting Date");
                    end;
                until (SalesShipmentLine.Next() = 0) or (TotalQuantity = 0);
        end;
    end;

    /// <summary>
    /// CorrectShipment.
    /// </summary>
    /// <param name="SalesShipmentLine">VAR Record "Sales Shipment Line".</param>
    procedure CorrectShipment(var SalesShipmentLine: Record "Sales Shipment Line")
    var
        SalesInvoiceLine: Record "Sales Invoice Line";
    begin
        SalesInvoiceLine.SetCurrentKey("Shipment No.", "Shipment Line No.");
        SalesInvoiceLine.SetRange("Shipment No.", SalesShipmentLine."Document No.");
        SalesInvoiceLine.SetRange("Shipment Line No.", SalesShipmentLine."Line No.");
        if SalesInvoiceLine.Find('-') then
            repeat
                SalesShipmentLine.Quantity := SalesShipmentLine.Quantity - SalesInvoiceLine.Quantity;
            until SalesInvoiceLine.Next() = 0;
    end;

    /// <summary>
    /// AddBufferEntry.
    /// </summary>
    /// <param name="SalesInvoiceLine">Record "Sales Invoice Line".</param>
    /// <param name="QtyOnShipment">Decimal.</param>
    /// <param name="PostingDate">Date.</param>
    procedure AddBufferEntry(SalesInvoiceLine: Record "Sales Invoice Line"; QtyOnShipment: Decimal; PostingDate: Date)
    begin
        TempSalesShipmentBuffer.SetRange("Document No.", SalesInvoiceLine."Document No.");
        TempSalesShipmentBuffer.SetRange("Line No.", SalesInvoiceLine."Line No.");
        TempSalesShipmentBuffer.SetRange("Posting Date", PostingDate);
        if TempSalesShipmentBuffer.Find('-') then begin
            TempSalesShipmentBuffer.Quantity := TempSalesShipmentBuffer.Quantity + QtyOnShipment;
            TempSalesShipmentBuffer.Modify();
            exit;
        end;

        TempSalesShipmentBuffer."Document No." := SalesInvoiceLine."Document No.";
        TempSalesShipmentBuffer."Line No." := SalesInvoiceLine."Line No.";
        TempSalesShipmentBuffer."Entry No." := NextEntryNo;
        TempSalesShipmentBuffer.Type := SalesInvoiceLine.Type;
        TempSalesShipmentBuffer."No." := SalesInvoiceLine."No.";
        TempSalesShipmentBuffer.Quantity := QtyOnShipment;
        TempSalesShipmentBuffer."Posting Date" := PostingDate;
        TempSalesShipmentBuffer.Insert();
        NextEntryNo := NextEntryNo + 1

    end;

    local procedure DocumentCaption(): Text[250]
    begin
        if "Sales Invoice Header"."Prepayment Invoice" then
            exit(SalesPrepInvoiceLbl);
        exit(SalesInvoiceLbl);
    end;

    /// <summary>
    /// InitializeRequest.
    /// </summary>
    /// <param name="NewNoOfCopies">Integer.</param>
    /// <param name="NewShowInternalInfo">Boolean.</param>
    /// <param name="NewLogInteraction">Boolean.</param>
    /// <param name="DisplayAsmInfo">Boolean.</param>
    procedure InitializeRequest(NewNoOfCopies: Integer; NewShowInternalInfo: Boolean; NewLogInteraction: Boolean; DisplayAsmInfo: Boolean)
    begin
        NoOfCopies := NewNoOfCopies;
        ShowInternalInfo := NewShowInternalInfo;
        LogInteraction := NewLogInteraction;
        DisplayAssemblyInformation := DisplayAsmInfo;
    end;

    local procedure FormatDocumentFields(SalesInvoiceHeader: Record "Sales Invoice Header")
    var
        BETFNDocumentFooterSetup: Record "BET FN Document Footer Setup";
        CurrSalesPersText: Text[50];
    begin
        FashionLayoutMgt_GC.SetTotalLabels(SalesInvoiceHeader."Currency Code", TotalText, TotalInclVATText, TotalExclVATText, CurrencyCode_G);
        FashionLayoutMgt_GC.SetSalesPerson(SalesPurchPerson, SalesInvoiceHeader."Salesperson Code", CurrSalesPersText);
        SalesPersonText := CopyStr(CurrSalesPersText, 1, maxstrlen(SalesPersonText));

        FormatDocument.SetPaymentTerms(PaymentTerms, SalesInvoiceHeader."Payment Terms Code", SalesInvoiceHeader."Language Code");
        FormatDocument.SetShipmentMethod(ShipmentMethod, SalesInvoiceHeader."Shipment Method Code", SalesInvoiceHeader."Language Code");

        FashionLayoutMgt_GC.GetDocumentFooterAsArrayOrPicture(CurrReportNo, SalesInvoiceHeader."Language Code", SalesInvoiceHeader."Sell-to Country/Region Code", FooterArray_G, TempTenantMediaFooter_GTT);

        OrderNoText := FormatDocument.SetText(SalesInvoiceHeader."Order No." <> '', OrderNoLbl);
        ReferenceText := FormatDocument.SetText(SalesInvoiceHeader."Your Reference" <> '', YourRefLbl);
        VATNoText := FormatDocument.SetText(SalesInvoiceHeader."VAT Registration No." <> '', VatRegNoLbl);
        ExternalDocumentNoCaption_G := CopyStr(FormatDocument.SetText(SalesInvoiceHeader."External Document No." <> '', ExtDocNoLbl), 1, MaxStrLen(ExternalDocumentNoCaption_G));
        CopyText := CopyStr(FormatDocument.SetText(SalesInvoiceHeader."No. Printed" <> 0, CopyLbl), 1, MaxStrLen(CopyText));

        if FashionLayoutMgt_GC.GetDocumentFooterSetup(CurrReportNo, SalesInvoiceHeader."Language Code", SalesInvoiceHeader."Sell-to Country/Region Code", BETFNDocumentFooterSetup) then
            UseFooterPicture := BETFNDocumentFooterSetup.Type = BETFNDocumentFooterSetup.Type::Picture;
    end;

    local procedure FormatAddressFields(SalesInvoiceHeader: Record "Sales Invoice Header")
    begin
        FormatAddr.GetCompanyAddr(SalesInvoiceHeader."Responsibility Center", RespCenter, CompanyInfo, CompanyAddr);
        FormatAddr.SalesInvBillTo(CustAddr, SalesInvoiceHeader);
        ShowShippingAddr := FormatAddr.SalesInvShipTo(ShipToAddr, CustAddr, SalesInvoiceHeader);

        //beterna LS 18.06.2018...
        if UseEpostLayout_G then
            CompressArray(CustAddr);
        //...beterna LS 18.06.2018
    end;

    /// <summary>
    /// CollectAsmInformation.
    /// </summary>
    /// <param name="SalesInvoiceLine_PT">Record "Sales Invoice Line".</param>
    procedure CollectAsmInformation(SalesInvoiceLine_PT: Record "Sales Invoice Line")
    var
        ItemLedgerEntry: Record "Item Ledger Entry";
        PostedAsmHeader: Record "Posted Assembly Header";
        PostedAsmLine: Record "Posted Assembly Line";
        SalesShipmentLine: Record "Sales Shipment Line";
        ValueEntry: Record "Value Entry";
    begin
        // FN TB 10.06.14 : neuer Parameter SalesInvoiceLine_PT
        //                  "Sales Invoice Line" durch SalesInvoiceLine_PT ersetzt

        TempPostedAsmLine.DeleteAll();
        if SalesInvoiceLine_PT.Type <> SalesInvoiceLine_PT.Type::Item then
            exit;

        ValueEntry.SetCurrentKey(ValueEntry."Document No.");
        ValueEntry.SetRange(ValueEntry."Document No.", SalesInvoiceLine_PT."Document No.");
        ValueEntry.SetRange(ValueEntry."Document Type", ValueEntry."Document Type"::"Sales Invoice");
        ValueEntry.SetRange(ValueEntry."Document Line No.", SalesInvoiceLine_PT."Line No.");
        ValueEntry.SetRange(ValueEntry.Adjustment, false);
        if not ValueEntry.FindSet() then
            exit;


        repeat
            if ItemLedgerEntry.Get(ValueEntry."Item Ledger Entry No.") then
                if ItemLedgerEntry."Document Type" = ItemLedgerEntry."Document Type"::"Sales Shipment" then begin
                    SalesShipmentLine.Get(ItemLedgerEntry."Document No.", ItemLedgerEntry."Document Line No.");
                    if SalesShipmentLine.AsmToShipmentExists(PostedAsmHeader) then begin
                        PostedAsmLine.SetRange("Document No.", PostedAsmHeader."No.");
                        if PostedAsmLine.FindSet() then
                            repeat
                                TreatAsmLineBuffer(PostedAsmLine);
                            until PostedAsmLine.Next() = 0;
                    end;
                end;
        until ValueEntry.Next() = 0;
    end;

    /// <summary>
    /// TreatAsmLineBuffer.
    /// </summary>
    /// <param name="PostedAsmLine">Record "Posted Assembly Line".</param>
    procedure TreatAsmLineBuffer(PostedAsmLine: Record "Posted Assembly Line")
    begin
        Clear(TempPostedAsmLine);
        TempPostedAsmLine.SetRange(Type, PostedAsmLine.Type);
        TempPostedAsmLine.SetRange("No.", PostedAsmLine."No.");
        TempPostedAsmLine.SetRange("Variant Code", PostedAsmLine."Variant Code");
        TempPostedAsmLine.SetRange(Description, PostedAsmLine.Description);
        TempPostedAsmLine.SetRange("Unit of Measure Code", PostedAsmLine."Unit of Measure Code");
        if TempPostedAsmLine.FindFirst() then begin
            TempPostedAsmLine.Quantity += PostedAsmLine.Quantity;
            TempPostedAsmLine.Modify();
        end else begin
            Clear(TempPostedAsmLine);
            TempPostedAsmLine := PostedAsmLine;
            TempPostedAsmLine.Insert();
        end;
    end;

    /// <summary>
    /// GetUOMText.
    /// </summary>
    /// <param name="UOMCode">Code[10].</param>
    /// <returns>Return value of type Text[10].</returns>
    procedure GetUOMText(UOMCode: Code[10]): Text[10]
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

    local procedure CalcVATAmountLines(SalesInvoiceHeader_PT: Record "Sales Invoice Header"; var VATAmountLine_PT: Record "VAT Amount Line")
    var
        SalesInvoiceLine_LT: Record "Sales Invoice Line";
    begin
        // FN TB 02.06.14 ...
        VATAmountLine_PT.Reset();
        VATAmountLine_PT.DeleteAll();

        TotalSubTotal := 0;
        TotalInvoiceDiscountAmt := 0;
        TotalAmount := 0;
        TotalAmountVAT := 0;
        TotalAmountInclVAT := 0;
        TotalPaymentDiscountOnVAT := 0;

        SalesInvoiceLine_LT.SetRange(SalesInvoiceLine_LT."Document No.", SalesInvoiceHeader_PT."No.");
        if SalesInvoiceLine_LT.FindSet() then
            repeat
                TempVATAmountLine.Init();
                TempVATAmountLine."VAT Identifier" := SalesInvoiceLine_LT."VAT Identifier";
                TempVATAmountLine."VAT Calculation Type" := SalesInvoiceLine_LT."VAT Calculation Type";
                TempVATAmountLine."Tax Group Code" := SalesInvoiceLine_LT."Tax Group Code";
                TempVATAmountLine."VAT %" := SalesInvoiceLine_LT."VAT %";
                TempVATAmountLine."VAT Base" := SalesInvoiceLine_LT.Amount;
                TempVATAmountLine."Amount Including VAT" := SalesInvoiceLine_LT."Amount Including VAT";
                TempVATAmountLine."Line Amount" := SalesInvoiceLine_LT."Line Amount";
                if SalesInvoiceLine_LT."Allow Invoice Disc." then
                    TempVATAmountLine."Inv. Disc. Base Amount" := SalesInvoiceLine_LT."Line Amount";
                TempVATAmountLine."Invoice Discount Amount" := SalesInvoiceLine_LT."Inv. Discount Amount";
                TempVATAmountLine."VAT Clause Code" := SalesInvoiceLine_LT."VAT Clause Code";
                TempVATAmountLine.InsertLine();

                TotalSubTotal += SalesInvoiceLine_LT."Line Amount";
                TotalInvoiceDiscountAmt -= SalesInvoiceLine_LT."Inv. Discount Amount";
                TotalAmount += SalesInvoiceLine_LT.Amount;
                TotalAmountVAT += SalesInvoiceLine_LT."Amount Including VAT" - SalesInvoiceLine_LT.Amount;
                TotalAmountInclVAT += SalesInvoiceLine_LT."Amount Including VAT";
                TotalPaymentDiscountOnVAT += -(SalesInvoiceLine_LT."Line Amount" - SalesInvoiceLine_LT."Inv. Discount Amount" - SalesInvoiceLine_LT."Amount Including VAT");
            until SalesInvoiceLine_LT.Next() = 0;

        // ... FN TB 02.06.14
    end;

    local procedure FindPostedShipmentDateForMatrixLine(var PrintMatrixContainer_PT: Record "BET FN Print Matrix Container"; var PrintMatrixContainerEntry_PT: Record "BET FN Print Matrix Cntr Ent"): Date
    var
        SalesInvoiceLine_LT: Record "Sales Invoice Line";
        TempSalesShipmentBuffer2: Record "Sales Shipment Buffer" temporary;
        SalesShipmentHeader: Record "Sales Shipment Header";
    begin
        // FN TB 11.06.14 ...
        NextEntryNo := 1;
        if PrintMatrixContainer_PT."Shipment No." <> '' then
            if SalesShipmentHeader.Get(PrintMatrixContainer_PT."Shipment No.") then
                exit(SalesShipmentHeader."Posting Date");

        if PrintMatrixContainer_PT."Order No." = '' then
            exit("Sales Invoice Header"."Posting Date");

        PrintMatrixContainerEntry_PT.SetRange("Entry No.", PrintMatrixContainer_PT."Entry No.");
        if PrintMatrixContainerEntry_PT.FindSet() then
            repeat
                SalesInvoiceLine_LT.Get(PrintMatrixContainerEntry_PT."Document No.", PrintMatrixContainerEntry_PT."Document Line No.");
                case SalesInvoiceLine_LT.Type of
                    SalesInvoiceLine_LT.Type::Item:
                        GenerateBufferFromValueEntry(SalesInvoiceLine_LT);
                    SalesInvoiceLine_LT.Type::"G/L Account", SalesInvoiceLine_LT.Type::Resource,
                  SalesInvoiceLine_LT.Type::"Charge (Item)", SalesInvoiceLine_LT.Type::"Fixed Asset":
                        GenerateBufferFromShipment(SalesInvoiceLine_LT);
                    SalesInvoiceLine_LT.Type::" ":
                        exit(0D);
                end;
            until PrintMatrixContainerEntry_PT.Next() = 0;

        TempSalesShipmentBuffer.Reset();
        TempSalesShipmentBuffer.SetRange("Document No.", "Sales Invoice Line"."Document No.");
        TempSalesShipmentBuffer.SetRange("Line No.", "Sales Invoice Line"."Line No.");
        if TempSalesShipmentBuffer.Find('-') then begin
            TempSalesShipmentBuffer2 := TempSalesShipmentBuffer;
            if TempSalesShipmentBuffer.Next() = 0 then begin
                TempSalesShipmentBuffer.Get(
                  TempSalesShipmentBuffer2."Document No.", TempSalesShipmentBuffer2."Line No.", TempSalesShipmentBuffer2."Entry No.");
                TempSalesShipmentBuffer.Delete();
                exit(TempSalesShipmentBuffer2."Posting Date");
            end;
            TempSalesShipmentBuffer.CalcSums(Quantity);
            if TempSalesShipmentBuffer.Quantity <> PrintMatrixContainer_PT.Sum then begin
                TempSalesShipmentBuffer.DeleteAll();
                exit("Sales Invoice Header"."Posting Date");
            end;
        end else
            exit("Sales Invoice Header"."Posting Date");

        exit(0D);
        // ... FN TB 11.06.14
    end;
}

