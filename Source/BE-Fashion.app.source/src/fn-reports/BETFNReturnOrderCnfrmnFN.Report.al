/// <summary>
/// [fn-reports]
/// Modules: 
/// </summary>
report 5079404 "BET FN Return Order Cnfrmn FN"
{
    // FN TB 22.07.14 Bericht 6631 kopiert und angepasst
    // FN TB 12.08.14 Artikelbild wird jetzt aus Fashion-Dokumenten geholt
    // FN SF 28.03.15 Artikelnr. 2 anhand von Einrichtung
    // BEDAV   LT  14.08.15 CommentLines filtern auf Gutschrift=Ja
    // BEDAV   SF  18.02.16 Adressfelder (Geeignete Größe-->Abschneiten von Buchstaben wie g etc. vermeiden)
    // BEDAV   SF  22.02.16 Barcode drucken da Rekl.Anmeldung und Belegsuche im Lager durch Barcode
    // BEDAV   SF  20.05.16 Barcode aus ADDIN generieren
    // beterna ROP 18.06.18 #1141, Anp. zum Andruck von 40 Größen

    ApplicationArea = All;
    UsageCategory = None;
    DefaultLayout = RDLC;
    RDLCLayout = 'layout/ReturnOrderConfirmationFN.rdlc';
    Caption = 'Return Order Confirmation';
    PreviewMode = PrintLayout;

    dataset
    {
        dataitem("Sales Header"; "Sales Header")
        {
            DataItemTableView = sorting("Document Type", "No.") where("Document Type" = const("Return Order"));
            RequestFilterFields = "No.", "Sell-to Customer No.", "No. Printed";
            RequestFilterHeading = 'Sales Return Order';
            column(No_SalesHdr; "No.")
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
                    column(ReportTitleCopyText; StrSubstNo(ReturnOrderConfirmationLbl, CopyText))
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
                    column(CompanyInfoPhNo; CompanyInfo."Phone No.")
                    {
                    }
                    column(CustAddr6; CustAddr[6])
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
                    column(CompanyInfoBankAccNo; CompanyInfo."Bank Account No.")
                    {
                    }
                    column(CompanyInfo1Picture; CompanyInfo1.Picture)
                    {
                    }
                    column(CompanyInfo2Picture; CompanyInfo2.Picture)
                    {
                    }
                    column(CompanyInfo3Picture; CompanyInfo3.Picture)
                    {
                    }
                    column(CompanyInfoHomePage; CompanyInfo."Home Page")
                    {
                    }
                    column(CompanyInfoEmail; CompanyInfo."E-Mail")
                    {
                    }
                    column(BilltoCustNo_SalesHdr; "Sales Header"."Bill-to Customer No.")
                    {
                    }
                    column(DocDate_SalesHdr; Format("Sales Header"."Document Date", 0, 4))
                    {
                    }
                    column(VATNoText; VATNoText)
                    {
                    }
                    column(VATRegNo_SalesHdr; "Sales Header"."VAT Registration No.")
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
                    column(YourReference_SalesHdr; "Sales Header"."Your Reference")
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
                    column(PageCaption; StrSubstNo(PageLbl, ''))
                    {
                    }
                    column(SelltoCustNo_SalesHdr; "Sales Header"."Sell-to Customer No.")
                    {
                    }
                    column(PhNoCaption; PhNoCaptionLbl)
                    {
                    }
                    column(FaxNoCaption; FaxNoCaptionLbl)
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
                    column(AccNoCaption; AccNoCaptionLbl)
                    {
                    }
                    column(ReturnOrderNoCaption; ReturnOrderNoCaptionLbl)
                    {
                    }
                    column(EmailCaption; EmailCaptionLbl)
                    {
                    }
                    column(HomePageCaption; HomePageCaptionLbl)
                    {
                    }
                    column(DocDateCaption; DocDateCaptionLbl)
                    {
                    }
                    column(BilltoCustNo_SalesHdrCaption; "Sales Header".FieldCaption("Bill-to Customer No."))
                    {
                    }
                    column(SelltoCustNo_SalesHdrCaption; "Sales Header".FieldCaption("Sell-to Customer No."))
                    {
                    }
                    column(ExternalDocumentNo_SalesHeaderCaption; "Sales Header".FieldCaption("External Document No."))
                    {
                    }
                    column(ExternalDocumentNo_SalesHeader; "Sales Header"."External Document No.")
                    {
                    }
                    column(DocNoBarcode_HeaderNew; DocNoBarcodeBase64)
                    {
                    }
                }
                dataitem(DimensionLoop1; "Integer")
                {
                    DataItemLinkReference = "Sales Header";
                    DataItemTableView = sorting(Number) where(Number = filter(1 ..));
                    column(DimText; DimText)
                    {
                    }
                    column(DimensionLoop1Number; Number)
                    {
                    }
                    column(HdrDimCaption; HdrDimCaptionLbl)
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
                    DataItemLinkReference = "Sales Header";
                    DataItemTableView = sorting("No.", "Document Line No.", "Line No.", "Document Type") where("Document Type" = const("Return Order"), "Document Line No." = const(0), "BET FN Credit Memo" = const(true));
                    column(LineNo_SalesCommentLine; "Line No.")
                    {
                    }
                    column(Comment_SalesCommentLine; Comment)
                    {
                    }
                }
                dataitem("Sales Line"; "Sales Line")
                {
                    DataItemLink = "Document Type" = field("Document Type"), "Document No." = field("No.");
                    DataItemLinkReference = "Sales Header";
                    DataItemTableView = sorting("Document Type", "Document No.", "Line No.");

                    trigger OnPreDataItem()
                    begin
                        CurrReport.Break();
                    end;
                }
                dataitem(RoundLoop; "Integer")
                {
                    DataItemTableView = sorting(Number);
                    column(TypeInt; TypeInt)
                    {
                    }
                    column(TempSalesLineNo; TempSalesLineNo)
                    {
                    }
                    column(TempSalesLineLineNo; TempSalesLineLineNo)
                    {
                    }
                    column(TempSalesLineLineAmt; TempSalesLine."Line Amount")
                    {
                        AutoFormatExpression = "Sales Header"."Currency Code";
                        AutoFormatType = 1;
                    }
                    column(Desc_TempSalesLine; "Sales Line".Description)
                    {
                    }
                    column(No_TempSalesLine; ReportNo_G)
                    {
                    }
                    column(Qty_TempSalesLine; SalesLineQuantity)
                    {
                        DecimalPlaces = 0 : 5;
                    }
                    column(UOM_TempSalesLine; "Sales Line"."Unit of Measure")
                    {
                    }
                    column(UnitPrice_TempSalesLine; "Sales Line"."Unit Price")
                    {
                        AutoFormatExpression = "Sales Header"."Currency Code";
                        AutoFormatType = 2;
                    }
                    column(LineDisc_TempSalesLine; "Sales Line"."Line Discount %")
                    {
                    }
                    column(AllowInvDisc_TempSalesLine; "Sales Line"."Allow Invoice Disc.")
                    {
                        IncludeCaption = false;
                    }
                    column(VATIdentifier_TempSalesLine; "Sales Line"."VAT Identifier")
                    {
                    }
                    column(AllowInvDiscYesNo_TempSalesLine; Format("Sales Line"."Allow Invoice Disc."))
                    {
                    }
                    column(TempSalesLineInvDiscAmt; -TempSalesLine."Inv. Discount Amount")
                    {
                        AutoFormatExpression = "Sales Header"."Currency Code";
                        AutoFormatType = 1;
                    }
                    column(TempSalesLineAmtAfterLineDisc; TempSalesLine."Line Amount" - TempSalesLine."Inv. Discount Amount")
                    {
                        AutoFormatExpression = "Sales Header"."Currency Code";
                        AutoFormatType = 1;
                    }
                    column(TempSalesLineAmtExclVATAmount; TempSalesLine."Line Amount" - TempSalesLine."Inv. Discount Amount" + VATAmount)
                    {
                        AutoFormatExpression = "Sales Header"."Currency Code";
                        AutoFormatType = 1;
                    }
                    column(VATBaseDiscount_SalesHdr; "Sales Header"."VAT Base Discount %")
                    {
                    }
                    column(VATDiscountAmount; -VATDiscountAmount)
                    {
                        AutoFormatExpression = "Sales Header"."Currency Code";
                        AutoFormatType = 1;
                    }
                    column(VATBaseAmount; VATBaseAmount)
                    {
                        AutoFormatExpression = "Sales Header"."Currency Code";
                        AutoFormatType = 1;
                    }
                    column(VATAmount; VATAmount)
                    {
                        AutoFormatExpression = "Sales Header"."Currency Code";
                        AutoFormatType = 1;
                    }
                    column(TotalAmountInclVAT; TotalAmountInclVAT)
                    {
                        AutoFormatExpression = "Sales Header"."Currency Code";
                        AutoFormatType = 1;
                    }
                    column(Desc_TempSalesLineCaption; "Sales Line".FieldCaption(Description))
                    {
                    }
                    column(No_TempSalesLineCaption; "Sales Line".FieldCaption("No."))
                    {
                    }
                    column(Qty_TempSalesLineCaption; "Sales Line".FieldCaption(Quantity))
                    {
                    }
                    column(UOM_TempSalesLineCaption; "Sales Line".FieldCaption("Unit of Measure"))
                    {
                    }
                    column(VATIdentifier_TempSalesLineCaption; "Sales Line".FieldCaption("VAT Identifier"))
                    {
                    }
                    column(UnitPriceCaption; UnitPriceCaptionLbl)
                    {
                    }
                    column(AmountCaption; AmountCaptionLbl)
                    {
                    }
                    column(SubtotalCaption; SubtotalCaptionLbl)
                    {
                    }
                    column(TempSalesLineInvDiscAmtCaptn; TempSalesLineInvDiscAmtCaptnLbl)
                    {
                    }
                    column(TotalExclVATText; TotalExclVATText)
                    {
                    }
                    column(TotalInclVATText; TotalInclVATText)
                    {
                    }
                    column(VATAmtLineVATAmtText; TempVATAmountLine.VATAmountText())
                    {
                    }
                    column(VATDiscountAmountCaption; VATDiscountAmountCaptionLbl)
                    {
                    }
                    column(TotalText; TotalText)
                    {
                    }
                    column(TempSalesLineLineDiscCaption; TempSalesLineLineDiscCaptionLbl)
                    {
                    }
                    column(PricesInclVAT_SalesHdr; "Sales Header"."Prices Including VAT")
                    {
                    }
                    column(SizeRun_TempSalesLineCaption; SrLbl)
                    {
                    }
                    column(SizeRun_TempSalesLine; "Sales Line"."BET FN Size Run")
                    {
                    }
                    column(Size_TempSalesLineCaption; "Sales Line".FieldCaption("BET FN Size"))
                    {
                    }
                    column(Size_TempSalesLine; "Sales Line"."BET FN Size")
                    {
                    }
                    column(Colour_TempSalesLineCaption; ColourLbl)
                    {
                    }
                    column(Colour_TempSalesLine; "Sales Line"."BET FN Colour")
                    {
                    }
                    column(ColourDescription_TempSalesLine; "Sales Line"."BET FN Colour Description")
                    {
                    }
                    column(Picture_Item; TempTenantMedia_GTT.Content)
                    {
                    }
                    column(TotalLineAmount; TotalLineAmount_G)
                    {
                    }
                    column(TotalInvDiscAmount; TotalInvDiscAmount_G)
                    {
                    }
                    dataitem(DimensionLoop2; "Integer")
                    {
                        DataItemTableView = sorting(Number) where(Number = filter(1 ..));
                        column(DimText2; DimText)
                        {
                        }
                        column(DimensionLoop2Number; Number)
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

                            DimSetEntry2.SetRange("Dimension Set ID", "Sales Line"."Dimension Set ID");
                        end;
                    }
                    dataitem("Sales Comment Line 2"; "Sales Comment Line")
                    {
                        DataItemTableView = sorting("No.", "Document Line No.", "Line No.", "Document Type") where("Document Type" = const("Return Order"), "BET FN Credit Memo" = const(true));
                        column(LineNo_SalesCommentLine2; "Line No.")
                        {
                        }
                        column(Comment_SalesCommentLine2; Comment)
                        {
                        }

                        trigger OnPreDataItem()
                        begin
                            // FN TB 22.07.14 ...
                            SetRange("No.", "Sales Line"."Document No.");
                            SetRange("Document Line No.", "Sales Line"."Line No.");
                            // ... FN TB 22.07.14
                        end;
                    }

                    trigger OnAfterGetRecord()
                    var
                        SizesAssigned_LT: Record "BET FN Sizes Assigned";
                        FashionDocumentMgt_LT: Codeunit "BET FN Fashion Document Mgt";
                        RecRef_LTR: RecordRef;
                        InStream_L: InStream;
                        OutStream_L: OutStream;
                    begin
                        if Number = 1 then
                            TempSalesLine.Find('-')
                        else
                            TempSalesLine.Next();
                        "Sales Line" := TempSalesLine;

                        if (TempSalesLine.Type = TempSalesLine.Type::"G/L Account") and (not ShowInternalInfo) then begin
                            TempSalesLineNo := "Sales Line"."No.";
                            "Sales Line"."No." := '';
                        end;

                        TypeInt := "Sales Line".Type.AsInteger();
                        TempSalesLineLineNo := "Sales Line"."Line No.";

                        // FN TB 12.08.14 ...
                        Clear(TempBlob_GC);
                        TempTenantMedia_GTT.Reset();
                        TempTenantMedia_GTT.DeleteAll();
                        if "Sales Line".Type = "Sales Line".Type::Item then begin
                            Item_GT.Get("Sales Line"."No.");
                            if PrintItemPicture_G then begin
                                RecRef_LTR.GetTable(Item_GT);
                                if FashionDocumentMgt_LT.GetPictureForRecord(TempBlob_GC, RecRef_LTR) then begin
                                    TempBlob_GC.CreateInStream(InStream_L);
                                    TempTenantMedia_GTT.Content.CreateOutStream(OutStream_L);
                                    CopyStream(OutStream_L, InStream_L);
                                end;
                            end;
                        end else
                            Clear(Item_GT);
                        // ... FN TB 12.08.14

                        // FN TB 22.07.14 ...
                        if not SizesAssigned_LT.Get("Sales Line"."BET FN Size Run", "Sales Line"."BET FN Size") then
                            Clear(SizesAssigned_LT);
                        if SizesAssigned_LT."Print Size" <> '' then
                            "Sales Line"."BET FN Size" := SizesAssigned_LT."Print Size";
                        // ... FN TB 22.07.14

                        ReportNo_G := GetReportNo("Sales Line"."No."); //BEDAV SF 28.03.15

                        if "Sales Header"."BET FN Return Registered" then
                            SalesLineQuantity := "Sales Line"."BET FN Registered Quantity"
                        else
                            SalesLineQuantity := "Sales Line".Quantity;
                    end;

                    trigger OnPostDataItem()
                    begin
                        //TempSalesLine.DeleteAll(); FN TB 22.07.14, wird schon vor neuem befüllen gemacht
                    end;

                    trigger OnPreDataItem()
                    begin
                        // FN TB 22.07.14 ...
                        if PrintMatrix_G then
                            CurrReport.Break();
                        // ... FN TB 22.07.14

                        MoreLines := TempSalesLine.Find('+');
                        while MoreLines and (TempSalesLine.Description = '') and (TempSalesLine."Description 2" = '') and
                              (TempSalesLine."No." = '') and (TempSalesLine.Quantity = 0) and
                              (TempSalesLine.Amount = 0)
                        do
                            MoreLines := TempSalesLine.Next(-1) <> 0;
                        if not MoreLines then
                            CurrReport.Break();
                        TempSalesLine.SetRange("Line No.", 0, TempSalesLine."Line No.");
                        SetRange(Number, 1, TempSalesLine.Count());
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
                    column(MatrixLine_NoCaption; TempPrintMatrixContainer_GTT.FieldCaption("No."))
                    {
                    }
                    column(MatrixLine_No; ReportNo_G)
                    {
                    }
                    column(MatrixLine_ColourCaption; TempPrintMatrixContainer_GTT.FieldCaption(Colour))
                    {
                    }
                    column(MatrixLine_Colour; TempPrintMatrixContainer_GTT.Colour)
                    {
                    }
                    column(MatrixLine_ColourDescription; TempPrintMatrixContainer_GTT."Colour Description")
                    {
                    }
                    column(MatrixLine_SizeRunCaption; SrLbl)
                    {
                    }
                    column(MatrixLine_SizeRun; TempPrintMatrixContainer_GTT."Size Run")
                    {
                    }
                    column(MatrixLine_UnitPriceCaption; UnitPriceCaptionLbl)
                    {
                    }
                    column(MatrixLine_UnitPrice; TempPrintMatrixContainer_GTT.Price)
                    {
                    }
                    column(MatrixLine_LineDiscountCaption; TempSalesLineLineDiscCaptionLbl)
                    {
                    }
                    column(MatrixLine_LineDiscount; TempPrintMatrixContainer_GTT."Line Discount %")
                    {
                    }
                    column(MatrixLine_DescriptionCaption; TempPrintMatrixContainer_GTT.FieldCaption(Description))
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
                    column(MatrixLine_QuantityCaption; QuantityLbl)
                    {
                    }
                    column(MatrixLine_SizeCaption; SizeLbl)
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
                    column(MatrixLine_SumCaption; TotalOfLbl)
                    {
                    }
                    column(MatrixLine_Sum; TempPrintMatrixContainer_GTT.Sum)
                    {
                    }
                    column(MatrixLine_Item_Picture; TempTenantMedia_GTT.Content)
                    {
                    }
                    column(MatrixLine_LineAmountCaption; AmountLbl)
                    {
                    }
                    column(MatrixLine_LineAmount; TempPrintMatrixContainer_GTT."Line Amount")
                    {
                        AutoFormatExpression = "Sales Header"."Currency Code";
                        AutoFormatType = 1;
                    }
                    column(MatrixLine_PrintNonItemLineCaptions; PrintNonItemLineCaptions_G)
                    {
                    }
                    column(MatrixLine_PrintNonItemDiscountCaption; PrintNonItemDiscountCaption_G)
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
                    column(MatrixLine_SubtotalCaption; SubtotalCaptionLbl)
                    {
                    }
                    column(MatrixLine_TempSalesLineInvDiscAmtCaptn; TempSalesLineInvDiscAmtCaptnLbl)
                    {
                    }
                    column(MatrixLine_TotalExclVATText; TotalExclVATText)
                    {
                    }
                    column(MatrixLine_TotalInclVATText; TotalInclVATText)
                    {
                    }
                    column(MatrixLine_VATAmtLineVATAmtText; TempVATAmountLine.VATAmountText())
                    {
                    }
                    column(MatrixLine_VATDiscountAmountCaption; VATDiscountAmountCaptionLbl)
                    {
                    }
                    column(MatrixLine_TotalText; TotalText)
                    {
                    }
                    column(MatrixLine_PricesInclVAT_SalesHdr; "Sales Header"."Prices Including VAT")
                    {
                    }
                    column(MatrixLine_CurrencyCode; CurrencyCode_G)
                    {
                    }
                    column(MatrixLine_TotalLineAmount; TotalLineAmount_G)
                    {
                    }
                    column(MatrixLine_TotalInvDiscAmount; TotalInvDiscAmount_G)
                    {
                    }
                    column(MatrixLine_VATDiscountAmount; -VATDiscountAmount)
                    {
                        AutoFormatExpression = "Sales Header"."Currency Code";
                        AutoFormatType = 1;
                    }
                    column(MatrixLine_VATBaseAmount; VATBaseAmount)
                    {
                        AutoFormatExpression = "Sales Header"."Currency Code";
                        AutoFormatType = 1;
                    }
                    column(MatrixLine_VATAmount; VATAmount)
                    {
                        AutoFormatExpression = "Sales Header"."Currency Code";
                        AutoFormatType = 1;
                    }
                    column(MatrixLine_TotalAmountInclVAT; TotalAmountInclVAT)
                    {
                        AutoFormatExpression = "Sales Header"."Currency Code";
                        AutoFormatType = 1;
                    }
                    dataitem("Print Matrix Entry Loop"; "Integer")
                    {
                        DataItemTableView = sorting(Number);
                        column(MatrixLine_Size_TempSalesLine; TempSalesLine."BET FN Size")
                        {
                        }
                        dataitem(DimensionLoop3; "Integer")
                        {
                            DataItemTableView = sorting(Number) where(Number = filter(1 ..));
                            column(DimText3; DimText)
                            {
                            }
                            column(DimensionLoop3Number; Number)
                            {
                            }
                            column(LineDimensionsCaption2; LineDimensionsCaptionLbl)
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

                                DimSetEntry2.SetRange("Dimension Set ID", TempSalesLine."Dimension Set ID");
                            end;
                        }
                        dataitem("Sales Comment Line 3"; "Sales Comment Line")
                        {
                            DataItemTableView = sorting("No.", "Document Line No.", "Line No.", "Document Type") where("Document Type" = const("Return Order"));
                            column(LineNo_SalesCommentLine3; "Line No.")
                            {
                            }
                            column(SizeFromComment; SizeFromComment_G)
                            {
                            }
                            column(Comment_SalesCommentLine3; Comment)
                            {
                            }

                            trigger OnAfterGetRecord()
                            begin
                                // FN TB 22.07.14 ...
                                if FirstCommentLine_G then begin
                                    SizeFromComment_G := StrSubstNo('%1 %2', SizeLbl, TempSalesLine."BET FN Size");
                                    FirstCommentLine_G := false;
                                end else
                                    Clear(SizeFromComment_G);
                                // ... FN TB 22.07.14
                            end;

                            trigger OnPreDataItem()
                            begin
                                // FN TB 22.07.14 ...
                                SetRange("No.", TempSalesLine."Document No.");
                                SetRange("Document Line No.", TempSalesLine."Line No.");

                                FirstCommentLine_G := true;
                                // ... FN TB 22.07.14
                            end;
                        }

                        trigger OnAfterGetRecord()
                        begin
                            // FN TB 22.07.14 ...
                            if Number = 1 then
                                TempPrintMatrixContainerEntry_GTT.FindSet()
                            else
                                TempPrintMatrixContainerEntry_GTT.Next();

                            TempSalesLine.Get(TempPrintMatrixContainerEntry_GTT."Document Type",
                              TempPrintMatrixContainerEntry_GTT."Document No.", TempPrintMatrixContainerEntry_GTT."Document Line No.");
                            // ... FN TB 22.07.14
                        end;

                        trigger OnPreDataItem()
                        begin
                            // FN TB 22.07.14 ...
                            TempPrintMatrixContainerEntry_GTT.SetRange("Entry No.", TempPrintMatrixContainer_GTT."Entry No.");

                            SetRange(Number, 1, TempPrintMatrixContainerEntry_GTT.Count());
                            // ... FN TB 22.07.14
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
                        // FN TB 22.07.14 ...
                        if Number = 1 then begin
                            TempPrintMatrixContainer_GTT.FindSet();
                            PrintNonItemLineCaptions_G := not (TempPrintMatrixContainer_GTT.Type in [TempPrintMatrixContainer_GTT.Type::Item, TempPrintMatrixContainer_GTT.Type::" "]);
                        end else begin // Nichtartikelzeilen-Überschriften drucken, wenn nach einer Artikelzeile eine Nichtartikelzeile kommt
                            LastLineWasItemLine_L := TempPrintMatrixContainer_GTT.Type in [TempPrintMatrixContainer_GTT.Type::Item, TempPrintMatrixContainer_GTT.Type::" "];
                            TempPrintMatrixContainer_GTT.Next();
                            PrintNonItemLineCaptions_G := LastLineWasItemLine_L and not (TempPrintMatrixContainer_GTT.Type in [TempPrintMatrixContainer_GTT.Type::Item, TempPrintMatrixContainer_GTT.Type::" "]);
                        end;

                        // FN TB 12.08.14 ...
                        Clear(TempBlob_GC);
                        TempTenantMedia_GTT.Reset();
                        TempTenantMedia_GTT.DeleteAll();
                        if TempPrintMatrixContainer_GTT.Type = TempPrintMatrixContainer_GTT.Type::Item then begin
                            Item_GT.Get(TempPrintMatrixContainer_GTT."No.");
                            if PrintItemPicture_G then begin
                                RecRef_LTR.GetTable(Item_GT);
                                if FashionDocumentMgt_LC.GetPictureForRecord(TempBlob_GC, RecRef_LTR) then begin
                                    TempBlob_GC.CreateInStream(InStream_L);
                                    TempTenantMedia_GTT.Content.CreateOutStream(OutStream_L);
                                    CopyStream(OutStream_L, InStream_L);
                                end;
                            end;
                        end else begin
                            Clear(Item_GT);
                            PrintNonItemDiscountCaption_G := PrintNonItemDiscountCaption_G or (TempPrintMatrixContainer_GTT."Line Discount %" <> 0);
                        end;
                        // ... FN TB 12.08.14

                        if (TempPrintMatrixContainer_GTT.Type = TempPrintMatrixContainer_GTT.Type::"G/L Account") and (not ShowInternalInfo) then
                            TempPrintMatrixContainer_GTT."No." := '';

                        TempPrintMatrixContainer_GTT.TranslateSizes(TempPrintMatrixContainer_GTT, Customer_GT."Language Code");

                        PrintSecondMatrixLine_G := (TempPrintMatrixContainer_GTT."Size 13" <> ''); // 12 Größen in einer Zeile
                        PrintThirdMatrixLine_G := (TempPrintMatrixContainer_GTT."Size 25" <> ''); // FN ROP 15.06.18
                        PrintFourthMatrixLine_G := (TempPrintMatrixContainer_GTT."Size 37" <> ''); // FN ROP 15.06.18
                                                                                                   // ... FN TB 22.07.14

                        ReportNo_G := GetReportNo(TempPrintMatrixContainer_GTT."No."); //BEDAV SF 28.03.15

                    end;

                    trigger OnPreDataItem()
                    begin
                        // FN TB 22.07.14 ...
                        if not PrintMatrix_G then
                            CurrReport.Break();

                        TempPrintMatrixContainer_GTT.Reset();
                        SetRange(Number, 1, TempPrintMatrixContainer_GTT.Count());

                        PrintNonItemDiscountCaption_G := false;
                        // ... FN TB 22.07.14
                    end;
                }
                dataitem(VATCounter; "Integer")
                {
                    DataItemTableView = sorting(Number);
                    column(VATAmtLineVATBase; TempVATAmountLine."VAT Base")
                    {
                        AutoFormatExpression = "Sales Header"."Currency Code";
                        AutoFormatType = 1;
                    }
                    column(VATAmtLineVATAmt; TempVATAmountLine."VAT Amount")
                    {
                        AutoFormatExpression = "Sales Header"."Currency Code";
                        AutoFormatType = 1;
                    }
                    column(VATAmtLineLineAmt; TempVATAmountLine."Line Amount")
                    {
                        AutoFormatExpression = "Sales Header"."Currency Code";
                        AutoFormatType = 1;
                    }
                    column(VATAmtLineInvDiscBaseAmt; TempVATAmountLine."Inv. Disc. Base Amount")
                    {
                        AutoFormatExpression = "Sales Header"."Currency Code";
                        AutoFormatType = 1;
                    }
                    column(VATAmtLineInvDiscAmt; TempVATAmountLine."Invoice Discount Amount")
                    {
                        AutoFormatExpression = "Sales Header"."Currency Code";
                        AutoFormatType = 1;
                    }
                    column(VATAmtLineVATPercentage; TempVATAmountLine."VAT %")
                    {
                        DecimalPlaces = 0 : 5;
                    }
                    column(VATAmtLineVATIdentifier; TempVATAmountLine."VAT Identifier")
                    {
                    }
                    column(VATAmtSpecificationCaptn; VATAmtSpecificationCaptnLbl)
                    {
                    }
                    column(VATAmtLineVATIdentifrCptn; VATAmtLineVATIdentifrCptnLbl)
                    {
                    }
                    column(InvDiscBaseAmtCaption; InvDiscBaseAmtCaptionLbl)
                    {
                    }
                    column(LineAmtCaption; LineAmtCaptionLbl)
                    {
                    }
                    column(TotalCaption; TotalCaptionLbl)
                    {
                    }
                    column(VATPercentageCaption; VATPercentageCaptionLbl)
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
                    column(InvDiscAmtCaption; InvDiscAmtCaptionLbl)
                    {
                    }

                    trigger OnAfterGetRecord()
                    begin
                        TempVATAmountLine.GetLine(Number);
                    end;

                    trigger OnPreDataItem()
                    begin
                        if VATAmount = 0 then
                            CurrReport.Break();
                        SetRange(Number, 1, TempVATAmountLine.Count());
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
                    column(VALVATBaseLCY; VALVATBaseLCY)
                    {
                        AutoFormatType = 1;
                    }
                    column(VALVATAmountLCY; VALVATAmountLCY)
                    {
                        AutoFormatType = 1;
                    }
                    column(VATAmtLineVATPercentage2; TempVATAmountLine."VAT %")
                    {
                        DecimalPlaces = 0 : 5;
                    }
                    column(VATAmtLineVATIdentifier2; TempVATAmountLine."VAT Identifier")
                    {
                    }
                    column(VALTotalCaption; TotalCaptionLbl)
                    {
                    }
                    column(VALVATPercentageCaption; VATPercentageCaptionLbl)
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

                    trigger OnAfterGetRecord()
                    begin
                        TempVATAmountLine.GetLine(Number);

                        VALVATBaseLCY := Round(CurrExchRate.ExchangeAmtFCYToLCY(
                              "Sales Header"."Posting Date", "Sales Header"."Currency Code",
                              TempVATAmountLine."VAT Base", "Sales Header"."Currency Factor"));
                        VALVATAmountLCY := Round(CurrExchRate.ExchangeAmtFCYToLCY(
                              "Sales Header"."Posting Date", "Sales Header"."Currency Code",
                              TempVATAmountLine."VAT Amount", "Sales Header"."Currency Factor"));
                    end;

                    trigger OnPreDataItem()
                    begin
                        if (not GLSetup."Print VAT specification in LCY") or
                           ("Sales Header"."Currency Code" = '') or
                           (TempVATAmountLine.GetTotalVATAmount() = 0)
                        then
                            CurrReport.Break();

                        SetRange(Number, 1, TempVATAmountLine.Count());

                        if GLSetup."LCY Code" = '' then
                            VALSpecLCYHeader := VatAmountSpecificationLbl + LocalCurrencyLbl
                        else
                            VALSpecLCYHeader := VatAmountSpecificationLbl + Format(GLSetup."LCY Code");

                        CurrExchRate.FindCurrency("Sales Header"."Posting Date", "Sales Header"."Currency Code", 1);
                        VALExchRate := StrSubstNo(ExchangeRateLbl, CurrExchRate."Relational Exch. Rate Amount", CurrExchRate."Exchange Rate Amount");
                    end;
                }
                dataitem(Total; "Integer")
                {
                    DataItemTableView = sorting(Number) where(Number = const(1));
                    column(ShipToAddr8; ShipToAddr[8])
                    {
                    }
                    column(ShipToAddr7; ShipToAddr[7])
                    {
                    }
                    column(ShipToAddr6; ShipToAddr[6])
                    {
                    }
                    column(ShipToAddr5; ShipToAddr[5])
                    {
                    }
                    column(ShipToAddr4; ShipToAddr[4])
                    {
                    }
                    column(ShipToAddr3; ShipToAddr[3])
                    {
                    }
                    column(ShipToAddr2; ShipToAddr[2])
                    {
                    }
                    column(ShipToAddr1; ShipToAddr[1])
                    {
                    }
                    column(ShowShippingAddr; ShowShippingAddr)
                    {
                    }
                    column(ShiptoAddrCaption; ShiptoAddrCaptionLbl)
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
                end;

                trigger OnPostDataItem()
                begin
                    if not CurrReport.Preview() then
                        SalesCountPrinted.Run("Sales Header");
                end;

                trigger OnPreDataItem()
                begin
                    NoOfLoops := Abs(NoOfCopies) + 1;
                    CopyText := '';
                    SetRange(Number, 1, NoOfLoops);
                end;
            }

            trigger OnAfterGetRecord()
            var
                BETFNFashionSetup: Record "BET FN Fashion Setup";
                BETCODFunctions: Codeunit "BET COD Functions";
                BETFNBarcodeMgt: Codeunit "BET FN Barcode Mgt";
                Language_LC: Codeunit Language;
                SalesPost: Codeunit "Sales-Post";
            begin
                // FN TB 22.07.14 ...
                Customer_GT.Get("Sell-to Customer No.");
                "Language Code" := Customer_GT."Language Code";
                // ... FN TB 22.07.14
                CurrReport.Language := Language_LC.GetLanguageIdOrDefault("Language Code");

                //CompanyInfo.Get(); FN TB: wird schon im OnInitReport gemacht

                if RespCenter.Get("Responsibility Center") then begin
                    FormatAddr.RespCenter(CompanyAddr, RespCenter);
                    CompanyInfo."Phone No." := RespCenter."Phone No.";
                    CompanyInfo."Fax No." := RespCenter."Fax No.";
                end else
                    FormatAddr.Company(CompanyAddr, CompanyInfo);

                DimSetEntry1.SetRange("Dimension Set ID", "Dimension Set ID");

                if "Salesperson Code" = '' then begin
                    Clear(SalesPurchPerson);
                    SalesPersonText := '';
                end else begin
                    SalesPurchPerson.Get("Salesperson Code");
                    SalesPersonText := SalespersonLbl;
                end;
                if "Your Reference" = '' then
                    ReferenceText := ''
                else
                    ReferenceText := CopyStr(FieldCaption("Your Reference"), 1, MaxStrLen(ReferenceText));
                if "VAT Registration No." = '' then
                    VATNoText := ''
                else
                    VATNoText := CopyStr(FieldCaption("VAT Registration No."), 1, MaxStrLen(VATNoText));
                if "Currency Code" = '' then begin
                    GLSetup.TestField("LCY Code");
                    TotalText := StrSubstNo(TotalOfLbl, GLSetup."LCY Code");
                    TotalInclVATText := StrSubstNo(TotalInclVatLbl, GLSetup."LCY Code");
                    TotalExclVATText := StrSubstNo(TotalExclVatLbl, GLSetup."LCY Code");
                    CurrencyCode_G := GLSetup."LCY Code"; // FN TB 22.07.14
                end else begin
                    TotalText := StrSubstNo(TotalOfLbl, "Currency Code");
                    TotalInclVATText := StrSubstNo(TotalInclVatLbl, "Currency Code");
                    TotalExclVATText := StrSubstNo(TotalExclVatLbl, "Currency Code");
                    CurrencyCode_G := "Currency Code"; // FN TB 22.07.14
                end;
                FormatAddr.SalesHeaderBillTo(CustAddr, "Sales Header");

                FormatAddr.SalesHeaderShipTo(ShipToAddr, CustAddr, "Sales Header"); //BEDAV HW 12.09.16 +CustAddr
                ShowShippingAddr := "Sell-to Customer No." <> "Bill-to Customer No.";
                for i := 1 to ArrayLen(ShipToAddr) do
                    if ShipToAddr[i] <> CustAddr[i] then
                        ShowShippingAddr := true;
                if LogInteraction then
                    if not CurrReport.Preview() then
                        if "Bill-to Contact No." <> '' then
                            SegManagement.LogDocument(
                              18, "No.", 0, 0, Database::Contact, "Bill-to Contact No.", "Salesperson Code",
                              "Campaign No.", "Posting Description", "Opportunity No.")
                        else
                            SegManagement.LogDocument(
                              18, "No.", 0, 0, Database::Customer, "Bill-to Customer No.", "Salesperson Code",
                              "Campaign No.", "Posting Description", "Opportunity No.");

                // FN TB 22.07.14 ...

                // aus OnAfterGetRecord vom CopyLoop geholt ...
                Clear(TempSalesLine);
                Clear(SalesPost);
                TempSalesLine.DeleteAll();
                TempVATAmountLine.DeleteAll();
                SalesPost.GetSalesLines("Sales Header", TempSalesLine, 0);
                TempSalesLine.CalcVATAmountLines(0, "Sales Header", TempSalesLine, TempVATAmountLine);
                TempSalesLine.UpdateVATOnLines(0, "Sales Header", TempSalesLine, TempVATAmountLine);
                VATAmount := TempVATAmountLine.GetTotalVATAmount();
                VATBaseAmount := TempVATAmountLine.GetTotalVATBase();
                VATDiscountAmount :=
                  TempVATAmountLine.GetTotalVATDiscount("Sales Header"."Currency Code", "Sales Header"."Prices Including VAT");
                TotalAmountInclVAT := TempVATAmountLine.GetTotalAmountInclVAT();
                TotalLineAmount_G := TempVATAmountLine.GetTotalLineAmount(false, ''); // FN TB 22.07.14
                TotalInvDiscAmount_G := TempVATAmountLine.GetTotalInvDiscAmount(); // FN TB 22.07.14
                // ... aus OnAfterGetRecord

                if PrintMatrix_G then begin
                    TempPrintMatrixContainer_GTT.Reset();
                    TempPrintMatrixContainer_GTT.DeleteAll();
                    TempPrintMatrixContainerEntry_GTT.Reset();
                    TempPrintMatrixContainerEntry_GTT.DeleteAll();
                    TempPrintMatrixContainer_GTT.FillPrintContainerFromT36RetOr("Sales Header"
                                                                                , TempPrintMatrixContainer_GTT
                                                                                , TempPrintMatrixContainerEntry_GTT
                                                                                , PrintAllSizes_G
                                                                                , CompressSizes_G //FN ROP 14.06.18
                                                                                );
                end;
                // ... FN TB 22.07.14

                BETFNFashionSetup.Get();
                if BETFNFashionSetup."Create Barcodes with BE-Code" then begin
                    BETCODFunctions.SetHeight(5); //adjust inches if size in rdlc changes
                    BETCODFunctions.SetWidth(22); //adjust inches if size in rdlc changes

                    Clear(DocNoBarcodeBase64);
                    DocNoBarcodeBase64 := BETFNBarcodeMgt.CreateBase64ForRDLC(BETCODFunctions.CreateCode128("Sales Header"."No."));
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
                        ToolTip = 'Specifies the Log Interaction.';
                        Enabled = LogInteractionEnable;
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
                                CompressSizes_G := false;//FN ROP 18.06.18
                            end;
                        end;
                    }
                    field(PrintAllSizes; PrintAllSizes_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Print all sizes';
                        ToolTip = 'Specifies whether to print all sizes.';
                        Enabled = PrintMatrix_G;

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
                        ToolTip = 'Specifies whether to compress sizes.';
                        Enabled = PrintMatrix_G;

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
                        ToolTip = 'Specifies whether to print the logo.';
                        Visible = ShowPrintLogo_G;
                    }
                    field(PrintItemPicture; PrintItemPicture_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Print Item Picture';
                        ToolTip = 'Specifies whether to print the item picture.';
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

        // FN TB 22.07.14 ...
        ShowPrintLogo_G := SalesSetup."Logo Position on Documents" <> SalesSetup."Logo Position on Documents"::"No Logo";
        if not ShowPrintLogo_G then
            PrintLogo_G := false;
        // ... FN TB 22.07.14
    end;

    trigger OnPreReport()
    begin
        if not CurrReport.UseRequestPage() then
            InitLogInteraction();

        // FN TB 22.07.14 ...
        if PrintLogo_G then
            case SalesSetup."Logo Position on Documents" of
                SalesSetup."Logo Position on Documents"::"No Logo":
                    ;
                SalesSetup."Logo Position on Documents"::Left:
                    begin
                        CompanyInfo3.Get();
                        CompanyInfo3.CalcFields(Picture);
                    end;
                SalesSetup."Logo Position on Documents"::Center:
                    begin
                        CompanyInfo1.Get();
                        CompanyInfo1.CalcFields(Picture);
                    end;
                SalesSetup."Logo Position on Documents"::Right:
                    begin
                        CompanyInfo2.Get();
                        CompanyInfo2.CalcFields(Picture);
                    end;
            end;
        // ... FN TB 22.07.14
    end;

    var
        TempPrintMatrixContainerEntry_GTT: Record "BET FN Print Matrix Cntr Ent" temporary;
        TempPrintMatrixContainer_GTT: Record "BET FN Print Matrix Container" temporary;
        CompanyInfo: Record "Company Information";
        CompanyInfo1: Record "Company Information";
        CompanyInfo2: Record "Company Information";
        CompanyInfo3: Record "Company Information";
        CurrExchRate: Record "Currency Exchange Rate";
        Customer_GT: Record Customer;
        DimSetEntry1: Record "Dimension Set Entry";
        DimSetEntry2: Record "Dimension Set Entry";
        GLSetup: Record "General Ledger Setup";
        Item_GT: Record Item;
        RespCenter: Record "Responsibility Center";
        SalesSetup: Record "Sales & Receivables Setup";
        TempSalesLine: Record "Sales Line" temporary;
        SalesPurchPerson: Record "Salesperson/Purchaser";
        TempTenantMedia_GTT: Record "Tenant Media" temporary;
        TempVATAmountLine: Record "VAT Amount Line" temporary;
        FormatAddr: Codeunit "Format Address";
        SalesCountPrinted: Codeunit "Sales-Printed";
        SegManagement: Codeunit SegManagement;
        TempBlob_GC: Codeunit "Temp Blob";
        CompressSizes_G: Boolean;
        Continue: Boolean;
        FirstCommentLine_G: Boolean;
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
        PrintSecondMatrixLine_G: Boolean;
        PrintThirdMatrixLine_G: Boolean;
        ShowInternalInfo: Boolean;
        ShowPrintLogo_G: Boolean;
        ShowShippingAddr: Boolean;
        CurrencyCode_G: Code[10];
        ReportNo_G: Code[20];
        TempSalesLineNo: Code[20];
        SalesLineQuantity: Decimal;
        TotalAmountInclVAT: Decimal;
        TotalInvDiscAmount_G: Decimal;
        TotalLineAmount_G: Decimal;
        VALVATAmountLCY: Decimal;
        VALVATBaseLCY: Decimal;
        VATAmount: Decimal;
        VATBaseAmount: Decimal;
        VATDiscountAmount: Decimal;
        i: Integer;
        NoOfCopies: Integer;
        NoOfLoops: Integer;
        TempSalesLineLineNo: Integer;
        TypeInt: Integer;
        AccNoCaptionLbl: Label 'Account No.';
        AmountCaptionLbl: Label 'Amount';
        AmountLbl: Label 'Amount';
        BankNameCaptionLbl: Label 'Bank';
        ColourLbl: Label 'Colour';
        CopyLbl: Label ' COPY';
        DocDateCaptionLbl: Label 'Document Date';
        EmailCaptionLbl: Label 'E-Mail';
        ExchangeRateLbl: Label 'Exchange rate: %1/%2', Comment = '%1 %2';
        FaxNoCaptionLbl: Label 'Fax No.';
        GiroNoCaptionLbl: Label 'Giro No.';
        HdrDimCaptionLbl: Label 'Header Dimensions';
        HomePageCaptionLbl: Label 'Home Page';
        InvDiscAmtCaptionLbl: Label 'Invoice Discount Amount';
        InvDiscBaseAmtCaptionLbl: Label 'Inv. Disc. Base Amount';
        LineAmtCaptionLbl: Label 'Line Amount';
        LineDimensionsCaptionLbl: Label 'Line Dimensions';
        LocalCurrencyLbl: Label 'Local Currency';
        PageLbl: Label 'Page %1', Comment = '%1';
        PhNoCaptionLbl: Label 'Phone No.';
        QuantityLbl: Label 'Quantity';
        ReturnOrderConfirmationLbl: Label 'Return Order Confirmation %1', Comment = '%1';
        ReturnOrderNoCaptionLbl: Label 'Return Order No.';
        SalespersonLbl: Label 'Salesperson';
        ShiptoAddrCaptionLbl: Label 'Ship-to Address';
        SizeLbl: Label 'Size';
        SrLbl: Label 'SR';
        SubtotalCaptionLbl: Label 'Subtotal';
        TempSalesLineInvDiscAmtCaptnLbl: Label 'Invoice Discount Amount';
        TempSalesLineLineDiscCaptionLbl: Label 'Disc. %';
        TotalCaptionLbl: Label 'Total';
        TotalExclVatLbl: Label 'Total %1 Excl. VAT', Comment = '%1';
        TotalInclVatLbl: Label 'Total %1 Incl. VAT', Comment = '%1';
        TotalOfLbl: Label 'Total %1', Comment = '%1';
        UnitPriceCaptionLbl: Label 'Unit Price';
        UomLbl: Label 'UOM';
        VATAmountCaptionLbl: Label 'VAT Amount';
        VatAmountSpecificationLbl: Label 'VAT Amount Specification in ';
        VATAmtLineVATIdentifrCptnLbl: Label 'VAT Identifier';
        VATAmtSpecificationCaptnLbl: Label 'VAT Amount Specification';
        VATBaseCaptionLbl: Label 'VAT Base';
        VATDiscountAmountCaptionLbl: Label 'Payment Discount on VAT';
        VATIdentifierCaptionLbl: Label 'VAT Identifier';
        VATPercentageCaptionLbl: Label 'VAT %';
        VATRegNoCaptionLbl: Label 'VAT Reg. No.';
        DocNoBarcodeBase64: Text;
        CopyText: Text[30];
        SalesPersonText: Text[30];
        CompanyAddr: array[8] of Text[50];
        CustAddr: array[8] of Text[50];
        ShipToAddr: array[8] of Text[50];
        SizeFromComment_G: Text[50];
        TotalExclVATText: Text[50];
        TotalInclVATText: Text[50];
        TotalText: Text[50];
        VALExchRate: Text[50];
        OldDimText: Text[75];
        ReferenceText: Text[80];
        VALSpecLCYHeader: Text[80];
        VATNoText: Text[80];
        DimText: Text[120];

    /// <summary>
    /// InitLogInteraction.
    /// </summary>
    procedure InitLogInteraction()
    begin
        LogInteraction := SegManagement.FindInteractionTemplateCode(Enum::"Interaction Log Entry Document Type"::"Sales Return Order") <> '';
    end;

    /// <summary>
    /// InitializeRequest.
    /// </summary>
    /// <param name="ShowInternalInfoFrom">Boolean.</param>
    /// <param name="LogInteractionFrom">Boolean.</param>
    procedure InitializeRequest(ShowInternalInfoFrom: Boolean; LogInteractionFrom: Boolean)
    begin
        InitLogInteraction();
        ShowInternalInfo := ShowInternalInfoFrom;
        LogInteraction := LogInteractionFrom;
    end;

    /// <summary>
    /// GetReportNo.
    /// </summary>
    /// <param name="ItemNo_P">Code[20].</param>
    /// <returns>Return value of type Code[20].</returns>
    procedure GetReportNo(ItemNo_P: Code[20]): Code[20]
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
        Item_LT: Record Item;
    begin
        //BEDAV SF 28.03.15...
        if not FashionSetup_LT.Get() then
            exit(ItemNo_P);

        if not Item_LT.Get(ItemNo_P) then
            exit(ItemNo_P);

        if FashionSetup_LT."Use Item No. 2 in Reports" then
            exit(Item_LT."No. 2");

        exit(ItemNo_P);
        //...BEDAV SF 28.03.15
    end;
}

