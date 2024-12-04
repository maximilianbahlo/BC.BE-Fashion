/// <summary>
/// [fn-reports]
/// Modules: 
/// </summary>
report 5079403 "BET FN Sales Credit Memo FN"
{
    // FN TB 01.07.14 Bericht 207 kopiert und für Matrixdruck angepasst
    // FN TB 12.08.14 Artikelbild wird jetzt aus Fashion-Dokumenten geholt
    // FN TB 11.12.14 neuer Filter auf Kommentarzeilen "Credit Memo" = true
    // FN SF 28.03.15 Artikelnr. 2 anhand von Einrichtung
    // FN CLI 09.10.15 Ticket 547: RDLC-layout -> Absender einzeilig über Kundenadresse hinzugefügt
    // BEDAV SF 18.02.16 Adressfelder (Geeignete Größe-->Abschneiten von Buchstaben wie g etc. vermeiden)
    // 
    // BEDAV 12.09.16 Pictue als MediaSet
    // 
    // FN CLI 27.06.17 Ticket #923: Fehlende Gesamtmenge Matrix ergänzt
    // FN CLI 15.03.18 Ticket #1066: Fieldcaptions durch Textkonstanten ersetzt
    // FN CLI 17.04.18 Ticket #791: Textkonstanten in DataItem SendHeaderFields verschoben, RDLC-Layout angepasst
    // 
    // beterna LS  07.06.2018 : Report Caption DE geändert zu Rechnungskorrektur, Andruck Referenznr. falls vorhanden
    // beterna ROP 14.06.2018 #1141, Anp. Sales Cr.Memo Header - OnAfterGetRecord()
    // beterna LS  20.06.2018 : Code-Kapselung, Footer, Layout-Anpassungen
    // beterna ROP 03.07.2018 #1139, Ländergrößen
    // beterna CLI 05.11.2018 #1087 PrintSize

    ApplicationArea = All;
    UsageCategory = None;
    DefaultLayout = RDLC;
    RDLCLayout = 'layout/SalesCreditMemoFN.rdlc';
    Caption = 'Sales - Credit Memo';
    Permissions = tabledata "Sales Shipment Buffer" = rimd;
    PreviewMode = PrintLayout;

    dataset
    {
        dataitem("Sales Cr.Memo Header"; "Sales Cr.Memo Header")
        {
            DataItemTableView = sorting("No.");
            RequestFilterFields = "No.", "Sell-to Customer No.", "No. Printed";
            RequestFilterHeading = 'Posted Sales Credit Memo';
            column(No_SalesCrMemoHeader; "No.")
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
                    column(DocCaptnCopyTxt; GetDocumentCaption())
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
                    column(CompanyInfo2Picture; CompanyInfo2.Picture)
                    {
                    }
                    column(CompanyInfoPicture; CompanyInfo3.Picture)
                    {
                    }
                    column(CompanyInfo1Picture; CompanyInfo1.Picture)
                    {
                    }
                    column(HomePage; CompanyInfo."Home Page")
                    {
                    }
                    column(EMail; CompanyInfo."E-Mail")
                    {
                    }
                    column(CompanyInfoFaxNo; CompanyInfo."Fax No.")
                    {
                    }
                    column(CompanyInfoVATRegistrationNo; CompanyInfo."VAT Registration No.")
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
                    column(BilltoCustNo_SalesCrMemoHeader; "Sales Cr.Memo Header"."Bill-to Customer No.")
                    {
                    }
                    column(PostingDate_SalesCrMemoHeader; Format("Sales Cr.Memo Header"."Posting Date", 0, 4))
                    {
                    }
                    column(VATNoText; VATNoText)
                    {
                    }
                    column(VATRegNo_SalesCrMemoHeader; "Sales Cr.Memo Header"."VAT Registration No.")
                    {
                    }
                    column(SalesPersonText; SalesPersonText)
                    {
                    }
                    column(SalesPurchPersonName; SalesPurchPerson.Name)
                    {
                    }
                    column(SalesPurchPersonCodeLbl; SalesPurchPersonCodeLbl)
                    {
                    }
                    column(SalesPurchPersonCode; "Sales Cr.Memo Header"."Salesperson Code")
                    {
                    }
                    column(SalesPurchPersonEmailLbl; SalesPurchPersonEmailLbl)
                    {
                    }
                    column(SalesPurchPersonEMail; SalesPurchPersonEmail)
                    {
                    }
                    column(SalesPurchPersonPhoneNoLbl; SalesPurchPersonPhoneNoLbl)
                    {
                    }
                    column(SalesPurchPersonPhoneNo; SalesPurchPersonPhoneNo)
                    {
                    }
                    column(AppliedToText; AppliedToText)
                    {
                    }
                    column(ReferenceText; ReferenceText)
                    {
                    }
                    column(YourRef_SalesCrMemoHeader; "Sales Cr.Memo Header"."Your Reference")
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
                    column(Date_SalesCrMemoHeader; Format("Sales Cr.Memo Header"."Document Date", 0, 4))
                    {
                    }
                    column(ReturnOrderNoText; ReturnOrderNoText)
                    {
                    }
                    column(ReturnOrderNo_SalesCrMemoHeader; "Sales Cr.Memo Header"."Return Order No.")
                    {
                    }
                    column(PageCaption; PageCaptionCapLbl)
                    {
                    }
                    column(PricesInclVATYesNo; Format("Sales Cr.Memo Header"."Prices Including VAT"))
                    {
                    }
                    column(CompanyInfoRegNo; CompanyInfo."Registration No.")
                    {
                    }
                    column(CompanyInfoPhoneNoCaption; CompanyInfoPhoneNoCaptionLbl)
                    {
                    }
                    column(CompanyInfoFaxNoCaption; CompanyInfoFaxNoCaptionLbl)
                    {
                    }
                    column(CompanyInfoVATRegNoCaption; CompanyInfoVATRegNoCaptionLbl)
                    {
                    }
                    column(CompanyInfoGiroNoCaption; CompanyInfoGiroNoCaptionLbl)
                    {
                    }
                    column(CompanyInfoBankNameCaption; CompanyInfoBankNameCaptionLbl)
                    {
                    }
                    column(CompanyInfoBankAccNoCaption; CompanyInfoBankAccNoCaptionLbl)
                    {
                    }
                    column(SalesCrMemoHeaderNoCaption; GetDocumentNoLbl())
                    {
                    }
                    column(PostingDateCaption; PostingDateCaptionLbl)
                    {
                    }
                    column(CompanyInfoRegNoCaption; CompanyInfoRegNoCaptionLbl)
                    {
                    }
                    column(BilltoCustNo_SalesCrMemoHeaderCaption; BillToCustLbl)
                    {
                    }
                    column(PricesIncVAT_SalesCrMemoHeaderCaption; PricesInclVatLbl)
                    {
                    }
                    column(EMailCaption; EMailCaptionLbl)
                    {
                    }
                    column(HomePageCaption; HomePageCaptionLbl)
                    {
                    }
                    column(DocumentDateCaption; DocumentDateCaptionLbl)
                    {
                    }
                    column(HeaderDimCaption; HeaderDimCaptionLbl)
                    {
                    }
                    column(UnitPriceCaption; UnitPriceCaptionLbl)
                    {
                    }
                    column(DiscountCaption; DiscountCaptionLbl)
                    {
                    }
                    column(AmountCaption; AmountCaptionLbl)
                    {
                    }
                    column(PostedReceiptDateCaption; PostedReceiptDateCaptionLbl)
                    {
                    }
                    column(InvDiscAmtCaption; InvDiscAmtCaptionLbl)
                    {
                    }
                    column(SubtotalCaption; SubtotalCaptionLbl)
                    {
                    }
                    column(PaymentDiscountVATCaption; PaymentDiscountVATCaptionLbl)
                    {
                    }
                    column(Desc_SalesCrMemoLineCaption; DescriptionLbl)
                    {
                    }
                    column(No_SalesCrMemoLineCaption; NumberLbl)
                    {
                    }
                    column(Qty_SalesCrMemoLineCaption; QuantityLbl)
                    {
                    }
                    column(umo_SalesCrMemoLineCaption; UomLbl)
                    {
                    }
                    column(VATId_SalesCrMemoLineCaption; VatIdentifierLbl)
                    {
                    }
                    column(SizeRun_SalesCrMemoLine_Caption; SrLbl)
                    {
                    }
                    column(Size_SalesCrMemoLine_Caption; SizeLbl)
                    {
                    }
                    column(Colour_SalesCrMemoLine_Caption; ColourLbl)
                    {
                    }
                    column(ReturnReceiptCaption; ReturnReceiptLbl)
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
                    column(MatrixLine_PostedReceiptDate_Caption; RcptDateLbl)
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
                    column(MatrixLine_Sum_Caption; TotalLbl)
                    {
                    }
                    column(MatrixLine_LineAmount_Caption; AmountLbl)
                    {
                    }
                    column(MatrixLine_SubtotalCaption; SubtotalCaptionLbl)
                    {
                    }
                    column(MatrixLine_InvDiscountAmountCaption; InvDiscAmtCaptionLbl)
                    {
                    }
                    column(MatrixLine_PaymentDiscVATCaption; PaymentDiscountVATCaptionLbl)
                    {
                    }
                    column(MatrixLine_LineDiscount_LongCaption; AmountLbl)
                    {
                    }
                    column(MatrixLine_TotalQty_Caption; TotalQuantityLbl)
                    {
                    }
                    column(MatrixLine_ReturnReceiptCaption; ReturnReceiptLbl)
                    {
                    }
                    column(LineDimensions2Caption; LineDimensionsCaptionLbl)
                    {
                    }
                    column(SalesCrMemoLineMatrixEntry_ItemReferenceNo_Caption; ItemRefNoLbl)
                    {
                    }
                    column(VATAmtLineVATCaption; VATAmtLineVATCaptionLbl)
                    {
                    }
                    column(VATBaseCaption; VATBaseCaptionLbl)
                    {
                    }
                    column(VATAmountCaption; VATAmountCaptionLbl)
                    {
                    }
                    column(VATAmtSpecificationCaption; VATAmtSpecificationCaptionLbl)
                    {
                    }
                    column(VATIdentifierCaption; VATIdentifierCaptionLbl)
                    {
                    }
                    column(InvDiscBaseAmtCaption; InvDiscBaseAmtCaptionLbl)
                    {
                    }
                    column(LineAmtCaption; LineAmtCaptionLbl)
                    {
                    }
                    column(InvoiceDiscoutAmountCaption; InvoiceDiscoutAmountCaptionLbl)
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
                    column(ShiptoAddressCaption; ShiptoAddressCaptionLbl)
                    {
                    }
                    column(SelltoCustNo_SalesCrMemoHeaderCaption; SellToCustNoLbl)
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
                    DataItemLinkReference = "Sales Cr.Memo Header";
                    DataItemTableView = sorting(Number) where(Number = filter(1 ..));
                    column(DimText; DimText)
                    {
                    }
                    column(DimLoop1No; Number)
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
                    DataItemLinkReference = "Sales Cr.Memo Header";
                    DataItemTableView = sorting("No.", "Document Line No.", "Line No.", "Document Type") where("Document Type" = const("Posted Credit Memo"), "Document Line No." = const(0));
                    column(LineNo_SalesCommentLine; "Line No.")
                    {
                    }
                    column(Comment_SalesCommentLine; Comment)
                    {
                    }
                }
                dataitem("Sales Cr.Memo Line"; "Sales Cr.Memo Line")
                {
                    DataItemLink = "Document No." = field("No.");
                    DataItemLinkReference = "Sales Cr.Memo Header";
                    DataItemTableView = sorting("Document No.", "Line No.");
                    column(LineAmt_SalesCrMemoLine; "Line Amount")
                    {
                        AutoFormatExpression = "Sales Cr.Memo Line".GetCurrencyCode();
                        AutoFormatType = 1;
                    }
                    column(Desc_SalesCrMemoLine; Description)
                    {
                    }
                    column(No_SalesCrMemoLine; ReportNo_G)
                    {
                    }
                    column(Qty_SalesCrMemoLine; Quantity)
                    {
                    }
                    column(umo_SalesCrMemoLine; "Unit of Measure")
                    {
                    }
                    column(UnitPrice_SalesCrMemoLine; "Unit Price")
                    {
                        AutoFormatExpression = "Sales Cr.Memo Line".GetCurrencyCode();
                        AutoFormatType = 2;
                    }
                    column(LineDis_SalesCrMemoLine; "Line Discount %")
                    {
                    }
                    column(VATId_SalesCrMemoLine; "VAT Identifier")
                    {
                    }
                    column(PostedReceiptDate; Format(PostedReceiptDate))
                    {
                    }
                    column(Type_SalesCrMemoLine; Format(Type))
                    {
                    }
                    column(NNCTotalLineAmt; NNC_TotalLineAmount)
                    {
                    }
                    column(NNCTotalAmtInclVat; NNC_TotalAmountInclVat)
                    {
                    }
                    column(NNCTotalInvDiscAmt; NNC_TotalInvDiscAmount)
                    {
                    }
                    column(NNCTotalAmt; NNC_TotalAmount)
                    {
                    }
                    column(TotalText; TotalText)
                    {
                    }
                    column(SalesCrMemoLineAmt; Amount)
                    {
                        AutoFormatExpression = "Sales Cr.Memo Line".GetCurrencyCode();
                        AutoFormatType = 1;
                    }
                    column(TotalExclVATText; TotalExclVATText)
                    {
                    }
                    column(TotalInclVATText; TotalInclVATText)
                    {
                    }
                    column(AmtInclVAT_SalesCrMemoLine; "Amount Including VAT")
                    {
                        AutoFormatExpression = "Sales Cr.Memo Line".GetCurrencyCode();
                        AutoFormatType = 1;
                    }
                    column(AmtInclVATAmt; "Amount Including VAT" - Amount)
                    {
                        AutoFormatExpression = "Sales Cr.Memo Line".GetCurrencyCode();
                        AutoFormatType = 1;
                    }
                    column(VATAmtLineVATAmtText; TempVATAmountLine.VATAmountText())
                    {
                    }
                    column(DocNo_SalesCrMemoLine; "Document No.")
                    {
                    }
                    column(SalesCrMemoLineLineNo; "Line No.")
                    {
                    }
                    column(PricesIncVAT_SalesCrMemoHeader; "Sales Cr.Memo Header"."Prices Including VAT")
                    {
                    }
                    column(VATBaseDiscPercentage; "Sales Cr.Memo Header"."VAT Base Discount %")
                    {
                    }
                    column(SizeRun_SalesCrMemoLine; "BET FN Size Run" + MatrixMgt_GC.GetSizeRunExtensionTranslationByCountry("Sales Cr.Memo Line"."BET FN Size Run", Customer_GT."Country/Region Code", PrintReferenceSize_G))
                    {
                    }
                    column(Size_SalesCrMemoLine; MatrixMgt_GC.GetSizeTranslationByCountry("Sales Cr.Memo Line"."BET FN Size Run", "Sales Cr.Memo Line"."BET FN Size", Customer_GT."Country/Region Code", PrintReferenceSize_G))
                    {
                    }
                    column(Colour_SalesCrMemoLine; "BET FN Colour")
                    {
                    }
                    column(ColourDescription_SalesCrMemoLine; "BET FN Colour Description")
                    {
                    }
                    column(Picture_Item; TempTenantMedia_GTT.Content)
                    {
                    }
                    column(ItemRefNo_SalesCrMemoLine; "Item Reference No.")
                    {
                    }
                    column(ItemRefNo_Caption; ItemRefNoLbl)
                    {
                    }
                    dataitem("Sales Shipment Buffer"; "Integer")
                    {
                        DataItemTableView = sorting(Number);
                        column(TempSalesShipmentBufferPostingDate; Format(TempSalesShipmentBuffer."Posting Date"))
                        {
                        }
                        column(TempSalesShipmentBufferQuantity; TempSalesShipmentBuffer.Quantity)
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
                            SetRange(Number, 1, TempSalesShipmentBuffer.Count());
                        end;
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

                        trigger OnAfterGetRecord()
                        begin
                            if Number = 1 then begin
                                if not DimSetEntry2.Find('-') then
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

                            DimSetEntry2.SetRange("Dimension Set ID", "Sales Cr.Memo Line"."Dimension Set ID");
                        end;
                    }
                    dataitem("Sales Comment Line 2"; "Sales Comment Line")
                    {
                        DataItemLink = "No." = field("Document No."), "Document Line No." = field("Line No.");
                        DataItemTableView = sorting("No.", "Document Line No.", "Line No.", "Document Type") where("Document Type" = const("Posted Credit Memo"), "BET FN Credit Memo" = const(true));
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
                        NNC_TotalLineAmount += "Line Amount";
                        NNC_TotalAmountInclVat += "Amount Including VAT";
                        NNC_TotalInvDiscAmount += "Inv. Discount Amount";
                        NNC_TotalAmount += Amount;

                        TempSalesShipmentBuffer.DeleteAll();
                        PostedReceiptDate := 0D;
                        if Quantity <> 0 then
                            PostedReceiptDate := FindPostedShipmentDate();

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

                        // FN TB 01.07.14 ...
                        if SizesAssigned_LT.Get("BET FN Size Run", "BET FN Size") then
                            if SizesAssigned_LT."Print Size" <> '' then
                                "BET FN Size" := SizesAssigned_LT."Print Size";
                        // ... FN TB 01.07.14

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

                        ReportNo_G := FashionLayoutMgt_GC.GetItemNo("Sales Cr.Memo Line"."No."); //BEDAV SF 28.03.15
                    end;

                    trigger OnPreDataItem()
                    begin
                        // FN TB 01.07.14 ...
                        if PrintMatrix_G then
                            CurrReport.Break();
                        // ... FN TB 01.07.14

                        TempVATAmountLine.DeleteAll();
                        TempSalesShipmentBuffer.Reset();
                        TempSalesShipmentBuffer.DeleteAll();
                        FirstValueEntryNo := 0;
                        MoreLines := Find('+');
                        while MoreLines and (Description = '') and ("No." = '') and (Quantity = 0) and (Amount = 0) do
                            MoreLines := Next(-1) <> 0;
                        if not MoreLines then
                            CurrReport.Break();
                        SetRange("Line No.", 0, "Line No.");

                        // FN TB 03.07.14 ... aus OnAfterGetRecord vom CopyLoop verschoben
                        NNC_TotalLineAmount := 0;
                        NNC_TotalAmountInclVat := 0;
                        NNC_TotalInvDiscAmount := 0;
                        NNC_TotalAmount := 0;
                        // ... FN TB 03.07.14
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
                    column(MatrixLine_PostedReceiptDate; Format(PostedReceiptDate))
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
                        AutoFormatExpression = "Sales Cr.Memo Header"."Currency Code";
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
                    column(MatrixLine_TotalSubTotal; NNC_TotalLineAmount)
                    {
                        AutoFormatExpression = "Sales Cr.Memo Header"."Currency Code";
                        AutoFormatType = 1;
                    }
                    column(MatrixLine_TotalInvoiceDiscountAmt; NNC_TotalInvDiscAmount)
                    {
                        AutoFormatExpression = "Sales Cr.Memo Header"."Currency Code";
                        AutoFormatType = 1;
                    }
                    column(MatrixLine_TotalText; TotalText)
                    {
                    }
                    column(MatrixLine_TotalExclVATText; TotalExclVATText)
                    {
                    }
                    column(MatrixLine_TotalAmount; NNC_TotalAmount)
                    {
                        AutoFormatExpression = "Sales Cr.Memo Header"."Currency Code";
                        AutoFormatType = 1;
                    }
                    column(MatrixLine_VATAmtLineVATAmtText; TempVATAmountLine.VATAmountText())
                    {
                    }
                    column(MatrixLine_TotalAmountVAT; NNC_TotalAmountInclVat - NNC_TotalAmount)
                    {
                        AutoFormatExpression = "Sales Cr.Memo Header"."Currency Code";
                        AutoFormatType = 1;
                    }
                    column(MatrixLine_TotalInclVATText; TotalInclVATText)
                    {
                    }
                    column(MatrixLine_TotalAmountInclVAT; NNC_TotalAmountInclVat)
                    {
                        AutoFormatExpression = "Sales Cr.Memo Header"."Currency Code";
                        AutoFormatType = 1;
                    }
                    column(MatrixLine_PricesInclVAT_SalesInvoiceHeader; "Sales Cr.Memo Header"."Prices Including VAT")
                    {
                    }
                    column(MatrixLine_CurrencyCode; CurrencyCode_G)
                    {
                    }
                    column(MatrixLine_TotalQty; TotalQty_G)
                    {
                        DecimalPlaces = 0 : 2;
                    }
                    dataitem("Print Matrix Entry Loop"; "Integer")
                    {
                        DataItemTableView = sorting(Number);
                        PrintOnlyIfDetail = true;
                        column(MatrixLine_Size_SalesCrMemoLine; SalesCrMemoLine_GT."BET FN Size")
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

                                DimSetEntry2.SetRange("Dimension Set ID", SalesCrMemoLine_GT."Dimension Set ID");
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
                                    SizeFromComment_G := StrSubstNo('%1 %2', SizeLbl, SalesCrMemoLine_GT."BET FN Size");
                                    FirstComment_G := false;
                                end else
                                    Clear(SizeFromComment_G);
                            end;

                            trigger OnPreDataItem()
                            begin
                                SetRange("Document Type", "Document Type"::"Posted Invoice");
                                SetRange("No.", SalesCrMemoLine_GT."Document No.");
                                SetRange("Document Line No.", SalesCrMemoLine_GT."Line No.");
                                SetRange("BET FN Credit Memo", true);

                                FirstComment_G := true;
                            end;
                        }

                        trigger OnAfterGetRecord()
                        begin
                            if Number = 1 then
                                TempPrintMatrixContainerEntry_GTT.FindSet()
                            else
                                TempPrintMatrixContainerEntry_GTT.Next();

                            SalesCrMemoLine_GT.Get(TempPrintMatrixContainerEntry_GTT."Document No.", TempPrintMatrixContainerEntry_GTT."Document Line No.");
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
                        column(SalesCrMemoLineMatrixEntry_Size; SalesCrMemoLine_GT."BET FN Size")
                        {
                        }
                        column(SalesCrMemoLineMatrixEntry_ItemReferenceNo; SalesCrMemoLine_GT."Item Reference No.")
                        {
                        }

                        trigger OnAfterGetRecord()
                        var
                            SizesAssigned_LT: Record "BET FN Sizes Assigned";
                        begin
                            // FN TB 01.07.14 ...
                            if Number = 1 then
                                TempPrintMatrixContainerEntry_GTT.FindSet()
                            else
                                TempPrintMatrixContainerEntry_GTT.Next();

                            SalesCrMemoLine_GT.Get(TempPrintMatrixContainerEntry_GTT."Document No.", TempPrintMatrixContainerEntry_GTT."Document Line No.");

                            if SalesCrMemoLine_GT."Item Reference No." = '' then
                                CurrReport.Skip();

                            if not SizesAssigned_LT.Get(SalesCrMemoLine_GT."BET FN Size Run", SalesCrMemoLine_GT."BET FN Size") then
                                Clear(SizesAssigned_LT);
                            if SizesAssigned_LT."Print Size" <> '' then
                                SalesCrMemoLine_GT."BET FN Size" := SizesAssigned_LT."Print Size";
                            // ... FN TB 01.07.14
                        end;

                        trigger OnPreDataItem()
                        begin
                            // FN TB 01.07.14 ...
                            TempPrintMatrixContainerEntry_GTT.SetRange("Entry No.", TempPrintMatrixContainer_GTT."Entry No.");

                            SetRange(Number, 1, TempPrintMatrixContainerEntry_GTT.Count());
                            // ... FN TB 01.07.14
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
                        // FN TB 01.07.14 ...
                        if Number = 1 then begin
                            TempPrintMatrixContainer_GTT.FindSet();
                            PrintNonItemLineCaptions_G := not (TempPrintMatrixContainer_GTT.Type in [TempPrintMatrixContainer_GTT.Type::Item, TempPrintMatrixContainer_GTT.Type::" "]);
                        end else begin // Nichtartikelzeilen-Überschriften drucken, wenn nach einer Artikelzeile eine Nichtartikelzeile kommt
                            LastLineWasItemLine_L := TempPrintMatrixContainer_GTT.Type in [TempPrintMatrixContainer_GTT.Type::Item, TempPrintMatrixContainer_GTT.Type::" "];
                            TempPrintMatrixContainer_GTT.Next();
                            PrintNonItemLineCaptions_G := LastLineWasItemLine_L and not (TempPrintMatrixContainer_GTT.Type in [TempPrintMatrixContainer_GTT.Type::Item, TempPrintMatrixContainer_GTT.Type::" "]);
                        end;

                        TempSalesShipmentBuffer.DeleteAll();
                        if TempPrintMatrixContainer_GTT.Sum <> 0 then
                            PostedReceiptDate := FindPostedShipmentDateForMatrixLine(TempPrintMatrixContainer_GTT, TempPrintMatrixContainerEntry_GTT);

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

                        TempPrintMatrixContainer_GTT.TranslateSizes(TempPrintMatrixContainer_GTT, "Sales Cr.Memo Header"."Language Code");

                        PrintSecondMatrixLine_G := (TempPrintMatrixContainer_GTT."Size 13" <> ''); // 12 Größen in einer Zeile
                        PrintThirdMatrixLine_G := (TempPrintMatrixContainer_GTT."Size 25" <> '');   // FN ROP 20.06.18
                        PrintFourthMatrixLine_G := (TempPrintMatrixContainer_GTT."Size 37" <> '');  // FN ROP 20.06.18

                        // Summen werden in Funktion CalcTempVATAmountLines gebildet. Aufruf im Header
                        // ... FN TB 01.07.14

                        ReportNo_G := FashionLayoutMgt_GC.GetItemNo(TempPrintMatrixContainer_GTT."No."); //BEDAV SF 28.03.15

                        TotalQty_G := TotalQty_G + TempPrintMatrixContainer_GTT.Sum; //FN CLI 27.06.17
                    end;

                    trigger OnPreDataItem()
                    begin
                        // FN TB 01.07.14 ...
                        if not PrintMatrix_G then
                            CurrReport.Break();

                        FirstValueEntryNo := 0;

                        TempSalesShipmentBuffer.Reset();
                        TempSalesShipmentBuffer.DeleteAll();
                        TempPrintMatrixContainer_GTT.Reset();
                        SetRange(Number, 1, TempPrintMatrixContainer_GTT.Count());
                        // ... FN TB 01.07.14
                    end;
                }
                dataitem(VATCounter; "Integer")
                {
                    DataItemTableView = sorting(Number);
                    column(VATAmtLineVATBase; TempVATAmountLine."VAT Base")
                    {
                        AutoFormatExpression = "Sales Cr.Memo Header"."Currency Code";
                        AutoFormatType = 1;
                    }
                    column(VATAmtLineVATAmt; TempVATAmountLine."VAT Amount")
                    {
                        AutoFormatExpression = "Sales Cr.Memo Header"."Currency Code";
                        AutoFormatType = 1;
                    }
                    column(VATAmtLineLineAmt; TempVATAmountLine."Line Amount")
                    {
                        AutoFormatExpression = "Sales Cr.Memo Header"."Currency Code";
                        AutoFormatType = 1;
                    }
                    column(VATAmtLineInvDiscBaseAmt; TempVATAmountLine."Inv. Disc. Base Amount")
                    {
                        AutoFormatExpression = "Sales Cr.Memo Header"."Currency Code";
                        AutoFormatType = 1;
                    }
                    column(VATAmtLineInvoiceDiscAmt; TempVATAmountLine."Invoice Discount Amount")
                    {
                        AutoFormatExpression = "Sales Cr.Memo Header"."Currency Code";
                        AutoFormatType = 1;
                    }
                    column(VATAmtLineVAT; TempVATAmountLine."VAT %")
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
                        AutoFormatExpression = "Sales Cr.Memo Header"."Currency Code";
                        AutoFormatType = 1;
                    }

                    trigger OnAfterGetRecord()
                    begin
                        TempVATAmountLine.GetLine(Number);
                        if not VATClause.Get(TempVATAmountLine."VAT Clause Code") then
                            CurrReport.Skip();
                        VATClause.TranslateDescription("Sales Cr.Memo Header"."Language Code");
                    end;

                    trigger OnPreDataItem()
                    begin
                        Clear(VATClause);
                        SetRange(Number, 1, TempVATAmountLine.Count());
                    end;
                }
                dataitem(VATCounterLCY; "Integer")
                {
                    DataItemTableView = sorting(Number);
                    column(VALSpecLCYHeader; VALSpecLCYHeader)
                    {
                    }
                    column(VALExchRate; VALExchRate)
                    {
                    }
                    column(VALVATAmtLCY; VALVATAmountLCY)
                    {
                        AutoFormatType = 1;
                    }
                    column(VALVATBaseLCY; VALVATBaseLCY)
                    {
                        AutoFormatType = 1;
                    }
                    column(VATAmtLineVATPercentage; TempVATAmountLine."VAT %")
                    {
                        DecimalPlaces = 0 : 5;
                    }
                    column(VATAmtLineVATIdr; TempVATAmountLine."VAT Identifier")
                    {
                    }

                    trigger OnAfterGetRecord()
                    begin
                        TempVATAmountLine.GetLine(Number);
                        VALVATBaseLCY :=
                          TempVATAmountLine.GetBaseLCY(
                            "Sales Cr.Memo Header"."Posting Date", "Sales Cr.Memo Header"."Currency Code",
                            "Sales Cr.Memo Header"."Currency Factor");
                        VALVATAmountLCY :=
                          TempVATAmountLine.GetAmountLCY(
                            "Sales Cr.Memo Header"."Posting Date", "Sales Cr.Memo Header"."Currency Code",
                            "Sales Cr.Memo Header"."Currency Factor");
                    end;

                    trigger OnPreDataItem()
                    var
                        LocalCurrencyTxt: Label 'Local Currency';
                        VatAmountSpecTxt: Label 'VAT Amount Specification in ';
                    begin
                        if (not GLSetup."Print VAT specification in LCY") or
                           ("Sales Cr.Memo Header"."Currency Code" = '')
                        then
                            CurrReport.Break();

                        SetRange(Number, 1, TempVATAmountLine.Count());

                        if GLSetup."LCY Code" = '' then
                            VALSpecLCYHeader := VatAmountSpecTxt + LocalCurrencyTxt
                        else
                            VALSpecLCYHeader := VatAmountSpecTxt + Format(GLSetup."LCY Code");

                        CurrExchRate.FindCurrency("Sales Cr.Memo Header"."Posting Date", "Sales Cr.Memo Header"."Currency Code", 1);
                        CalculatedExchRate := Round(1 / "Sales Cr.Memo Header"."Currency Factor" * CurrExchRate."Exchange Rate Amount", 0.000001);
                        VALExchRate := StrSubstNo(ExchangeRateLbl, CalculatedExchRate, CurrExchRate."Exchange Rate Amount");
                    end;
                }
                dataitem(Total; "Integer")
                {
                    DataItemTableView = sorting(Number) where(Number = const(1));
                }
                dataitem(Total2; "Integer")
                {
                    DataItemTableView = sorting(Number) where(Number = const(1));
                    column(SelltoCustNo_SalesCrMemoHeader; "Sales Cr.Memo Header"."Sell-to Customer No.")
                    {
                    }
                    column(BilltoCustNo_SalesCrMemoHeader2; "Sales Cr.Memo Header"."Bill-to Customer No.")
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

                    TotalQty_G := 0;  //FN CLI 27.06.17
                end;

                trigger OnPostDataItem()
                begin
                    if not CurrReport.Preview() then
                        SalesCrMemoCountPrinted.Run("Sales Cr.Memo Header");
                end;

                trigger OnPreDataItem()
                begin
                    NoOfLoops := Abs(NoOfCopies) + 1;
                    //CopyText := ''; beterna LS 20.06.2018
                    SetRange(Number, 1, NoOfLoops);

                    // FN TB 03.07.14: Betragssummen zurücksetzen in OnPreData von Sales Cr.Memo Lines verschoben
                end;
            }

            trigger OnAfterGetRecord()
            var
                Language_LC: Codeunit Language;
            begin
                if not Customer_GT.Get("Bill-to Customer No.") then
                    Clear(Customer_GT);

                "Language Code" := Customer_GT."Language Code";

                CurrReport.Language := Language_LC.GetLanguageIdOrDefault("Language Code");

                //beterna LS 20.06.2018...
                FormatAddressFields("Sales Cr.Memo Header");
                FormatDocumentFields("Sales Cr.Memo Header");
                //...beterna LS 20.06.2018 statt:
                //CompanyInfo.Get();
                //
                // if RespCenter.Get("Responsibility Center") then begin
                //  FormatAddr.RespCenter(CompanyAddr,RespCenter);
                //  CompanyInfo."Phone No." := RespCenter."Phone No.";
                //  CompanyInfo."Fax No." := RespCenter."Fax No.";
                // end else
                //  FormatAddr.Company(CompanyAddr,CompanyInfo);

                DimSetEntry1.SetRange("Dimension Set ID", "Dimension Set ID");

                //beterna LS 20.06.2018
                // if "Return Order No." = '' then
                //  ReturnOrderNoText := ''
                // else
                //    //FN CLI 15.03.18 ...
                //  //statt:  ReturnOrderNoText := FIELDCAPTION("Return Order No.");
                //  ReturnOrderNoText := Text5079223_G;
                //  //... FN CLI 15.03.18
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
                //  ReferenceText := Text5079211_G;
                //  //... FN CLI 15.03.18
                // if "VAT Registration No." = '' then
                //  VATNoText := ''
                // else
                //  //FN CLI 15.03.18 ...
                //  //statt:  VATNoText := FIELDCAPTION("VAT Registration No.");
                //  VATNoText := Text5079215_G;
                //  //... FN CLI 15.03.18
                // if "Currency Code" = '' then begin
                //  GLSetup.TestField("LCY Code");
                //  TotalText := StrSubstNo(Text001,GLSetup."LCY Code");
                //  TotalInclVATText := StrSubstNo(Text002,GLSetup."LCY Code");
                //  TotalExclVATText := StrSubstNo(Text007,GLSetup."LCY Code");
                //  CurrencyCode_G := GLSetup."LCY Code"; // FN TB 01.07.14
                // end else begin
                //  TotalText := StrSubstNo(Text001,"Currency Code");
                //  TotalInclVATText := StrSubstNo(Text002,"Currency Code");
                //  TotalExclVATText := StrSubstNo(Text007,"Currency Code");
                //  CurrencyCode_G := "Currency Code"; // FN TB 01.07.14
                // end;
                // FormatAddr.SalesCrMemoBillTo(CustAddr,"Sales Cr.Memo Header");
                // if "Applies-to Doc. No." = '' then
                //  AppliedToText := ''
                // else
                //  AppliedToText := StrSubstNo(Text003,"Applies-to Doc. Type","Applies-to Doc. No.");


                // FN TB 01.07.14 ... TODO: Matrix Container füllen, VAT Amount Lines füllen
                if PrintMatrix_G then begin
                    TempPrintMatrixContainer_GTT.Reset();
                    TempPrintMatrixContainer_GTT.DeleteAll();
                    TempPrintMatrixContainerEntry_GTT.Reset();
                    TempPrintMatrixContainerEntry_GTT.DeleteAll();
                    TempPrintMatrixContainer_GTT.FillPrintContainerFromT114("Sales Cr.Memo Header"
                                                                            , TempPrintMatrixContainer_GTT
                                                                            , TempPrintMatrixContainerEntry_GTT
                                                                            , TempTariffNoContainer_GTT
                                                                            , PrintAllSizes_G
                                                                            , CompressSizes_G      //FN ROP 14.06.18
                                                                            , PrintReferenceSize_G //FN ROP 03.07.18
                                                                            );
                    CalcTempVATAmountLines("Sales Cr.Memo Header", TempVATAmountLine);
                end;
                // ... FN TB 01.07.14

                //beterna LS 20.06.2018
                // FormatAddr.SalesCrMemoShipTo(ShipToAddr,CustAddr,"Sales Cr.Memo Header"); //BEDAV HW 12.09.16
                // ShowShippingAddr := "Sell-to Customer No." <> "Bill-to Customer No.";
                // for i := 1 to ArrayLen(ShipToAddr) do
                //  if ShipToAddr[i] <> CustAddr[i] then
                //    ShowShippingAddr := true;

                if LogInteraction then
                    if not CurrReport.Preview() then
                        if "Bill-to Contact No." <> '' then
                            SegManagement.LogDocument(
                              6, "No.", 0, 0, Database::Contact, "Bill-to Contact No.", "Salesperson Code",
                              "Campaign No.", "Posting Description", '')
                        else
                            SegManagement.LogDocument(
                              6, "No.", 0, 0, Database::Customer, "Sell-to Customer No.", "Salesperson Code",
                              "Campaign No.", "Posting Description", '');

                //FN ROP 03.07.18...
                Clear(Customer_GT);
                if Customer_GT.Get("Sell-to Customer No.") then;

                // ...FN ROP 03.07.18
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
                    }
                    field("Log Interaction"; LogInteraction)
                    {
                        ApplicationArea = All;
                        Caption = 'Log Interaction';
                        Enabled = LogInteractionEnable;
                        ToolTip = 'Specifies whether to log interaction.';
                    }
                    field(PrintMatrix; PrintMatrix_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Print Matrix';
                        ToolTip = 'Specifies whether to print the matrix.';

                        trigger OnValidate()
                        begin
                            if not PrintMatrix_G then begin
                                PrintAllSizes_G := false;
                                CompressSizes_G := false;//FN ROP 21.06.18
                            end;
                        end;
                    }
                    field(PrintAllSizes; PrintAllSizes_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Print All Sizes';
                        Editable = PrintMatrix_G;
                        ToolTip = 'Specifies whether to print all sizes.';

                        trigger OnValidate()
                        begin
                            //FN ROP 21.06.18...
                            if PrintAllSizes_G then
                                CompressSizes_G := false;
                            // ...FN ROP 21.06.18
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
                        ToolTip = 'Specifies whether to print reference size.';
                    }
                    field(PrintLogo; PrintLogo_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Print Logo';
                        ToolTip = 'Specifies whether to print the logo.';
                    }
                    field(PrintItemPicture; PrintItemPicture_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Print Item Picture';
                        ToolTip = 'Specifies whether to print the item picture.';
                    }
                    field(PrintEpostLayout; UseEpostLayout_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Use E-Post Layout';
                        ToolTip = 'Specifies whether to use E-Post layout.';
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
            LogInteraction := SegManagement.FindInteractionTemplateCode(Enum::"Interaction Log Entry Document Type"::"Sales Cr. Memo") <> '';
            LogInteractionEnable := LogInteraction;
            PrintReferenceSize_G := true;//FN ROP 03.07.18
        end;
    }

    labels
    {
    }

    trigger OnInitReport()
    begin
        GLSetup.Get();
        SalesSetup.Get();
        CompanyInfo.Get();

        // FN TB 01.07.14 ...
        if SalesSetup."Logo Position on Documents" = SalesSetup."Logo Position on Documents"::"No Logo" then
            PrintLogo_G := false;
        // ... FN TB 01.07.14
    end;

    trigger OnPreReport()
    begin
        if not CurrReport.UseRequestPage() then
            InitLogInteraction();

        //beterna LS 20.06.2018...
        if PrintLogo_G then
            FashionLayoutMgt_GC.SetLogoPosition(SalesSetup."Logo Position on Documents",
                                                CompanyInfo3, CompanyInfo1, CompanyInfo2);
        //...beterna LS 20.06.2018 statt:
        // FN TB 01.07.14 ...
        // if PrintLogo_G then
        //  case SalesSetup."Logo Position on Documents" of
        //    SalesSetup."Logo Position on Documents"::"No Logo":;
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
        // // ... FN TB 01.07.14

        CurrReportNo := Report::"BET FN Sales Credit Memo FN";
    end;

    var
        TempTenantMediaFooter_GTT: Record "Tenant Media" temporary;
        TempPrintMatrixContainerEntry_GTT: Record "BET FN Print Matrix Cntr Ent" temporary;
        TempPrintMatrixContainer_GTT: Record "BET FN Print Matrix Container" temporary;
        TempTariffNoContainer_GTT: Record "BET FN Print Matrix Container" temporary;
        CompanyInfo: Record "Company Information";
        CompanyInfo1: Record "Company Information";
        CompanyInfo2: Record "Company Information";
        CompanyInfo3: Record "Company Information";
        CurrExchRate: Record "Currency Exchange Rate";
        Customer_GT: Record Customer;
        DimSetEntry1: Record "Dimension Set Entry";
        DimSetEntry2: Record "Dimension Set Entry";
        // Text000: Label 'Salesperson';
        // Text001: Label 'Total %1';
        // Text002: Label 'Total %1 Incl. VAT';
        GLSetup: Record "General Ledger Setup";
        Item_GT: Record Item;
        RespCenter: Record "Responsibility Center";
        SalesSetup: Record "Sales & Receivables Setup";
        SalesCrMemoLine_GT: Record "Sales Cr.Memo Line";
        SalesPurchPerson: Record "Salesperson/Purchaser";
        TempSalesShipmentBuffer: Record "Sales Shipment Buffer" temporary;
        TempTenantMedia_GTT: Record "Tenant Media" temporary;
        TempVATAmountLine: Record "VAT Amount Line" temporary;
        VATClause: Record "VAT Clause";
        FashionLayoutMgt_GC: Codeunit "BET FN Fashion Layout Mgt";
        MatrixMgt_GC: Codeunit "BET FN Matrix Mgt";
        FormatAddr: Codeunit "Format Address";
        FormatDocument: Codeunit "Format Document";
        SalesCrMemoCountPrinted: Codeunit "Sales Cr. Memo-Printed";
        SegManagement: Codeunit SegManagement;
        TempBlob_GC: Codeunit "Temp Blob";
        CompressSizes_G: Boolean;
        Continue: Boolean;
        FirstComment_G: Boolean;
        LogInteraction: Boolean;
        LogInteractionEnable: Boolean;
        MoreLines: Boolean;
        PrintAllSizes_G: Boolean;
        PrintFourthMatrixLine_G: Boolean;
        PrintItemPicture_G: Boolean;
        PrintLogo_G: Boolean;
        PrintMatrix_G: Boolean;
        PrintNonItemDiscountCaption_G: Boolean;
        PrintNonItemLineCaptions_G: Boolean;
        PrintReferenceSize_G: Boolean;
        PrintSecondMatrixLine_G: Boolean;
        PrintThirdMatrixLine_G: Boolean;
        ShowInternalInfo: Boolean;
        ShowShippingAddr: Boolean;
        UseEpostLayout_G: Boolean;
        UseFooterPicture: Boolean;
        CurrencyCode_G: Code[10];
        ReportNo_G: Code[20];
        PostedReceiptDate: Date;
        CalculatedExchRate: Decimal;
        NNC_TotalAmount: Decimal;
        NNC_TotalAmountInclVat: Decimal;
        NNC_TotalInvDiscAmount: Decimal;
        NNC_TotalLineAmount: Decimal;
        TotalQty_G: Decimal;
        VALVATAmountLCY: Decimal;
        VALVATBaseLCY: Decimal;
        CurrReportNo: Integer;
        FirstValueEntryNo: Integer;
        NextEntryNo: Integer;
        NoOfCopies: Integer;
        NoOfLoops: Integer;
        AmountCaptionLbl: Label 'Amount';
        AmountLbl: Label 'Amount';
        AppliesToLbl: Label '(Applies to %1 %2)', Comment = '%1 %2';
        BillToCustLbl: Label 'Bill-to Customer No.';
        ColourLbl: Label 'Colour';
        CompanyInfoBankAccNoCaptionLbl: Label 'Account No.';
        CompanyInfoBankNameCaptionLbl: Label 'Bank';
        CompanyInfoFaxNoCaptionLbl: Label 'Fax No.';
        CompanyInfoGiroNoCaptionLbl: Label 'Giro No.';
        CompanyInfoPhoneNoCaptionLbl: Label 'Phone No.';
        CompanyInfoRegNoCaptionLbl: Label 'Reg. No.';
        CompanyInfoVATRegNoCaptionLbl: Label 'VAT Reg. No.';
        CopyLbl: Label 'COPY';
        DESalesHeaderNoLbl: Label 'Corrective Invoice No.';
        DescriptionLbl: Label 'Description';
        DiscLbl: Label 'Disc. %';
        DiscountCaptionLbl: Label 'Disc. %';
        DocCreditMemoLbl: Label 'Sales - Credit Memo %1', Comment = 'Substitute %1 can be COPY or blank';
        DocCreditMemoPrepmtLbl: Label 'Sales - Prepmt. Credit Memo %1', Comment = 'Substitute %1 can be COPY or blank';
        DocDELbl: Label 'Sales - Credit Memo %1', Comment = 'Subsitute %1 can be COPY or blank';
        DocDEPrepmtLbl: Label 'Sales - Prepmt. Credit Memo %1', Comment = 'Substitute %1 can be COPY or blank';
        DocumentDateCaptionLbl: Label 'Document Date';
        EMailCaptionLbl: Label 'E-Mail';
        ExchangeRateLbl: Label 'Exchange rate: %1/%2', Comment = '%1 %2';
        HeaderDimCaptionLbl: Label 'Header Dimensions';
        HomePageCaptionLbl: Label 'Home Page';
        InvDiscAmtCaptionLbl: Label 'Invoice Discount Amount';
        InvDiscBaseAmtCaptionLbl: Label 'Invoice Discount Base Amount';
        InvoiceDiscoutAmountCaptionLbl: Label 'Invoice Discount Amount';
        ItemRefNoLbl: Label 'Item Reference No.';
        LineAmtCaptionLbl: Label 'Line Amount';
        LineDimensionsCaptionLbl: Label 'Line Dimensions';
        LocLbl: Label 'Loc';
        NumberLbl: Label 'No.';
        PageCaptionCapLbl: Label 'Page %1 of %2', Comment = '%1 %2';
        PaymentDiscountVATCaptionLbl: Label 'Payment Discount on VAT';
        PostedReceiptDateCaptionLbl: Label 'Receipt Date';
        PostingDateCaptionLbl: Label 'Posting Date';
        PriceLbl: Label 'Price';
        PricesInclVatLbl: Label 'Prices Including VAT';
        QtyLbl: Label 'Qty';
        QuantityLbl: Label 'Quantity';
        RcptDateLbl: Label 'Rcpt. Date';
        ReturnOrderNoLbl: Label 'Return Order No.';
        ReturnReceiptLbl: Label 'Return Receipt';
        SalesHeaderNoLbl: Label 'Credit Memo No.';
        SalesPurchPersonCodeLbl: Label 'Salesperson';
        SalesPurchPersonEmailLbl: Label 'Email';
        SalesPurchPersonPhoneNoLbl: Label 'Phone No.';
        SellToCustNoLbl: Label 'Sell-to Customer No.';
        ShiptoAddressCaptionLbl: Label 'Ship-to Address';
        SizeLbl: Label 'Size';
        SrLbl: Label 'SR';
        SubtotalCaptionLbl: Label 'Subtotal';
        TotalCaptionLbl: Label 'Total';
        TotalLbl: Label 'Total';
        TotalQuantityLbl: Label 'Total Quantity';
        UnitPriceCaptionLbl: Label 'Price';
        UomLbl: Label 'UOM';
        VATAmountCaptionLbl: Label 'VAT Amount';
        VATAmtLineVATCaptionLbl: Label 'VAT %';
        VATAmtSpecificationCaptionLbl: Label 'VAT Amount Specification';
        VATBaseCaptionLbl: Label 'VAT Base';
        VATClausesLbl: Label 'VAT Clause';
        VATIdentifierCaptionLbl: Label 'VAT Identifier';
        VatIdentifierLbl: Label 'VAT Identifier';
        VatRegNoLbl: Label 'VAT Registration No.';
        YourRefLbl: Label 'Your Reference';
        CopyText: Text[30];
        SalesPersonText: Text[30];
        SalesPurchPersonPhoneNo: Text[30];
        AppliedToText: Text[40];
        CompanyAddr: array[8] of Text[50];
        CustAddr: array[8] of Text[50];
        FooterArray_G: array[4, 4] of Text[50];
        ShipToAddr: array[8] of Text[50];
        SizeFromComment_G: Text[50];
        TotalExclVATText: Text[50];
        TotalInclVATText: Text[50];
        TotalText: Text[50];
        VALExchRate: Text[50];
        OldDimText: Text[75];
        ReferenceText: Text[80];
        ReturnOrderNoText: Text[80];
        SalesPurchPersonEmail: Text[80];
        VALSpecLCYHeader: Text[80];
        VATNoText: Text[80];
        DimText: Text[120];

    /// <summary>
    /// InitLogInteraction.
    /// </summary>
    procedure InitLogInteraction()
    begin
        LogInteraction := SegManagement.FindInteractionTemplateCode(Enum::"Interaction Log Entry Document Type"::"Sales Cr. Memo") <> '';
    end;

    /// <summary>
    /// FindPostedShipmentDate.
    /// </summary>
    /// <returns>Return value of type Date.</returns>
    procedure FindPostedShipmentDate(): Date
    var
        ReturnReceiptHeader: Record "Return Receipt Header";
        TempSalesShipmentBuffer2: Record "Sales Shipment Buffer" temporary;
    begin
        NextEntryNo := 1;
        if "Sales Cr.Memo Line"."Return Receipt No." <> '' then
            if ReturnReceiptHeader.Get("Sales Cr.Memo Line"."Return Receipt No.") then
                exit(ReturnReceiptHeader."Posting Date");
        if "Sales Cr.Memo Header"."Return Order No." = '' then
            exit("Sales Cr.Memo Header"."Posting Date");

        case "Sales Cr.Memo Line".Type of
            "Sales Cr.Memo Line".Type::Item:
                GenerateBufferFromValueEntry("Sales Cr.Memo Line");
            "Sales Cr.Memo Line".Type::"G/L Account", "Sales Cr.Memo Line".Type::Resource,
          "Sales Cr.Memo Line".Type::"Charge (Item)", "Sales Cr.Memo Line".Type::"Fixed Asset":
                GenerateBufferFromShipment("Sales Cr.Memo Line");
            "Sales Cr.Memo Line".Type::" ":
                exit(0D);
        end;

        TempSalesShipmentBuffer.Reset();
        TempSalesShipmentBuffer.SetRange("Document No.", "Sales Cr.Memo Line"."Document No.");
        TempSalesShipmentBuffer.SetRange("Line No.", "Sales Cr.Memo Line"."Line No.");

        if TempSalesShipmentBuffer.Find('-') then begin
            TempSalesShipmentBuffer2 := TempSalesShipmentBuffer;
            if TempSalesShipmentBuffer.Next() = 0 then begin
                TempSalesShipmentBuffer.Get(TempSalesShipmentBuffer2."Document No.", TempSalesShipmentBuffer2."Line No.", TempSalesShipmentBuffer2."Entry No.");
                TempSalesShipmentBuffer.Delete();
                exit(TempSalesShipmentBuffer2."Posting Date");
            end;
            TempSalesShipmentBuffer.CalcSums(Quantity);
            if TempSalesShipmentBuffer.Quantity <> "Sales Cr.Memo Line".Quantity then begin
                TempSalesShipmentBuffer.DeleteAll();
                exit("Sales Cr.Memo Header"."Posting Date");
            end;
        end else
            exit("Sales Cr.Memo Header"."Posting Date");
    end;

    /// <summary>
    /// GenerateBufferFromValueEntry.
    /// </summary>
    /// <param name="SalesCrMemoLine2">Record "Sales Cr.Memo Line".</param>
    procedure GenerateBufferFromValueEntry(SalesCrMemoLine2: Record "Sales Cr.Memo Line")
    var
        ItemLedgerEntry: Record "Item Ledger Entry";
        ValueEntry: Record "Value Entry";
        Quantity: Decimal;
        TotalQuantity: Decimal;
    begin
        TotalQuantity := SalesCrMemoLine2."Quantity (Base)";
        ValueEntry.SetCurrentKey("Document No.");
        ValueEntry.SetRange("Document No.", SalesCrMemoLine2."Document No.");
        ValueEntry.SetRange("Posting Date", "Sales Cr.Memo Header"."Posting Date");
        ValueEntry.SetRange("Item Charge No.", '');
        ValueEntry.SetFilter("Entry No.", '%1..', FirstValueEntryNo);
        if ValueEntry.Find('-') then
            repeat
                if ItemLedgerEntry.Get(ValueEntry."Item Ledger Entry No.") then begin
                    if SalesCrMemoLine2."Qty. per Unit of Measure" <> 0 then
                        Quantity := ValueEntry."Invoiced Quantity" / SalesCrMemoLine2."Qty. per Unit of Measure"
                    else
                        Quantity := ValueEntry."Invoiced Quantity";
                    AddBufferEntry(
                      SalesCrMemoLine2,
                      -Quantity,
                      ItemLedgerEntry."Posting Date");
                    TotalQuantity := TotalQuantity - ValueEntry."Invoiced Quantity";
                end;
                FirstValueEntryNo := ValueEntry."Entry No." + 1;
            until (ValueEntry.Next() = 0) or (TotalQuantity = 0);
    end;

    /// <summary>
    /// GenerateBufferFromShipment.
    /// </summary>
    /// <param name="SalesCrMemoLine">Record "Sales Cr.Memo Line".</param>
    procedure GenerateBufferFromShipment(SalesCrMemoLine: Record "Sales Cr.Memo Line")
    var
        ReturnReceiptHeader: Record "Return Receipt Header";
        ReturnReceiptLine: Record "Return Receipt Line";
        SalesCrMemoHeader: Record "Sales Cr.Memo Header";
        SalesCrMemoLine2: Record "Sales Cr.Memo Line";
        Quantity: Decimal;
        TotalQuantity: Decimal;
    begin
        TotalQuantity := 0;
        SalesCrMemoHeader.SetCurrentKey("Return Order No.");
        SalesCrMemoHeader.SetFilter("No.", '..%1', "Sales Cr.Memo Header"."No.");
        SalesCrMemoHeader.SetRange("Return Order No.", "Sales Cr.Memo Header"."Return Order No.");
        if SalesCrMemoHeader.Find('-') then
            repeat
                SalesCrMemoLine2.SetRange("Document No.", SalesCrMemoHeader."No.");
                SalesCrMemoLine2.SetRange("Line No.", SalesCrMemoLine."Line No.");
                SalesCrMemoLine2.SetRange(Type, SalesCrMemoLine.Type);
                SalesCrMemoLine2.SetRange("No.", SalesCrMemoLine."No.");
                SalesCrMemoLine2.SetRange("Unit of Measure Code", SalesCrMemoLine."Unit of Measure Code");
                if SalesCrMemoLine2.Find('-') then
                    repeat
                        TotalQuantity := TotalQuantity + SalesCrMemoLine2.Quantity;
                    until SalesCrMemoLine2.Next() = 0;
            until SalesCrMemoHeader.Next() = 0;

        ReturnReceiptLine.SetCurrentKey("Return Order No.", "Return Order Line No.");
        ReturnReceiptLine.SetRange("Return Order No.", "Sales Cr.Memo Header"."Return Order No.");
        ReturnReceiptLine.SetRange("Return Order Line No.", SalesCrMemoLine."Line No.");
        ReturnReceiptLine.SetRange("Line No.", SalesCrMemoLine."Line No.");
        ReturnReceiptLine.SetRange(Type, SalesCrMemoLine.Type);
        ReturnReceiptLine.SetRange("No.", SalesCrMemoLine."No.");
        ReturnReceiptLine.SetRange("Unit of Measure Code", SalesCrMemoLine."Unit of Measure Code");
        ReturnReceiptLine.SetFilter(Quantity, '<>%1', 0);

        if ReturnReceiptLine.Find('-') then
            repeat
                if "Sales Cr.Memo Header"."Get Return Receipt Used" then
                    CorrectShipment(ReturnReceiptLine);
                if Abs(ReturnReceiptLine.Quantity) <= Abs(TotalQuantity - SalesCrMemoLine.Quantity) then
                    TotalQuantity := TotalQuantity - ReturnReceiptLine.Quantity
                else begin
                    if Abs(ReturnReceiptLine.Quantity) > Abs(TotalQuantity) then
                        ReturnReceiptLine.Quantity := TotalQuantity;
                    Quantity :=
                      ReturnReceiptLine.Quantity - (TotalQuantity - SalesCrMemoLine.Quantity);

                    SalesCrMemoLine.Quantity := SalesCrMemoLine.Quantity - Quantity;
                    TotalQuantity := TotalQuantity - ReturnReceiptLine.Quantity;

                    if ReturnReceiptHeader.Get(ReturnReceiptLine."Document No.") then
                        AddBufferEntry(
                          SalesCrMemoLine,
                          -Quantity,
                          ReturnReceiptHeader."Posting Date");
                end;
            until (ReturnReceiptLine.Next() = 0) or (TotalQuantity = 0);
    end;

    /// <summary>
    /// CorrectShipment.
    /// </summary>
    /// <param name="ReturnReceiptLine">VAR Record "Return Receipt Line".</param>
    procedure CorrectShipment(var ReturnReceiptLine: Record "Return Receipt Line")
    var
        SalesCrMemoLine: Record "Sales Cr.Memo Line";
    begin
        SalesCrMemoLine.SetCurrentKey("Return Receipt No.", "Return Receipt Line No.");
        SalesCrMemoLine.SetRange("Return Receipt No.", ReturnReceiptLine."Document No.");
        SalesCrMemoLine.SetRange("Return Receipt Line No.", ReturnReceiptLine."Line No.");
        if SalesCrMemoLine.Find('-') then
            repeat
                ReturnReceiptLine.Quantity := ReturnReceiptLine.Quantity - SalesCrMemoLine.Quantity;
            until SalesCrMemoLine.Next() = 0;
    end;

    /// <summary>
    /// AddBufferEntry.
    /// </summary>
    /// <param name="SalesCrMemoLine">Record "Sales Cr.Memo Line".</param>
    /// <param name="QtyOnShipment">Decimal.</param>
    /// <param name="PostingDate">Date.</param>
    procedure AddBufferEntry(SalesCrMemoLine: Record "Sales Cr.Memo Line"; QtyOnShipment: Decimal; PostingDate: Date)
    begin
        TempSalesShipmentBuffer.SetRange("Document No.", SalesCrMemoLine."Document No.");
        TempSalesShipmentBuffer.SetRange("Line No.", SalesCrMemoLine."Line No.");
        TempSalesShipmentBuffer.SetRange("Posting Date", PostingDate);
        if TempSalesShipmentBuffer.Find('-') then begin
            TempSalesShipmentBuffer.Quantity := TempSalesShipmentBuffer.Quantity - QtyOnShipment;
            TempSalesShipmentBuffer.Modify();
            exit;
        end;

        TempSalesShipmentBuffer.Init();
        TempSalesShipmentBuffer."Document No." := SalesCrMemoLine."Document No.";
        TempSalesShipmentBuffer."Line No." := SalesCrMemoLine."Line No.";
        TempSalesShipmentBuffer."Entry No." := NextEntryNo;
        TempSalesShipmentBuffer.Type := SalesCrMemoLine.Type;
        TempSalesShipmentBuffer."No." := SalesCrMemoLine."No.";
        TempSalesShipmentBuffer.Quantity := -QtyOnShipment;
        TempSalesShipmentBuffer."Posting Date" := PostingDate;
        TempSalesShipmentBuffer.Insert();
        NextEntryNo := NextEntryNo + 1

    end;

    local procedure GetDocumentCaption(): Text
    var
        Caption: Text;
    begin
        if CompanyInfo."Country/Region Code" = 'DE' then begin
            if "Sales Cr.Memo Header"."Prepayment Credit Memo" then
                Caption := DocDEPrepmtLbl
            else
                Caption := DocDELbl;
        end else
            if "Sales Cr.Memo Header"."Prepayment Credit Memo" then
                Caption := DocCreditMemoPrepmtLbl
            else
                Caption := DocCreditMemoLbl;
        exit(StrSubstNo(Caption, CopyText));
    end;

    local procedure FormatAddressFields(var SalesCrMemoHeader: Record "Sales Cr.Memo Header")
    begin
        FormatAddr.GetCompanyAddr(SalesCrMemoHeader."Responsibility Center", RespCenter, CompanyInfo, CompanyAddr);
        FormatAddr.SalesCrMemoBillTo(CustAddr, SalesCrMemoHeader);
        ShowShippingAddr := FormatAddr.SalesCrMemoShipTo(ShipToAddr, CustAddr, SalesCrMemoHeader);

        //beterna LS 20.06.2018...
        if UseEpostLayout_G then
            CompressArray(CustAddr);
        //...beterna LS 20.06.2018
    end;

    local procedure FormatDocumentFields(SalesCrMemoHeader: Record "Sales Cr.Memo Header")
    var
        BETFNDocumentFooterSetup: Record "BET FN Document Footer Setup";
        CurrSalesPersText: Text[50];
        CurrCaption: Text[80];
    begin
        FashionLayoutMgt_GC.SetTotalLabels(SalesCrMemoHeader."Currency Code", TotalText, TotalInclVATText, TotalExclVATText, CurrencyCode_G);
        FashionLayoutMgt_GC.SetSalesPerson(SalesPurchPerson, SalesCrMemoHeader."Salesperson Code", CurrSalesPersText);
        SalesPersonText := CopyStr(CurrSalesPersText, 1, maxstrlen(SalesPersonText));

        FashionLayoutMgt_GC.GetDocumentFooterAsArrayOrPicture(CurrReportNo, SalesCrMemoHeader."Language Code", SalesCrMemoHeader."Sell-to Country/Region Code", FooterArray_G, TempTenantMediaFooter_GTT);

        GetSalesPersonData(SalesPurchPerson);
        ReturnOrderNoText := FormatDocument.SetText(SalesCrMemoHeader."Return Order No." <> '', ReturnOrderNoLbl);
        ReferenceText := FormatDocument.SetText(SalesCrMemoHeader."Your Reference" <> '', YourRefLbl);
        VATNoText := FormatDocument.SetText(SalesCrMemoHeader."VAT Registration No." <> '', VatRegNoLbl);
        CurrCaption := Format(StrSubstNo(AppliesToLbl, Format(SalesCrMemoHeader."Applies-to Doc. Type"), SalesCrMemoHeader."Applies-to Doc. No."));
        AppliedToText := CopyStr(FormatDocument.SetText(SalesCrMemoHeader."Applies-to Doc. No." <> '', CurrCaption), 1, MaxStrLen(AppliedToText));
        CopyText := CopyStr(FormatDocument.SetText(SalesCrMemoHeader."No. Printed" <> 0, CopyLbl), 1, MaxStrLen(CopyText));

        if FashionLayoutMgt_GC.GetDocumentFooterSetup(CurrReportNo, SalesCrMemoHeader."Language Code", SalesCrMemoHeader."Sell-to Country/Region Code", BETFNDocumentFooterSetup) then
            UseFooterPicture := BETFNDocumentFooterSetup.Type = BETFNDocumentFooterSetup.Type::Picture;
    end;

    local procedure GetSalesPersonData(Salesperson: Record "Salesperson/Purchaser")
    begin
        SalesPurchPersonPhoneNo := '';
        SalesPurchPersonEmail := '';
        SalesPurchPersonPhoneNo := Salesperson."Phone No.";
        SalesPurchPersonEmail := Salesperson."E-Mail";
    end;

    /// <summary>
    /// InitializeRequest.
    /// </summary>
    /// <param name="NewNoOfCopies">Integer.</param>
    /// <param name="NewShowInternalInfo">Boolean.</param>
    /// <param name="NewLogInteraction">Boolean.</param>
    procedure InitializeRequest(NewNoOfCopies: Integer; NewShowInternalInfo: Boolean; NewLogInteraction: Boolean)
    begin
        NoOfCopies := NewNoOfCopies;
        ShowInternalInfo := NewShowInternalInfo;
        LogInteraction := NewLogInteraction;
    end;

    local procedure GetDocumentNoLbl(): Text
    begin
        if CompanyInfo."Country/Region Code" = 'DE' then
            exit(DESalesHeaderNoLbl);
        exit(SalesHeaderNoLbl);
    end;

    local procedure CalcTempVATAmountLines(SalesCrMemoHeader_PT: Record "Sales Cr.Memo Header"; var TempVATAmountLine_PT: Record "VAT Amount Line")
    var
        SalesCrMemoLine_LT: Record "Sales Cr.Memo Line";
    begin
        // FN TB 01.07.14 ...
        TempVATAmountLine_PT.Reset();
        TempVATAmountLine_PT.DeleteAll();

        NNC_TotalLineAmount := 0;
        NNC_TotalInvDiscAmount := 0;
        NNC_TotalAmount := 0;
        NNC_TotalAmountInclVat := 0;

        SalesCrMemoLine_LT.SetRange(SalesCrMemoLine_LT."Document No.", SalesCrMemoHeader_PT."No.");
        if SalesCrMemoLine_LT.FindSet() then
            repeat
                TempVATAmountLine.Init();
                TempVATAmountLine."VAT Identifier" := SalesCrMemoLine_LT."VAT Identifier";
                TempVATAmountLine."VAT Calculation Type" := SalesCrMemoLine_LT."VAT Calculation Type";
                TempVATAmountLine."Tax Group Code" := SalesCrMemoLine_LT."Tax Group Code";
                TempVATAmountLine."VAT %" := SalesCrMemoLine_LT."VAT %";
                TempVATAmountLine."VAT Base" := SalesCrMemoLine_LT.Amount;
                TempVATAmountLine."Amount Including VAT" := SalesCrMemoLine_LT."Amount Including VAT";
                TempVATAmountLine."Line Amount" := SalesCrMemoLine_LT."Line Amount";
                if SalesCrMemoLine_LT."Allow Invoice Disc." then
                    TempVATAmountLine."Inv. Disc. Base Amount" := SalesCrMemoLine_LT."Line Amount";
                TempVATAmountLine."Invoice Discount Amount" := SalesCrMemoLine_LT."Inv. Discount Amount";
                TempVATAmountLine."VAT Clause Code" := SalesCrMemoLine_LT."VAT Clause Code";
                TempVATAmountLine.InsertLine();

                NNC_TotalLineAmount += SalesCrMemoLine_LT."Line Amount";
                NNC_TotalInvDiscAmount -= SalesCrMemoLine_LT."Inv. Discount Amount";
                NNC_TotalAmount += SalesCrMemoLine_LT.Amount;
                NNC_TotalAmountInclVat += SalesCrMemoLine_LT."Amount Including VAT";
            until SalesCrMemoLine_LT.Next() = 0;

        // ... FN TB 01.07.14
    end;

    /// <summary>
    /// FindPostedShipmentDateForMatrixLine.
    /// </summary>
    /// <param name="PrintMatrixContainer_PT">VAR Record "BET FN Print Matrix Container".</param>
    /// <param name="PrintMatrixContainerEntry_PT">VAR Record "BET FN Print Matrix Cntr Ent".</param>
    /// <returns>Return value of type Date.</returns>
    procedure FindPostedShipmentDateForMatrixLine(var PrintMatrixContainer_PT: Record "BET FN Print Matrix Container"; var PrintMatrixContainerEntry_PT: Record "BET FN Print Matrix Cntr Ent"): Date
    var
        ReturnReceiptHeader: Record "Return Receipt Header";
        TempSalesShipmentBuffer2: Record "Sales Shipment Buffer" temporary;
    begin
        // FN TB 01.07.14 ...
        NextEntryNo := 1;
        if PrintMatrixContainer_PT."Return Receipt No." <> '' then
            if ReturnReceiptHeader.Get(PrintMatrixContainer_PT."Return Receipt No.") then
                exit(ReturnReceiptHeader."Posting Date");
        if "Sales Cr.Memo Header"."Return Order No." = '' then
            exit("Sales Cr.Memo Header"."Posting Date");

        PrintMatrixContainerEntry_PT.SetRange("Entry No.", PrintMatrixContainer_PT."Entry No.");
        if PrintMatrixContainerEntry_PT.FindSet() then
            repeat
                case "Sales Cr.Memo Line".Type of
                    "Sales Cr.Memo Line".Type::Item:
                        GenerateBufferFromValueEntry("Sales Cr.Memo Line");
                    "Sales Cr.Memo Line".Type::"G/L Account", "Sales Cr.Memo Line".Type::Resource,
                  "Sales Cr.Memo Line".Type::"Charge (Item)", "Sales Cr.Memo Line".Type::"Fixed Asset":
                        GenerateBufferFromShipment("Sales Cr.Memo Line");
                    "Sales Cr.Memo Line".Type::" ":
                        exit(0D);
                end;
            until PrintMatrixContainerEntry_PT.Next() = 0;

        TempSalesShipmentBuffer.Reset();
        TempSalesShipmentBuffer.SetRange("Document No.", "Sales Cr.Memo Line"."Document No.");
        TempSalesShipmentBuffer.SetRange("Line No.", "Sales Cr.Memo Line"."Line No.");

        if TempSalesShipmentBuffer.Find('-') then begin
            TempSalesShipmentBuffer2 := TempSalesShipmentBuffer;
            if TempSalesShipmentBuffer.Next() = 0 then begin
                TempSalesShipmentBuffer.Get(TempSalesShipmentBuffer2."Document No.", TempSalesShipmentBuffer2."Line No.", TempSalesShipmentBuffer2."Entry No.");
                TempSalesShipmentBuffer.Delete();
                exit(TempSalesShipmentBuffer2."Posting Date");
            end;
            TempSalesShipmentBuffer.CalcSums(Quantity);
            if TempSalesShipmentBuffer.Quantity <> "Sales Cr.Memo Line".Quantity then begin
                TempSalesShipmentBuffer.DeleteAll();
                exit("Sales Cr.Memo Header"."Posting Date");
            end;
        end else
            exit("Sales Cr.Memo Header"."Posting Date");

        exit(0D);
        // ... FN TB 01.07.14
    end;
}

