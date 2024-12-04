/// <summary>
/// [fn-reports]
/// Modules: 
/// </summary>
report 5079406 "BET FN Purchase Credit Memo FN"
{
    // FN TB 11.07.14 Bericht 407 kopiert und angepasst
    // FN TB 12.08.14 Artikelbild wird jetzt aus Fashion-Dokumenten geholt
    // FN SF 17.04.15 Artikelnr2. schaltbar
    //         CLI 08.09.15 Ticket 533
    // FN      DP  05.01.16 Layoutanpassungen, Andruck von Beschreibung 2
    // BEDAV   HW  12.09.16 Picture als MediaSet
    // beterna ROP 18.06.18 #1141, Anp. Purch. Cr. Memo Hdr. - OnAfterGetRecord()
    // beterna LS  22.06.2018 : Code-Auslagerung, Footer, Layout Anpassungen
    // beterna ROP 29.06.2018 : #1139, Ländergrößen
    // beterna CLI 05.11.2018 #1087 PrintSize

    ApplicationArea = All;
    UsageCategory = None;
    DefaultLayout = RDLC;
    RDLCLayout = 'layout/PurchaseCreditMemoFN.rdlc';
    Caption = 'Purchase - Credit Memo';
    PreviewMode = PrintLayout;

    dataset
    {
        dataitem("Purch. Cr. Memo Hdr."; "Purch. Cr. Memo Hdr.")
        {
            DataItemTableView = sorting("No.");
            RequestFilterFields = "No.", "Buy-from Vendor No.", "No. Printed";
            RequestFilterHeading = 'Posted Purchase Cr. Memo';
            column(No_PurchCrMemoHdr; "No.")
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
                    column(DocumentCaption; StrSubstNo(DocumentCaption(), CopyText))
                    {
                    }
                    column(VendAddr1; VendAddr[1])
                    {
                    }
                    column(CompanyAddr1; CompanyAddr[1])
                    {
                    }
                    column(VendAddr2; VendAddr[2])
                    {
                    }
                    column(CompanyAddr2; CompanyAddr[2])
                    {
                    }
                    column(VendAddr3; VendAddr[3])
                    {
                    }
                    column(CompanyAddr3; CompanyAddr[3])
                    {
                    }
                    column(VendAddr4; VendAddr[4])
                    {
                    }
                    column(CompanyAddr4; CompanyAddr[4])
                    {
                    }
                    column(VendAddr5; VendAddr[5])
                    {
                    }
                    column(CompanyInfoPhoneNo; CompanyInfo."Phone No.")
                    {
                    }
                    column(VendAddr6; VendAddr[6])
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
                    column(PaytoVendNo_PurchCrMemoHdr; "Purch. Cr. Memo Hdr."."Pay-to Vendor No.")
                    {
                    }
                    column(DocDate_PurchCrMemoHdr; "Purch. Cr. Memo Hdr."."Document Date")
                    {
                    }
                    column(VATNoText; VATNoText)
                    {
                    }
                    column(VATRegNo_PurchCrMemoHdr; "Purch. Cr. Memo Hdr."."VAT Registration No.")
                    {
                    }
                    column(PurchaserText; PurchaserText)
                    {
                    }
                    column(SalesPurchPersonName; SalesPurchPerson.Name)
                    {
                    }
                    column(AppliedToText; AppliedToText)
                    {
                    }
                    column(ReferenceText; ReferenceText)
                    {
                    }
                    column(YourReference_PurchCrMemoHdr; "Purch. Cr. Memo Hdr."."Your Reference")
                    {
                    }
                    column(VendAddr7; VendAddr[7])
                    {
                    }
                    column(VendAddr8; VendAddr[8])
                    {
                    }
                    column(CompanyAddr5; CompanyAddr[5])
                    {
                    }
                    column(CompanyAddr6; CompanyAddr[6])
                    {
                    }
                    column(PostingDate_PurchCrMemoHdr; "Purch. Cr. Memo Hdr."."Posting Date")
                    {
                    }
                    column(ReturnOrderNo_PurchCrMemoHdr; "Purch. Cr. Memo Hdr."."Return Order No.")
                    {
                    }
                    column(ReturnOrderNoText; ReturnOrderNoText)
                    {
                    }
                    column(FormattedPricesInclVAT_PurchCrMemoHdr; Format("Purch. Cr. Memo Hdr."."Prices Including VAT"))
                    {
                    }
                    column(RegNoText; RegNoText)
                    {
                    }
                    column(RegNo_PurchCrMemoHdr; "Purch. Cr. Memo Hdr."."Registration No.")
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
                    column(BankAccountNoCaption; BankAccountNoCaptionLbl)
                    {
                    }
                    column(PurchCrMemoNoCaption; PurchCrMemoNoCaptionLbl)
                    {
                    }
                    column(PostingDateCaption; PostingDateCaptionLbl)
                    {
                    }
                    column(PaytoVendNo_PurchCrMemoHdrCaption; "Purch. Cr. Memo Hdr.".FieldCaption("Pay-to Vendor No."))
                    {
                    }
                    column(PricesInclVAT_PurchCrMemoHdrCaption; "Purch. Cr. Memo Hdr.".FieldCaption("Prices Including VAT"))
                    {
                    }
                    column(HomePageCaption; HomePageCaptionLbl)
                    {
                    }
                    column(EMailCaption; EMailCaptionLbl)
                    {
                    }
                    column(DocumentDateCaption; DocumentDateCaptionLbl)
                    {
                    }
                    column(PageCaption; PageCaptionLbl)
                    {
                    }
                    column(Picture_CompanyInfo; CompanyInfo.Picture)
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
                    DataItemLinkReference = "Purch. Cr. Memo Hdr.";
                    DataItemTableView = sorting(Number) where(Number = filter(1 ..));
                    column(DimText_DimensionLoop1; DimText)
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
                            OldDimText := CopyStr(DimText, 1, 75);
                            if DimText = '' then
                                DimText := StrSubstNo('%1 %2', DimSetEntry1."Dimension Code", DimSetEntry1."Dimension Value Code")
                            else
                                DimText :=
                                  CopyStr(StrSubstNo(
                                    '%1, %2 %3', DimText,
                                    DimSetEntry1."Dimension Code", DimSetEntry1."Dimension Value Code"), 1, 120);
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
                dataitem("Purch. Comment Line"; "Purch. Comment Line")
                {
                    DataItemLink = "No." = field("No.");
                    DataItemLinkReference = "Purch. Cr. Memo Hdr.";
                    DataItemTableView = sorting("Document Type", "No.", "Document Line No.", "Line No.") where("Document Type" = const("Posted Credit Memo"), "Document Line No." = const(0));
                    column(LineNo_PurchCommentLine; "Line No.")
                    {
                    }
                    column(Comment_PurchCommentLine; Comment)
                    {
                    }
                }
                dataitem("Purch. Cr. Memo Line"; "Purch. Cr. Memo Line")
                {
                    DataItemLink = "Document No." = field("No.");
                    DataItemLinkReference = "Purch. Cr. Memo Hdr.";
                    DataItemTableView = sorting("Document No.", "Line No.");
                    column(AllowInvDiscount; AllowInvDiscount)
                    {
                    }
                    column(PricesIncludingVAT; PricesIncludingVAT)
                    {
                    }
                    column(Type_PurchCrMemoLine; Format("Purch. Cr. Memo Line".Type, 0, 2))
                    {
                    }
                    column(PurCrMemHdrVATBasDiscount; "Purch. Cr. Memo Hdr."."VAT Base Discount %")
                    {
                    }
                    column(VATAmountText; VATAmountText)
                    {
                    }
                    column(Amt_PurchCrMemoLineLine; "Line Amount")
                    {
                        AutoFormatExpression = "Purch. Cr. Memo Line".GetCurrencyCode();
                        AutoFormatType = 1;
                    }
                    column(Description_PurchCrMemoLine; Description + "Description 2")
                    {
                    }
                    column(No_PurchCrMemoLine; ReportItemNo_G)
                    {
                    }
                    column(Quantity_PurchCrMemoLine; Quantity)
                    {
                    }
                    column(UOM_PurchCrMemoLine; "Unit of Measure")
                    {
                    }
                    column(DirectUnitCost_PurchCrMemoLine; "Direct Unit Cost")
                    {
                        AutoFormatExpression = "Purch. Cr. Memo Line".GetCurrencyCode();
                        AutoFormatType = 2;
                    }
                    column(LineDisc_PurchCrMemoLine; "Line Discount %")
                    {
                    }
                    column(AllowInvDisc_PurchCrMemoLine; "Allow Invoice Disc.")
                    {
                    }
                    column(VATIdent_PurchCrMemoLine; "VAT Identifier")
                    {
                    }
                    column(InvDiscountAmount; -"Inv. Discount Amount")
                    {
                        AutoFormatExpression = "Purch. Cr. Memo Line".GetCurrencyCode();
                        AutoFormatType = 1;
                    }
                    column(TotalText; TotalText)
                    {
                    }
                    column(Amount_PurchCrMemoLine; Amount)
                    {
                        AutoFormatExpression = "Purch. Cr. Memo Line".GetCurrencyCode();
                        AutoFormatType = 1;
                    }
                    column(TotalExclVATText; TotalExclVATText)
                    {
                    }
                    column(TotalInclVATText; TotalInclVATText)
                    {
                    }
                    column(Amount_PurchCrMemoLineIncludingVAT; "Amount Including VAT")
                    {
                        AutoFormatExpression = "Purch. Cr. Memo Line".GetCurrencyCode();
                        AutoFormatType = 1;
                    }
                    column(AmountIncludingVATAmount; "Amount Including VAT" - Amount)
                    {
                        AutoFormatExpression = "Purch. Cr. Memo Line".GetCurrencyCode();
                        AutoFormatType = 1;
                    }
                    column(VATAmtLineVATAmtText; TempVATAmountLine_GTT.VATAmountText())
                    {
                    }
                    column(LineNo_PurchCrMemoLine; "Line No.")
                    {
                    }
                    column(TotalSubTotal; TotalSubTotal)
                    {
                        AutoFormatExpression = "Purch. Cr. Memo Hdr."."Currency Code";
                        AutoFormatType = 1;
                    }
                    column(TotalInvoiceDiscountAmt; TotalInvoiceDiscountAmount)
                    {
                        AutoFormatExpression = "Purch. Cr. Memo Hdr."."Currency Code";
                        AutoFormatType = 1;
                    }
                    column(TotalAmount; TotalAmount)
                    {
                        AutoFormatExpression = "Purch. Cr. Memo Hdr."."Currency Code";
                        AutoFormatType = 1;
                    }
                    column(TotalAmountInclVAT; TotalAmountInclVAT)
                    {
                        AutoFormatExpression = "Purch. Cr. Memo Hdr."."Currency Code";
                        AutoFormatType = 1;
                    }
                    column(TotalAmountVAT; TotalAmountVAT)
                    {
                        AutoFormatExpression = "Purch. Cr. Memo Hdr."."Currency Code";
                        AutoFormatType = 1;
                    }
                    column(TotalPaymentDiscountOnVAT; TotalPaymentDiscountOnVAT)
                    {
                        AutoFormatType = 1;
                    }
                    column(DirectUnitCostCaption; DirectUnitCostCaptionLbl)
                    {
                    }
                    column(DiscountCaption; DiscLbl)
                    {
                    }
                    column(AmountCaption; AmountCaptionLbl)
                    {
                    }
                    column(SubtotalCaption; SubtotalCaptionLbl)
                    {
                    }
                    column(PaymentDiscAmtCaption; PaymentDiscAmtCaptionLbl)
                    {
                    }
                    column(Description_PurchCrMemoLineCaption; FieldCaption(Description))
                    {
                    }
                    column(No_PurchCrMemoLineCaption; FieldCaption("No."))
                    {
                    }
                    column(Quantity_PurchCrMemoLineCaption; FieldCaption(Quantity))
                    {
                    }
                    column(UOM_PurchCrMemoLineCaption; FieldCaption("Unit of Measure"))
                    {
                    }
                    column(AllowInvDisc_PurchCrMemoLineCaption; FieldCaption("Allow Invoice Disc."))
                    {
                    }
                    column(VATIdent_PurchCrMemoLineCaption; FieldCaption("VAT Identifier"))
                    {
                    }
                    column(InvDiscountAmountCaption; InvDiscountAmountCaptionLbl)
                    {
                    }
                    column(PricesInclVAT_PurchCrMemoHdr; "Purch. Cr. Memo Hdr."."Prices Including VAT")
                    {
                    }
                    column(Picture_Item; TempTenantMedia_GTT.Content)
                    {
                    }
                    column(SizeRun_PurchCrMemoLineCaption; SrLbl)
                    {
                    }
                    column(SizeRun_PurchCrMemoLine; "BET FN Size Run" + MatrixMgt_GC.GetSizeRunExtensionTranslationByCountry("BET FN Size Run", Vendor_GT."Country/Region Code", PrintReferenceSize_G))
                    {
                    }
                    column(Size_PurchCrMemoLineCaption; FieldCaption("BET FN Size"))
                    {
                    }
                    column(Size_PurchCrMemoLine; MatrixMgt_GC.GetSizeTranslationByCountry("BET FN Size Run", "BET FN Size", Vendor_GT."Country/Region Code", PrintReferenceSize_G))
                    {
                    }
                    column(Colour_PurchCrMemoLineCaption; ColourLbl)
                    {
                    }
                    column(Colour_PurchCrMemoLine; "BET FN Colour")
                    {
                    }
                    column(ColourDescription_PurchCrMemoLine; "BET FN Colour Description")
                    {
                    }
                    column(PrintDescr2_G; PrintDescr2_G)
                    {
                    }
                    column(ItemRef_Caption; ItemReferenceNoCaption_G)
                    {
                    }
                    column(ItemRefNo_PurchCrMemoLine; "Purch. Cr. Memo Line"."Item Reference No.")
                    {
                    }
                    dataitem(DimensionLoop2; "Integer")
                    {
                        DataItemTableView = sorting(Number) where(Number = filter(1 ..));
                        column(DimText_DimensionLoop2; DimText)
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
                                OldDimText := CopyStr(DimText, 1, 75);
                                if DimText = '' then
                                    DimText := StrSubstNo('%1 %2', DimSetEntry2."Dimension Code", DimSetEntry2."Dimension Value Code")
                                else
                                    DimText :=
                                      CopyStr(StrSubstNo(
                                        '%1, %2 %3', DimText,
                                        DimSetEntry2."Dimension Code", DimSetEntry2."Dimension Value Code"), 1, 120);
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

                            DimSetEntry2.SetRange("Dimension Set ID", "Purch. Cr. Memo Line"."Dimension Set ID");
                        end;
                    }
                    dataitem("Purch. Comment Line 2"; "Purch. Comment Line")
                    {
                        DataItemLink = "No." = field("No."), "Document Line No." = field("Line No.");
                        DataItemTableView = sorting("Document Type", "No.", "Document Line No.", "Line No.") where("Document Type" = const("Posted Credit Memo"));
                        column(LineNo_PurchCommentLine2; "Line No.")
                        {
                        }
                        column(Comment_PurchCommentLine2; Comment)
                        {
                        }
                    }

                    trigger OnAfterGetRecord()
                    var
                        SizesAssigned_LT: Record "BET FN Sizes Assigned";
                        FashionDocumentMgt_LT: Codeunit "BET FN Fashion Document Mgt";
                        RecRef_LTR: RecordRef;
                        InStream_L: InStream;
                        OutStream_L: OutStream;
                    begin
                        if (Type = Type::"G/L Account") and (not ShowInternalInfo) then
                            "No." := '';

                        TempVATAmountLine_GTT.Init();
                        TempVATAmountLine_GTT."VAT Identifier" := "Purch. Cr. Memo Line"."VAT Identifier";
                        TempVATAmountLine_GTT."VAT Calculation Type" := "VAT Calculation Type";
                        TempVATAmountLine_GTT."Tax Group Code" := "Tax Group Code";
                        TempVATAmountLine_GTT."Use Tax" := "Use Tax";
                        TempVATAmountLine_GTT."VAT %" := "VAT %";
                        TempVATAmountLine_GTT."VAT Base" := Amount;
                        TempVATAmountLine_GTT."Amount Including VAT" := "Amount Including VAT";
                        TempVATAmountLine_GTT."Line Amount" := "Line Amount";
                        if "Allow Invoice Disc." then
                            TempVATAmountLine_GTT."Inv. Disc. Base Amount" := "Line Amount";
                        TempVATAmountLine_GTT."Invoice Discount Amount" := "Inv. Discount Amount";
                        TempVATAmountLine_GTT.InsertLine();

                        AllowInvDiscount := Format("Purch. Cr. Memo Line"."Allow Invoice Disc.");

                        TotalSubTotal += "Line Amount";
                        TotalInvoiceDiscountAmount -= "Inv. Discount Amount";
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
                                    if FashionDocumentMgt_LT.GetPictureForRecord(TempBlob_GC, RecRef_LTR) then begin
                                        TempBlob_GC.CreateInStream(InStream_L);
                                        TempTenantMedia_GTT.Content.CreateOutStream(OutStream_L);
                                        CopyStream(OutStream_L, InStream_L);
                                    end;
                                end;
                        // ... FN TB 12.08.14

                        // FN TB 11.07.14 ...
                        if SizesAssigned_LT.Get("BET FN Size Run", "BET FN Size") then
                            if SizesAssigned_LT."Print Size" <> '' then
                                "BET FN Size" := SizesAssigned_LT."Print Size";
                        // ... FN TB 11.07.14

                        ReportItemNo_G := FashionLayoutMgt_GC.GetItemNo("Purch. Cr. Memo Line"."No."); //BEDAV SF 17.04.15

                        PrintDescr2_G := "Purch. Cr. Memo Line".Type = "Purch. Cr. Memo Line".Type::"G/L Account";//FN DP  05.01.16
                    end;

                    trigger OnPreDataItem()
                    var
                        PurchCrMemoLine: Record "Purch. Cr. Memo Line";
                        VATIdentifier: Code[20];
                        VatAmountTxt: Label 'VAT Amount';
                        VatTxt: Label '%1% VAT', Comment = '%1';
                    begin
                        // FN TB 11.07.14 ...
                        if PrintMatrix_G then
                            CurrReport.Break();

                        // aus OnAfterGetRecord von Copyloop verschoben
                        TotalSubTotal := 0;
                        TotalInvoiceDiscountAmount := 0;
                        TotalAmount := 0;
                        TotalAmountVAT := 0;
                        TotalAmountInclVAT := 0;
                        TotalPaymentDiscountOnVAT := 0;
                        // ... FN TB 11.07.14

                        TempVATAmountLine_GTT.DeleteAll();
                        MoreLines := Find('+');
                        while MoreLines and (Description = '') and ("No." = '') and (Quantity = 0) and (Amount = 0) do
                            MoreLines := Next(-1) <> 0;
                        if not MoreLines then
                            CurrReport.Break();
                        SetRange("Line No.", 0, "Line No.");

                        PurchCrMemoLine.SetRange("Document No.", "Purch. Cr. Memo Hdr."."No.");
                        PurchCrMemoLine.SetFilter(Type, '<>%1', 0);
                        VATAmountText := '';
                        if PurchCrMemoLine.Find('-') then begin
                            VATAmountText := StrSubstNo(VatTxt, PurchCrMemoLine."VAT %");
                            VATIdentifier := PurchCrMemoLine."VAT Identifier";
                            repeat
                                if (PurchCrMemoLine."VAT Identifier" <> VATIdentifier) and (PurchCrMemoLine.Quantity <> 0) then
                                    VATAmountText := VatAmountTxt;
                            until PurchCrMemoLine.Next() = 0;
                        end;
                        AllowInvDiscount := Format("Purch. Cr. Memo Line"."Allow Invoice Disc.");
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
                    column(MatrixLine_No_Caption; TempPrintMatrixContainer_GTT.FieldCaption("No."))
                    {
                    }
                    column(MatrixLine_No; ReportItemNo_G)
                    {
                    }
                    column(MatrixLine_Colour_Caption; TempPrintMatrixContainer_GTT.FieldCaption(Colour))
                    {
                    }
                    column(MatrixLine_Colour; TempPrintMatrixContainer_GTT.Colour)
                    {
                    }
                    column(MatrixLine_ColourDescription; TempPrintMatrixContainer_GTT."Colour Description")
                    {
                    }
                    column(MatrixLine_SizeRun_Caption; SrLbl)
                    {
                    }
                    column(MatrixLine_SizeRun; TempPrintMatrixContainer_GTT."Size Run" + MatrixMgt_GC.GetSizeRunExtensionTranslationByCountry(TempPrintMatrixContainer_GTT."Size Run", Vendor_GT."Country/Region Code", PrintReferenceSize_G))
                    {
                    }
                    column(MatrixLine_UnitPrice_Caption; TempPrintMatrixContainer_GTT.FieldCaption(Price))
                    {
                    }
                    column(MatrixLine_UnitPrice; TempPrintMatrixContainer_GTT.Price)
                    {
                    }
                    column(MatrixLine_LineDiscount_Caption; DiscLbl)
                    {
                    }
                    column(MatrixLine_LineDiscount; TempPrintMatrixContainer_GTT."Line Discount %")
                    {
                    }
                    column(MatrixLine_Description_Caption; TempPrintMatrixContainer_GTT.FieldCaption(Description))
                    {
                    }
                    column(MatrixLine_Description; TempPrintMatrixContainer_GTT.Description)
                    {
                    }
                    column(MatrixLine_UnitOfMeasure_Caption; UomLbl)
                    {
                    }
                    column(MatrixLine_UnitOfMeasure; TempPrintMatrixContainer_GTT."Unit of Measure")
                    {
                    }
                    column(MatrixLine_Quantity_Caption; QtyLbl)
                    {
                    }
                    column(MatrixLine_Size_Caption; SizeLbl)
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
                    column(MatrixLine_Sum_Caption; TotalLbl)
                    {
                    }
                    column(MatrixLine_Sum; TempPrintMatrixContainer_GTT.Sum)
                    {
                    }
                    column(MatrixLine_Item_Picture; TempTenantMedia_GTT.Content)
                    {
                    }
                    column(MatrixLine_LineAmount_Caption; AmountLbl)
                    {
                    }
                    column(MatrixLine_LineAmount; TempPrintMatrixContainer_GTT."Line Amount")
                    {
                        AutoFormatExpression = "Purch. Cr. Memo Hdr."."Currency Code";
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
                    column(MatrixLine_SubtotalCaption; SubtotalCaptionLbl)
                    {
                    }
                    column(MatrixLine_TotalSubTotal; TotalSubTotal)
                    {
                        AutoFormatExpression = "Purch. Cr. Memo Hdr."."Currency Code";
                        AutoFormatType = 1;
                    }
                    column(MatrixLine_InvDiscountAmountCaption; InvDiscountAmountCaptionLbl)
                    {
                    }
                    column(MatrixLine_TotalInvoiceDiscountAmt; TotalInvoiceDiscountAmount)
                    {
                        AutoFormatExpression = "Purch. Cr. Memo Hdr."."Currency Code";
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
                        AutoFormatExpression = "Purch. Cr. Memo Hdr."."Currency Code";
                        AutoFormatType = 1;
                    }
                    column(MatrixLine_VATAmtLineVATAmtText; TempVATAmountLine_GTT.VATAmountText())
                    {
                    }
                    column(MatrixLine_TotalAmountVAT; TotalAmountVAT)
                    {
                        AutoFormatExpression = "Purch. Cr. Memo Hdr."."Currency Code";
                        AutoFormatType = 1;
                    }
                    column(MatrixLine_TotalInclVATText; TotalInclVATText)
                    {
                    }
                    column(MatrixLine_TotalAmountInclVAT; TotalAmountInclVAT)
                    {
                        AutoFormatExpression = "Purch. Cr. Memo Hdr."."Currency Code";
                        AutoFormatType = 1;
                    }
                    column(MatrixLine_PaymentDiscVATCaption; PaymentDiscAmtCaptionLbl)
                    {
                    }
                    column(MatrixLine_TotalPaymentDiscountOnVAT; TotalPaymentDiscountOnVAT)
                    {
                        AutoFormatType = 1;
                    }
                    column(MatrixLine_PricesInclVAT_SalesInvoiceHeader; "Purch. Cr. Memo Hdr."."Prices Including VAT")
                    {
                    }
                    column(MatrixLine_CurrencyCode; CurrencyCode_G)
                    {
                    }
                    column(MatrixLine_LineDiscount_LongCaption; AmountLbl)
                    {
                    }
                    dataitem("Print Matrix Entry Loop"; "Integer")
                    {
                        DataItemTableView = sorting(Number);
                        PrintOnlyIfDetail = true;
                        column(MatrixLine_Size_PurchCrMemoLine; PurchCrMemoLine_GT."BET FN Size")
                        {
                        }
                        dataitem(DimensionLoop3; "Integer")
                        {
                            DataItemTableView = sorting(Number) where(Number = filter(1 ..));
                            column(DimText_DimensionLoop3; DimText)
                            {
                            }
                            column(MatrixLineDimensionsCaption; LineDimensionsCaptionLbl)
                            {
                            }
                            column(Number_DimensionLoop3; Number)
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
                                    OldDimText := CopyStr(DimText, 1, 75);
                                    if DimText = '' then
                                        DimText := StrSubstNo('%1 %2', DimSetEntry2."Dimension Code", DimSetEntry2."Dimension Value Code")
                                    else
                                        DimText :=
                                          CopyStr(StrSubstNo(
                                            '%1, %2 %3', DimText,
                                            DimSetEntry2."Dimension Code", DimSetEntry2."Dimension Value Code"), 1, 120);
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

                                DimSetEntry2.SetRange("Dimension Set ID", PurchCrMemoLine_GT."Dimension Set ID");
                            end;
                        }
                        dataitem("Purch. Comment Line 3"; "Purch. Comment Line")
                        {
                            DataItemTableView = sorting("Document Type", "No.", "Document Line No.", "Line No.");
                            column(LineNo_PurchCommentLine3; "Line No.")
                            {
                            }
                            column(Comment_PurchCommentLine3; Comment)
                            {
                            }
                            column(SizeFromComment; SizeFromComment_G)
                            {
                            }

                            trigger OnAfterGetRecord()
                            begin
                                // FN TB 11.07.14 ...
                                if FirstComment_G then begin
                                    SizeFromComment_G := CopyStr(StrSubstNo('%1 %2', SizeLbl, PurchCrMemoLine_GT."BET FN Size"), 1, 10);
                                    FirstComment_G := false;
                                end else
                                    Clear(SizeFromComment_G);
                                // ... FN TB 11.07.14
                            end;

                            trigger OnPreDataItem()
                            begin
                                // FN TB 11.07.14 ...
                                SetRange("Document Type", "Document Type"::"Posted Credit Memo");
                                SetRange("No.", PurchCrMemoLine_GT."Document No.");
                                SetRange("Document Line No.", PurchCrMemoLine_GT."Line No.");

                                FirstComment_G := true;
                                // ... FN TB 11.07.14
                            end;
                        }

                        trigger OnAfterGetRecord()
                        begin
                            // FN TB 11.07.14 ...
                            if Number = 1 then
                                TempPrintMatrixContainerEntry_GTT.FindSet()
                            else
                                TempPrintMatrixContainerEntry_GTT.Next();

                            PurchCrMemoLine_GT.Get(TempPrintMatrixContainerEntry_GTT."Document No.", TempPrintMatrixContainerEntry_GTT."Document Line No.");
                            // ... FN TB 11.07.14
                        end;

                        trigger OnPreDataItem()
                        begin
                            // FN TB 11.07.14 ...
                            TempPrintMatrixContainerEntry_GTT.SetRange("Entry No.", TempPrintMatrixContainer_GTT."Entry No.");

                            SetRange(Number, 1, TempPrintMatrixContainerEntry_GTT.Count());
                            // ... FN TB 11.07.14
                        end;
                    }

                    trigger OnAfterGetRecord()
                    var
                        FashionDocumentMgt_LT: Codeunit "BET FN Fashion Document Mgt";
                        RecRef_LTR: RecordRef;
                        LastLineWasItemLine_L: Boolean;
                        InStream_L: InStream;
                        OutStream_L: OutStream;
                    begin
                        // FN TB 11.07.14 ...
                        if Number = 1 then begin
                            TempPrintMatrixContainer_GTT.FindSet();
                            PrintNonItemLineCaptions_G := not (TempPrintMatrixContainer_GTT.Type in [TempPrintMatrixContainer_GTT.Type::Item, TempPrintMatrixContainer_GTT.Type::" "]);
                        end else begin // Nichtartikelzeilen-Überschriften drucken, wenn nach einer Artikelzeile eine Nichtartikelzeile kommt
                            LastLineWasItemLine_L := TempPrintMatrixContainer_GTT.Type in [TempPrintMatrixContainer_GTT.Type::Item, TempPrintMatrixContainer_GTT.Type::" "];
                            TempPrintMatrixContainer_GTT.Next();
                            PrintNonItemLineCaptions_G := LastLineWasItemLine_L and not (TempPrintMatrixContainer_GTT.Type in [TempPrintMatrixContainer_GTT.Type::Item, TempPrintMatrixContainer_GTT.Type::" "]);
                        end;

                        // FN TB 12.08.14 ...
                        Clear(Item_GT);
                        Clear(TempBlob_GC);
                        TempTenantMedia_GTT.Reset();
                        TempTenantMedia_GTT.DeleteAll();
                        if TempPrintMatrixContainer_GTT.Type = TempPrintMatrixContainer_GTT.Type::Item then begin
                            if Item_GT.Get(TempPrintMatrixContainer_GTT."No.") then
                                if PrintItemPicture_G then begin
                                    RecRef_LTR.GetTable(Item_GT);
                                    if FashionDocumentMgt_LT.GetPictureForRecord(TempBlob_GC, RecRef_LTR) then begin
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

                        TempPrintMatrixContainer_GTT.TranslateSizes(TempPrintMatrixContainer_GTT, "Purch. Cr. Memo Hdr."."Language Code");

                        PrintSecondMatrixLine_G := (TempPrintMatrixContainer_GTT."Size 13" <> ''); // 12 Größen in einer Zeile
                        PrintThirdMatrixLine_G := (TempPrintMatrixContainer_GTT."Size 25" <> '');   // FN ROP 18.06.18
                        PrintFourthMatrixLine_G := (TempPrintMatrixContainer_GTT."Size 37" <> '');  // FN ROP 18.06.18

                        // Summen werden in Funktion CalcTempVATAmountLine_GTTs gebildet. Aufruf im Header
                        // ... FN TB 11.07.14

                        ReportItemNo_G := FashionLayoutMgt_GC.GetItemNo(TempPrintMatrixContainer_GTT."No."); //BEDAV SF 17.04.15
                    end;

                    trigger OnPreDataItem()
                    begin
                        // FN TB 11.07.14 ...
                        if not PrintMatrix_G then
                            CurrReport.Break();

                        TempPrintMatrixContainer_GTT.Reset();
                        SetRange(Number, 1, TempPrintMatrixContainer_GTT.Count());
                        // ... FN TB 11.07.14
                    end;
                }
                dataitem(VATCounter; "Integer")
                {
                    DataItemTableView = sorting(Number);
                    column(TempVATAmountLine_GTTVATBase; TempVATAmountLine_GTT."VAT Base")
                    {
                        AutoFormatExpression = "Purch. Cr. Memo Hdr."."Currency Code";
                        AutoFormatType = 1;
                    }
                    column(TempVATAmountLine_GTTVATAmount; TempVATAmountLine_GTT."VAT Amount")
                    {
                        AutoFormatExpression = "Purch. Cr. Memo Hdr."."Currency Code";
                        AutoFormatType = 1;
                    }
                    column(TempVATAmountLine_GTTLineAmount; TempVATAmountLine_GTT."Line Amount")
                    {
                        AutoFormatExpression = "Purch. Cr. Memo Hdr."."Currency Code";
                        AutoFormatType = 1;
                    }
                    column(VATAmtLineInvDiscBaseAmt; TempVATAmountLine_GTT."Inv. Disc. Base Amount")
                    {
                        AutoFormatExpression = "Purch. Cr. Memo Hdr."."Currency Code";
                        AutoFormatType = 1;
                    }
                    column(VATAmtLineInvDiscAmt; TempVATAmountLine_GTT."Invoice Discount Amount")
                    {
                        AutoFormatExpression = "Purch. Cr. Memo Hdr."."Currency Code";
                        AutoFormatType = 1;
                    }
                    column(VATAmountLineVAT; TempVATAmountLine_GTT."VAT %")
                    {
                        DecimalPlaces = 0 : 5;
                    }
                    column(VATAmtLineVATIdentifier; TempVATAmountLine_GTT."VAT Identifier")
                    {
                    }
                    column(VATAmountSpecificationCaption; VATAmountSpecificationCaptionLbl)
                    {
                    }
                    column(LineAmountCaption; LineAmountCaptionLbl)
                    {
                    }
                    column(InvDiscBaseAmtCaption; InvDiscBaseAmtCaptionLbl)
                    {
                    }
                    column(VATInvDiscountAmountCaption; InvDiscountAmountCaptionLbl)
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

                    trigger OnAfterGetRecord()
                    begin
                        TempVATAmountLine_GTT.GetLine(Number);
                    end;

                    trigger OnPreDataItem()
                    begin
                        SetRange(Number, 1, TempVATAmountLine_GTT.Count());
                    end;
                }
                dataitem(VATCounterLCY; "Integer")
                {
                    DataItemTableView = sorting(Number);
                    column(VALExchRate; VALExchRate)
                    {
                    }
                    column(VALSpecLCYHeader; VALSpecLCYHeader)
                    {
                    }
                    column(VALVATAmountLCY; VALVATAmountLCY)
                    {
                        AutoFormatType = 1;
                    }
                    column(VALVATBaseLCY; VALVATBaseLCY)
                    {
                        AutoFormatType = 1;
                    }
                    column(VATAmtLineVATIdentifier_VATCounterLCY; TempVATAmountLine_GTT."VAT Identifier")
                    {
                    }
                    column(VALVATCaption; VATCaptionLbl)
                    {
                    }
                    column(VALVATBaseCaption; VATBaseCaptionLbl)
                    {
                    }
                    column(VALVATAmountCaption; VATAmountCaptionLbl)
                    {
                    }
                    column(VALVATIdentifierCaption; VATIdentifierCaptionLbl)
                    {
                    }
                    column(VALTotalCaption; TotalCaptionLbl)
                    {
                    }

                    trigger OnAfterGetRecord()
                    begin
                        TempVATAmountLine_GTT.GetLine(Number);
                        VALVATBaseLCY :=
                          TempVATAmountLine_GTT.GetBaseLCY(
                            "Purch. Cr. Memo Hdr."."Posting Date", "Purch. Cr. Memo Hdr."."Currency Code",
                            "Purch. Cr. Memo Hdr."."Currency Factor");
                        VALVATAmountLCY :=
                          TempVATAmountLine_GTT.GetAmountLCY(
                            "Purch. Cr. Memo Hdr."."Posting Date", "Purch. Cr. Memo Hdr."."Currency Code",
                            "Purch. Cr. Memo Hdr."."Currency Factor");
                    end;

                    trigger OnPreDataItem()
                    var
                        ExchangeRateTxt: Label 'Exchange rate: %1/%2', Comment = '%1 %2';
                        LocalCurrencyTxt: Label 'Local Currency';
                        VatAmountSpecTxt: Label 'VAT Amount Specification in ';
                    begin
                        if (not GLSetup."Print VAT specification in LCY") or
                           ("Purch. Cr. Memo Hdr."."Currency Code" = '')
                        then
                            CurrReport.Break();

                        SetRange(Number, 1, TempVATAmountLine_GTT.Count());

                        if GLSetup."LCY Code" = '' then
                            VALSpecLCYHeader := VatAmountSpecTxt + LocalCurrencyTxt
                        else
                            VALSpecLCYHeader := VatAmountSpecTxt + Format(GLSetup."LCY Code");

                        CurrExchRate.FindCurrency("Purch. Cr. Memo Hdr."."Posting Date", "Purch. Cr. Memo Hdr."."Currency Code", 1);
                        CalculatedExchRate := Round(1 / "Purch. Cr. Memo Hdr."."Currency Factor" * CurrExchRate."Exchange Rate Amount", 0.000001);
                        VALExchRate := StrSubstNo(ExchangeRateTxt, CalculatedExchRate, CurrExchRate."Exchange Rate Amount");
                    end;
                }
                dataitem(Total; "Integer")
                {
                    DataItemTableView = sorting(Number) where(Number = const(1));
                    column(BuyfromVendNo_PurchCrMemoHdr; "Purch. Cr. Memo Hdr."."Buy-from Vendor No.")
                    {
                    }
                    column(BuyfromVendNo_PurchCrMemoHdrCaption; "Purch. Cr. Memo Hdr.".FieldCaption("Buy-from Vendor No."))
                    {
                    }

                    trigger OnPreDataItem()
                    begin
                        if "Purch. Cr. Memo Hdr."."Buy-from Vendor No." = "Purch. Cr. Memo Hdr."."Pay-to Vendor No." then
                            CurrReport.Break();
                    end;
                }
                dataitem(Total2; "Integer")
                {
                    DataItemTableView = sorting(Number) where(Number = const(1));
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
                    column(ShipToAddressCaption; ShipToAddressCaptionLbl)
                    {
                    }

                    trigger OnPreDataItem()
                    begin
                        if ShipToAddr[1] = '' then
                            CurrReport.Break();
                    end;
                }

                trigger OnAfterGetRecord()
                begin
                    if Number > 1 then
                        CopyText := CopyLbl;

                    // FN TB 11.07.14 Betragssummen zurücksetzen in OnPreDataItem von "Purch. Cr. Memo Hdr."
                end;

                trigger OnPostDataItem()
                begin
                    if not CurrReport.Preview() then
                        PurchCrMemoCountPrinted.Run("Purch. Cr. Memo Hdr.");
                end;

                trigger OnPreDataItem()
                begin
                    NoOfLoops := Abs(NoOfCopies) + 1;
                    //CopyText := ''; beterna LS 22.06.2018
                    SetRange(Number, 1, NoOfLoops);
                end;
            }

            trigger OnAfterGetRecord()
            var
                Language_LC: Codeunit Language;
            begin
                // FN TB 12.08.14 ...
                if not Vendor_GT.Get("Buy-from Vendor No.") then
                    Clear(Vendor_GT);
                "Language Code" := Vendor_GT."Language Code";
                // ... FN TB 12.08.14

                CurrReport.Language := Language_LC.GetLanguageIdOrDefault("Language Code");

                //beterna LS 22.06.2018...
                FormatAddressFields("Purch. Cr. Memo Hdr.");
                FormatDocumentFields("Purch. Cr. Memo Hdr.");
                //...beterna LS 22.06.2018 statt:
                // if RespCenter.Get("Responsibility Center") then begin
                //  FormatAddr.RespCenter(CompanyAddr,RespCenter);
                //  CompanyInfo."Phone No." := RespCenter."Phone No.";
                //  CompanyInfo."Fax No." := RespCenter."Fax No.";
                // end else
                //  FormatAddr.Company(CompanyAddr,CompanyInfo);

                DimSetEntry1.SetRange("Dimension Set ID", "Dimension Set ID");

                //beterna LS 22.06.2018
                // if "Return Order No." = '' then
                //  ReturnOrderNoText := ''
                // else
                //  ReturnOrderNoText := FIELDCAPTION("Return Order No.");
                // if "Purchaser Code" = '' then begin
                //  SalesPurchPerson.Init();
                //  PurchaserText := '';
                // end else begin
                //  SalesPurchPerson.Get("Purchaser Code");
                //  PurchaserText := Text000
                // end;
                // if "Your Reference" = '' then
                //  ReferenceText := ''
                // else
                //  ReferenceText := FIELDCAPTION("Your Reference");
                // if "VAT Registration No." = '' then
                //  VATNoText := ''
                // else
                //  VATNoText := FIELDCAPTION("VAT Registration No.");
                // if "Registration No." = '' then
                //  RegNoText := ''
                // else
                //  RegNoText := FIELDCAPTION("Registration No.");
                // if "Currency Code" = '' then begin
                //  GLSetup.TestField("LCY Code");
                //  TotalText := StrSubstNo(Text001,GLSetup."LCY Code");
                //  TotalInclVATText := StrSubstNo(Text002,GLSetup."LCY Code");
                //  TotalExclVATText := StrSubstNo(Text007,GLSetup."LCY Code");
                //  CurrencyCode_G := GLSetup."LCY Code"; // FN TB 18.07.14
                // end else begin
                //  TotalText := StrSubstNo(Text001,"Currency Code");
                //  TotalInclVATText := StrSubstNo(Text002,"Currency Code");
                //  TotalExclVATText := StrSubstNo(Text007,"Currency Code");
                //  CurrencyCode_G := "Currency Code"; // FN TB 18.07.14
                // end;
                // FormatAddr.PurchCrMemoPayTo(VendAddr,"Purch. Cr. Memo Hdr.");
                // if "Applies-to Doc. No." = '' then
                //  AppliedToText := ''
                // else
                //  AppliedToText := Format(StrSubstNo(AppliesToLbl,Format("Applies-to Doc. Type"),"Applies-to Doc. No."));
                //
                // FormatAddr.PurchCrMemoShipTo(ShipToAddr,"Purch. Cr. Memo Hdr.");

                if LogInteraction then
                    if not CurrReport.Preview() then
                        SegManagement.LogDocument(
                          16, "No.", 0, 0, Database::Vendor, "Buy-from Vendor No.", "Purchaser Code", '', "Posting Description", '');

                PricesIncludingVAT := Format("Prices Including VAT");

                // FN TB 11.07.14 ...
                if PrintMatrix_G then begin
                    TempPrintMatrixContainer_GTT.Reset();
                    TempPrintMatrixContainer_GTT.DeleteAll();
                    TempPrintMatrixContainerEntry_GTT.Reset();
                    TempPrintMatrixContainerEntry_GTT.DeleteAll();
                    TempPrintMatrixContainer_GTT.FillPrintContainerFromT124("Purch. Cr. Memo Hdr."
                                                                            , TempPrintMatrixContainer_GTT
                                                                            , TempPrintMatrixContainerEntry_GTT
                                                                            , PrintAllSizes_G
                                                                            , CompressSizes_G //FN ROP 18.06.18 ...
                                                                            , PrintReferenceSize_G
                                                                            );
                    CalcTempVATAmountLine_GTTs("Purch. Cr. Memo Hdr.", TempVATAmountLine_GTT);
                end;
                // ... FN TB 11.07.14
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
                            //beterna LS 22.06.2018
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
                                CompressSizes_G := false;//FN ROP 18.06.18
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
                            //FN ROP 18.06.18...
                            if PrintAllSizes_G then
                                CompressSizes_G := false;
                            // ...FN ROP 18.06.18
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
                            //FN ROP 18.06.18...
                            if CompressSizes_G then
                                PrintAllSizes_G := false;
                            // ...FN ROP 18.06.18
                        end;
                    }
                    field(PrintItemPicture; PrintItemPicture_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Print item picture';
                        ToolTip = 'Specifies whether to print the item picture.';
                    }
                    field(PrintLogo; PrintLogo_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Print logo';
                        ToolTip = 'Specifies whether to print the logo.';
                    }
                    field(PrintReferenceSize; PrintReferenceSize_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Print Reference Size';
                        ToolTip = 'Specifies whether to print the reference size.';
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
            LogInteraction := SegManagement.FindInteractionTemplateCode(Enum::"Interaction Log Entry Document Type"::"Purch. Cr. Memo") <> '';
            LogInteractionEnable := LogInteraction;

            //beterna LS 22.06.2018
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
    end;

    trigger OnPreReport()
    begin
        if not CurrReport.UseRequestPage() then
            InitLogInteraction();

        CompanyInfo.Get();
        // FN TB 11.07.14 ...
        if PrintLogo_G then
            CompanyInfo.CalcFields(Picture);
        // ... FN TB 11.07.14

        CurrReportNo := Report::"BET FN Purchase Credit Memo FN";
    end;

    var
        TempPrintMatrixContainerEntry_GTT: Record "BET FN Print Matrix Cntr Ent" temporary;
        TempPrintMatrixContainer_GTT: Record "BET FN Print Matrix Container" temporary;
        TempTenantMediaFooter_GTT: Record "Tenant Media" temporary;
        CompanyInfo: Record "Company Information";
        CurrExchRate: Record "Currency Exchange Rate";
        DimSetEntry1: Record "Dimension Set Entry";
        DimSetEntry2: Record "Dimension Set Entry";
        GLSetup: Record "General Ledger Setup";
        Item_GT: Record Item;
        PurchCrMemoLine_GT: Record "Purch. Cr. Memo Line";
        RespCenter: Record "Responsibility Center";
        SalesPurchPerson: Record "Salesperson/Purchaser";
        TempTenantMedia_GTT: Record "Tenant Media" temporary;
        TempVATAmountLine_GTT: Record "VAT Amount Line" temporary;
        Vendor_GT: Record Vendor;
        FashionLayoutMgt_GC: Codeunit "BET FN Fashion Layout Mgt";
        MatrixMgt_GC: Codeunit "BET FN Matrix Mgt";
        FormatAddr: Codeunit "Format Address";
        FormatDocument: Codeunit "Format Document";
        PurchCrMemoCountPrinted: Codeunit "PurchCrMemo-Printed";
        SegManagement: Codeunit SegManagement;
        TempBlob_GC: Codeunit "Temp Blob";
        CompressSizes_G: Boolean;
        Continue: Boolean;
        FirstComment_G: Boolean;
        LogInteraction: Boolean;
        LogInteractionEnable: Boolean;
        MoreLines: Boolean;
        PrintAllSizes_G: Boolean;
        PrintDescr2_G: Boolean;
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
        UseEpostLayout_G: Boolean;
        UseFooterPicture: Boolean;
        CurrencyCode_G: Code[10];
        SizeFromComment_G: Code[10];
        ReportItemNo_G: Code[20];
        CalculatedExchRate: Decimal;
        TotalAmount: Decimal;
        TotalAmountInclVAT: Decimal;
        TotalAmountVAT: Decimal;
        TotalInvoiceDiscountAmount: Decimal;
        TotalPaymentDiscountOnVAT: Decimal;
        TotalSubTotal: Decimal;
        VALVATAmountLCY: Decimal;
        VALVATBaseLCY: Decimal;
        CurrReportNo: Integer;
        NoOfCopies: Integer;
        NoOfLoops: Integer;
        AmountCaptionLbl: Label 'Amount';
        AmountLbl: Label 'Amount';
        AppliesToLbl: Label '(Applies to %1 %2)', Comment = '%1 %2';
        BankAccountNoCaptionLbl: Label 'Account No.';
        BankNameCaptionLbl: Label 'Bank';
        ColourLbl: Label 'Colour';
        CopyLbl: Label 'COPY';
        DirectUnitCostCaptionLbl: Label 'Price';
        DiscLbl: Label 'Disc. %';
        DocumentDateCaptionLbl: Label 'Document Date';
        EMailCaptionLbl: Label 'E-Mail';
        GiroNoCaptionLbl: Label 'Giro No.';
        HeaderDimensionsCaptionLbl: Label 'Header Dimensions';
        HomePageCaptionLbl: Label 'Home Page';
        InvDiscBaseAmtCaptionLbl: Label 'Invoice Discount Base Amount';
        InvDiscountAmountCaptionLbl: Label 'Invoice Discount Amount';
        LineAmountCaptionLbl: Label 'Line Amount';
        LineDimensionsCaptionLbl: Label 'Line Dimensions';
        PageCaptionLbl: Label 'Page';
        PaymentDiscAmtCaptionLbl: Label 'Payment Discount on VAT';
        PhoneNoCaptionLbl: Label 'Phone No.';
        PostingDateCaptionLbl: Label 'Posting Date';
        PurchCrMemoNoCaptionLbl: Label 'Credit Memo No.';
        QtyLbl: Label 'Qty';
        ShipToAddressCaptionLbl: Label 'Ship-to Address';
        SizeLbl: Label 'Size';
        SrLbl: Label 'SR';
        SubtotalCaptionLbl: Label 'Subtotal';
        TotalCaptionLbl: Label 'Total';
        TotalLbl: Label 'Total';
        UomLbl: Label 'UOM';
        VATAmountCaptionLbl: Label 'VAT Amount';
        VATAmountSpecificationCaptionLbl: Label 'VAT Amount Specification';
        VATBaseCaptionLbl: Label 'VAT Base';
        VATCaptionLbl: Label 'VAT %';
        VATIdentifierCaptionLbl: Label 'VAT Identifier';
        VATRegNoCaptionLbl: Label 'VAT Registration No.';
        RegNoCaptionLbl: Label 'Registration No.';
        ReturnOrderNoLbl: Label 'Return Order No.';
        YourRefLbl: Label 'Your Reference';
        RegNoText: Text[20];
        AllowInvDiscount: Text[30];
        CopyText: Text[30];
        PricesIncludingVAT: Text[30];
        PurchaserText: Text[30];
        VATAmountText: Text[30];
        AppliedToText: Text[40];
        CompanyAddr: array[8] of Text[50];
        FooterArray_G: array[4, 4] of Text[50];
        ItemReferenceNoCaption_G: Text[50];
        ShipToAddr: array[8] of Text[50];
        TotalExclVATText: Text[50];
        TotalInclVATText: Text[50];
        TotalText: Text[50];
        VALExchRate: Text[50];
        VendAddr: array[8] of Text[50];
        OldDimText: Text[75];
        ReferenceText: Text[80];
        ReturnOrderNoText: Text[80];
        VALSpecLCYHeader: Text[80];
        VATNoText: Text[80];
        DimText: Text[120];
    // Text000: Label 'Purchaser';
    // Text001: Label 'Total %1';
    // Text002: Label 'Total %1 Incl. VAT';
    // Text007: Label 'Total %1 Excl. VAT';

    /// <summary>
    /// InitLogInteraction.
    /// </summary>
    procedure InitLogInteraction()
    begin
        LogInteraction := SegManagement.FindInteractionTemplateCode(Enum::"Interaction Log Entry Document Type"::"Purch. Cr. Memo") <> '';
    end;

    local procedure DocumentCaption(): Text[250]
    var
        PurchaseCreditMemoTxt: Label 'Purchase - Credit Memo %1', Comment = '%1';
        PurchPrepCredMemoTxt: Label 'Purchase - Prepmt. Credit Memo %1', Comment = '%1';
    begin
        if "Purch. Cr. Memo Hdr."."Prepayment Credit Memo" then
            exit(PurchPrepCredMemoTxt);
        exit(PurchaseCreditMemoTxt);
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

    local procedure CalcTempVATAmountLine_GTTs(PurchCrMemoHdr_PT: Record "Purch. Cr. Memo Hdr."; var TempVATAmountLine_GTT_PT: Record "VAT Amount Line")
    var
        PurchCrMemoLine_LT: Record "Purch. Cr. Memo Line";
    begin
        // FN TB 11.07.14 ...
        TempVATAmountLine_GTT_PT.Reset();
        TempVATAmountLine_GTT_PT.DeleteAll();

        TotalSubTotal := 0;
        TotalInvoiceDiscountAmount := 0;
        TotalAmount := 0;
        TotalAmountVAT := 0;
        TotalAmountInclVAT := 0;
        TotalPaymentDiscountOnVAT := 0;

        PurchCrMemoLine_LT.SetRange(PurchCrMemoLine_LT."Document No.", PurchCrMemoHdr_PT."No.");
        if PurchCrMemoLine_LT.FindSet() then
            repeat
                TempVATAmountLine_GTT.Init();
                TempVATAmountLine_GTT."VAT Identifier" := PurchCrMemoLine_LT."VAT Identifier";
                TempVATAmountLine_GTT."VAT Calculation Type" := PurchCrMemoLine_LT."VAT Calculation Type";
                TempVATAmountLine_GTT."Tax Group Code" := PurchCrMemoLine_LT."Tax Group Code";
                TempVATAmountLine_GTT."Use Tax" := PurchCrMemoLine_LT."Use Tax";
                TempVATAmountLine_GTT."VAT %" := PurchCrMemoLine_LT."VAT %";
                TempVATAmountLine_GTT."VAT Base" := PurchCrMemoLine_LT.Amount;
                TempVATAmountLine_GTT."Amount Including VAT" := PurchCrMemoLine_LT."Amount Including VAT";
                TempVATAmountLine_GTT."Line Amount" := PurchCrMemoLine_LT."Line Amount";
                if PurchCrMemoLine_LT."Allow Invoice Disc." then
                    TempVATAmountLine_GTT."Inv. Disc. Base Amount" := PurchCrMemoLine_LT."Line Amount";
                TempVATAmountLine_GTT."Invoice Discount Amount" := PurchCrMemoLine_LT."Inv. Discount Amount";
                TempVATAmountLine_GTT.InsertLine();

                TotalSubTotal += PurchCrMemoLine_LT."Line Amount";
                TotalInvoiceDiscountAmount -= PurchCrMemoLine_LT."Inv. Discount Amount";
                TotalAmount += PurchCrMemoLine_LT.Amount;
                TotalAmountVAT += PurchCrMemoLine_LT."Amount Including VAT" - PurchCrMemoLine_LT.Amount;
                TotalAmountInclVAT += PurchCrMemoLine_LT."Amount Including VAT";
                TotalPaymentDiscountOnVAT += -(PurchCrMemoLine_LT."Line Amount" - PurchCrMemoLine_LT."Inv. Discount Amount" - PurchCrMemoLine_LT."Amount Including VAT");
            until PurchCrMemoLine_LT.Next() = 0;

        // ... FN TB 11.07.14
    end;

    local procedure FormatAddressFields(var PurchCrMemoHdr_PT: Record "Purch. Cr. Memo Hdr.")
    begin
        FormatAddr.GetCompanyAddr(PurchCrMemoHdr_PT."Responsibility Center", RespCenter, CompanyInfo, CompanyAddr);
        FormatAddr.PurchCrMemoPayTo(VendAddr, "Purch. Cr. Memo Hdr.");
        FormatAddr.PurchCrMemoShipTo(ShipToAddr, "Purch. Cr. Memo Hdr.");

        if UseEpostLayout_G then
            CompressArray(VendAddr);
    end;

    local procedure FormatDocumentFields(PurchCrMemoHdr_PT: Record "Purch. Cr. Memo Hdr.")
    var
        BETFNDocumentFooterSetup: Record "BET FN Document Footer Setup";
        CurrPurchPersText: Text[50];
        CurrCaption: Text[80];
    begin
        FashionLayoutMgt_GC.SetTotalLabels(PurchCrMemoHdr_PT."Currency Code", TotalText, TotalInclVATText, TotalExclVATText, CurrencyCode_G);
        FashionLayoutMgt_GC.SetPurchaser(SalesPurchPerson, PurchCrMemoHdr_PT."Purchaser Code", CurrPurchPersText);
        PurchaserText := CopyStr(CurrPurchPersText, 1, maxstrlen(PurchaserText));

        FashionLayoutMgt_GC.GetDocumentFooterAsArrayOrPicture(CurrReportNo, PurchCrMemoHdr_PT."Language Code", PurchCrMemoHdr_PT."Buy-from Country/Region Code", FooterArray_G, TempTenantMediaFooter_GTT);

        CurrCaption := Format(StrSubstNo(AppliesToLbl, Format(PurchCrMemoHdr_PT."Applies-to Doc. Type"), PurchCrMemoHdr_PT."Applies-to Doc. No."));
        AppliedToText := CopyStr(FormatDocument.SetText(PurchCrMemoHdr_PT."Applies-to Doc. No." <> '', CurrCaption), 1, MaxStrLen(AppliedToText));
        ReferenceText := FormatDocument.SetText(PurchCrMemoHdr_PT."Your Reference" <> '', YourRefLbl);
        VATNoText := FormatDocument.SetText(PurchCrMemoHdr_PT."VAT Registration No." <> '', VATRegNoCaptionLbl);
        RegNoText := CopyStr(FormatDocument.SetText(PurchCrMemoHdr_PT."Registration No." <> '', RegNoCaptionLbl), 1, MaxStrLen(RegNoText));
        ReturnOrderNoText := CopyStr(FormatDocument.SetText(PurchCrMemoHdr_PT."Return Order No." <> '', ReturnOrderNoLbl), 1, MaxStrLen(ReturnOrderNoText));
        CopyText := CopyStr(FormatDocument.SetText(PurchCrMemoHdr_PT."No. Printed" > 0, CopyLbl), 1, MaxStrLen(CopyText));

        if FashionLayoutMgt_GC.GetDocumentFooterSetup(CurrReportNo, PurchCrMemoHdr_PT."Language Code", PurchCrMemoHdr_PT."Buy-from Country/Region Code", BETFNDocumentFooterSetup) then
            UseFooterPicture := BETFNDocumentFooterSetup.Type = BETFNDocumentFooterSetup.Type::Picture;
    end;
}

