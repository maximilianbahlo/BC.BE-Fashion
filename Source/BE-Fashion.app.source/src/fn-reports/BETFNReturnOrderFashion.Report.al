/// <summary>
/// [fn-reports]
/// Modules: 
/// </summary>
report 5079321 "BET FN Return Order Fashion"
{
    // HB      TB  23.07.14 Bericht 6641 kopiert und angepasst
    // FN      TB  12.08.14 Artikelbild wird jetzt aus Fashion-Dokumenten geholt
    // BEDAV   HW  09.09.16 Picture auskommentiert
    // beterna CLI 13.11.17 - Druck Lieferantenartikelnr. wenn Kennzeichen "Kred.-Farben verwenden" gesetzt ist
    //                      - wenn Kennzeichen "Kred.-Farben verwenden" gesetzt ist wird keine Farbbeschreibung gedruckt
    //                      - Druck Reklamationsgrundbeschreibung
    // beterna ROP 14.06.18 #1141, Anp. Purchase Header - OnAfterGetRecord()

    ApplicationArea = All;
    UsageCategory = None;
    DefaultLayout = RDLC;
    RDLCLayout = 'layout/ReturnOrderFN.rdlc';
    Caption = 'Return Order';
    PreviewMode = PrintLayout;

    dataset
    {
        dataitem("Purchase Header"; "Purchase Header")
        {
            DataItemTableView = sorting("Document Type", "No.") where("Document Type" = const("Return Order"));
            RequestFilterFields = "No.", "Buy-from Vendor No.", "No. Printed";
            RequestFilterHeading = 'Purchase Return Order';
            column(No_PurchHdr; "No.")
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
                    column(ReturnOrderCopyText; StrSubstNo(ReturnOrderLbl, CopyText))
                    {
                    }
                    column(CompanyAddr1; CompanyAddr[1])
                    {
                    }
                    column(CompanyAddr2; CompanyAddr[2])
                    {
                    }
                    column(CompanyAddr3; CompanyAddr[3])
                    {
                    }
                    column(CompanyAddr4; CompanyAddr[4])
                    {
                    }
                    column(CompanyInfoPhoneNo; CompanyInfo."Phone No.")
                    {
                    }
                    column(CompanyInfoHomePage; CompanyInfo."Home Page")
                    {
                    }
                    column(CompanyInfoEmail; CompanyInfo."E-Mail")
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
                    column(DocumentDate_PurchHdr; Format("Purchase Header"."Document Date", 0, 4))
                    {
                    }
                    column(VATNoText; VATNoText)
                    {
                    }
                    column(VATRegNo_PurchHdr; "Purchase Header"."VAT Registration No.")
                    {
                    }
                    column(PurchaserText; PurchaserText)
                    {
                    }
                    column(SalesPurchPersonName; SalesPurchPerson.Name)
                    {
                    }
                    column(ReferenceText; ReferenceText)
                    {
                    }
                    column(yourReference_PurchHdr; "Purchase Header"."Your Reference")
                    {
                    }
                    column(CompanyAddr5; CompanyAddr[5])
                    {
                    }
                    column(CompanyAddr6; CompanyAddr[6])
                    {
                    }
                    column(BuyfromVendNo_PurchHdr; "Purchase Header"."Buy-from Vendor No.")
                    {
                    }
                    column(BuyFromAddr1; BuyFromAddr[1])
                    {
                    }
                    column(BuyFromAddr2; BuyFromAddr[2])
                    {
                    }
                    column(BuyFromAddr3; BuyFromAddr[3])
                    {
                    }
                    column(BuyFromAddr4; BuyFromAddr[4])
                    {
                    }
                    column(BuyFromAddr5; BuyFromAddr[5])
                    {
                    }
                    column(BuyFromAddr6; BuyFromAddr[6])
                    {
                    }
                    column(BuyFromAddr7; BuyFromAddr[7])
                    {
                    }
                    column(BuyFromAddr8; BuyFromAddr[8])
                    {
                    }
                    column(PageCaption; StrSubstNo(PageLbl, ''))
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
                    column(ReturnOrderNoCaption; ReturnOrderNoCaptionLbl)
                    {
                    }
                    column(DocumentDateCaption; DocumentDateCaptionLbl)
                    {
                    }
                    column(EmailCaption; EmailCaptionLbl)
                    {
                    }
                    column(HomePageCaption; HomePageCaptionLbl)
                    {
                    }
                    column(BuyfromVendNo_PurchHdrCaption; "Purchase Header".FieldCaption("Buy-from Vendor No."))
                    {
                    }
                    column(Picture_CompanyInfo; CompanyInfo.Picture)
                    {
                    }
                }
                dataitem(DimensionLoop1; "Integer")
                {
                    DataItemLinkReference = "Purchase Header";
                    DataItemTableView = sorting(Number) where(Number = filter(1 ..));
                    column(DimText; DimText)
                    {
                    }
                    column(DimensionLoop1Number; Number)
                    {
                    }
                    column(HdrDimsCaption; HdrDimsCaptionLbl)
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
                dataitem("Purch. Comment Line"; "Purch. Comment Line")
                {
                    DataItemLink = "Document Type" = field("Document Type"), "No." = field("No.");
                    DataItemLinkReference = "Purchase Header";
                    DataItemTableView = sorting("Document Type", "No.", "Document Line No.", "Line No.") where("Document Line No." = const(0));
                    column(LineNo_PurchCommentLine; "Line No.")
                    {
                    }
                    column(Comment_PurchCommentLine; Comment)
                    {
                    }
                }
                dataitem("Purchase Line"; "Purchase Line")
                {
                    DataItemLink = "Document Type" = field("Document Type"), "Document No." = field("No.");
                    DataItemLinkReference = "Purchase Header";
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
                    column(LineAmt_TempPurchLine; TempPurchLine."Line Amount")
                    {
                        AutoFormatExpression = "Purchase Line"."Currency Code";
                        AutoFormatType = 1;
                    }
                    column(Description_TempPurchLine; "Purchase Line".Description)
                    {
                    }
                    column(Description_TempPurchLineCaption; "Purchase Line".FieldCaption(Description))
                    {
                    }
                    column(No_TempPurchLine; ReportItemNo_G)
                    {
                    }
                    column(No_TempPurchLineCaption; "Purchase Line".FieldCaption("No."))
                    {
                    }
                    column(Quantity_TempPurchLine; "Purchase Line".Quantity)
                    {
                    }
                    column(Quantity_TempPurchLineCaption; "Purchase Line".FieldCaption(Quantity))
                    {
                    }
                    column(UnitofMeasure_TempPurchLine; "Purchase Line"."Unit of Measure")
                    {
                    }
                    column(UnitofMeasure_TempPurchLineCaption; "Purchase Line".FieldCaption("Unit of Measure"))
                    {
                    }
                    column(DirectUnitCost_TempPurchLine; "Purchase Line"."Direct Unit Cost")
                    {
                        AutoFormatExpression = "Purchase Header"."Currency Code";
                        AutoFormatType = 2;
                    }
                    column(DirectUnitCostCaption; DirectUnitCostCaptionLbl)
                    {
                    }
                    column(LineDiscount_TempPurchLine; "Purchase Line"."Line Discount %")
                    {
                    }
                    column(DiscPercentCaption; DiscPercentCaptionLbl)
                    {
                    }
                    column(AllowInvDisc_TempPurchLine; "Purchase Line"."Allow Invoice Disc.")
                    {
                    }
                    column(VATIdentifier_TempPurchLine; "Purchase Line"."VAT Identifier")
                    {
                    }
                    column(VATIdentifier_TempPurchLineCaption; "Purchase Line".FieldCaption("VAT Identifier"))
                    {
                    }
                    column(AllInvDiscYesNo_TempPurchLine; Format("Purchase Line"."Allow Invoice Disc."))
                    {
                    }
                    column(TempPurchLineInvDiscountAmt; -TempPurchLine."Inv. Discount Amount")
                    {
                        AutoFormatExpression = "Purchase Line"."Currency Code";
                        AutoFormatType = 1;
                    }
                    column(TempPurchLineLnAmtInvDiscAmt; TempPurchLine."Line Amount" - TempPurchLine."Inv. Discount Amount")
                    {
                        AutoFormatExpression = "Purchase Header"."Currency Code";
                        AutoFormatType = 1;
                    }
                    column(TotalInclVATText; TotalInclVATText)
                    {
                    }
                    column(TotalSubTotal; TotalSubTotal)
                    {
                        AutoFormatExpression = "Purchase Header"."Currency Code";
                        AutoFormatType = 1;
                    }
                    column(TotalInvoiceDiscountAmount; TotalInvoiceDiscountAmount)
                    {
                        AutoFormatExpression = "Purchase Header"."Currency Code";
                        AutoFormatType = 1;
                    }
                    column(TotalAmount; TotalAmount)
                    {
                        AutoFormatExpression = "Purchase Header"."Currency Code";
                        AutoFormatType = 1;
                    }
                    column(VATAmtLineVATAmtText; TempVATAmountLine.VATAmountText())
                    {
                    }
                    column(VATAmt; VATAmount)
                    {
                        AutoFormatExpression = "Purchase Header"."Currency Code";
                        AutoFormatType = 1;
                    }
                    column(PurchLnLnAmtInvDiscAmtVATAmt; TempPurchLine."Line Amount" - TempPurchLine."Inv. Discount Amount" + VATAmount)
                    {
                        AutoFormatExpression = "Purchase Header"."Currency Code";
                        AutoFormatType = 1;
                    }
                    column(TotalExclVATText; TotalExclVATText)
                    {
                    }
                    column(VATDiscountAmt; -VATDiscountAmount)
                    {
                        AutoFormatExpression = "Purchase Header"."Currency Code";
                        AutoFormatType = 1;
                    }
                    column(VATBaseDisc_PurchHdr; "Purchase Header"."VAT Base Discount %")
                    {
                    }
                    column(VATBaseAmt; VATBaseAmount)
                    {
                        AutoFormatExpression = "Purchase Header"."Currency Code";
                        AutoFormatType = 1;
                    }
                    column(TotalAmtInclVAT; TotalAmountInclVAT)
                    {
                        AutoFormatExpression = "Purchase Header"."Currency Code";
                        AutoFormatType = 1;
                    }
                    column(AllowInvDisc_TempPurchLineCaption; "Purchase Line".FieldCaption("Allow Invoice Disc."))
                    {
                    }
                    column(AllowInvoiceDiscCaption; AllowInvoiceDiscCaptionLbl)
                    {
                    }
                    column(AmtCaption; AmtCaptionLbl)
                    {
                    }
                    column(TempPurchLineInvDiscAmtCaption; TempPurchLineInvDiscAmtCaptionLbl)
                    {
                    }
                    column(SubtotalCaption; SubtotalCaptionLbl)
                    {
                    }
                    column(VATDiscAmtCaption; VATDiscAmtCaptionLbl)
                    {
                    }
                    column(TotalText; TotalText)
                    {
                    }
                    column(PricesIncVAT_PurchHdr; "Purchase Header"."Prices Including VAT")
                    {
                    }
                    column(SizeRun_PurchaseLineCaption; SrLbl)
                    {
                    }
                    column(SizeRun_PurchaseLine; "Purchase Line"."BET FN Size Run")
                    {
                    }
                    column(Size_PurchaseLineCaption; SizeLbl)
                    {
                    }
                    column(Size_PurchaseLine; "Purchase Line"."BET FN Size")
                    {
                    }
                    column(Colour_PurchaseLineCaption; ColourLbl)
                    {
                    }
                    column(Colour_PurchaseLine; "Purchase Line"."BET FN Colour")
                    {
                    }
                    column(ColourDescription_PurchaseLine; "Purchase Line"."BET FN Colour Description")
                    {
                    }
                    column(Picture_Item; TempTenantMedia_GTT.Content)
                    {
                    }
                    column(LineNo_PurchaseLine; "Purchase Line"."Line No.")
                    {
                    }
                    column(ReturnReasonDescription_TempPurchLineCaption; ReturnReasonLbl)
                    {
                    }
                    column(ReturnReasonDescription_TempPurchLine; ReturnReasonDescription_G)
                    {
                    }
                    dataitem(DimensionLoop2; "Integer")
                    {
                        DataItemTableView = sorting(Number) where(Number = filter(1 ..));
                        column(DimText1; DimText)
                        {
                        }
                        column(DimensionLoop2Number; Number)
                        {
                        }
                        column(LineDimsCaption; LineDimsCaptionLbl)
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

                            DimSetEntry2.SetRange("Dimension Set ID", "Purchase Line"."Dimension Set ID");
                        end;
                    }
                    dataitem("Purch. Comment Line 2"; "Purch. Comment Line")
                    {
                        DataItemTableView = sorting("Document Type", "No.", "Document Line No.", "Line No.");
                        column(LineNo_PurchCommentLine2; "Line No.")
                        {
                        }
                        column(Comment_PurchCommentLine2; Comment)
                        {
                        }

                        trigger OnPreDataItem()
                        begin
                            SetRange("Document Type", "Purchase Line"."Document Type");
                            SetRange("No.", "Purchase Line"."Document No.");
                            SetRange("Document Line No.", "Purchase Line"."Line No.");
                        end;
                    }

                    trigger OnAfterGetRecord()
                    var
                        SizesAssigned_LT: Record "BET FN Sizes Assigned";
                        VendorColoursAssigned_LT: Record "BET FN Vendor Colours Assigned";
                        ReturnReason_LT: Record "Return Reason";
                        FashionDocumentMgt_LC: Codeunit "BET FN Fashion Document Mgt";
                        RecRef_LTR: RecordRef;
                        InStream_L: InStream;
                        OutStream_L: OutStream;
                    begin
                        if Number = 1 then
                            TempPurchLine.Find('-')
                        else
                            TempPurchLine.Next();
                        "Purchase Line" := TempPurchLine;

                        if (TempPurchLine.Type = TempPurchLine.Type::"G/L Account") and (not ShowInternalInfo) then
                            "Purchase Line"."No." := '';

                        TypeInt := "Purchase Line".Type.AsInteger();

                        // FN TB 23.07.14 ...
                        // Berechnung in OnAftergetRecord vom Purchase Header aus VAT Amount Lines
                        //TotalSubTotal += "Purchase Line"."Line Amount";
                        //TotalInvoiceDiscountAmount -= "Purchase Line"."Inv. Discount Amount";
                        //TotalAmount += "Purchase Line".Amount;

                        // FN TB 12.08.14 ...
                        Clear(TempBlob_GC);
                        TempTenantMedia_GTT.Reset();
                        TempTenantMedia_GTT.DeleteAll();
                        if "Purchase Line".Type = "Purchase Line".Type::Item then begin
                            Item_GT.Get("Purchase Line"."No.");
                            if PrintItemPicture_G then begin
                                RecRef_LTR.GetTable(Item_GT);
                                if FashionDocumentMgt_LC.GetPictureForRecord(TempBlob_GC, RecRef_LTR) then begin
                                    TempBlob_GC.CreateInStream(InStream_L);
                                    TempTenantMedia_GTT.Content.CreateOutStream(OutStream_L);
                                    CopyStream(OutStream_L, InStream_L);
                                end;
                            end;
                        end;
                        // ... FN TB 12.08.14

                        if SizesAssigned_LT.Get("Purchase Line"."BET FN Size Run", "Purchase Line"."BET FN Size") then
                            if SizesAssigned_LT."Print Size" <> '' then
                                "Purchase Line"."BET FN Size" := SizesAssigned_LT."Print Size";
                        // ... FN TB 23.07.14

                        //FN CLI 13.11.17 ...
                        if "Purchase Line".Type = "Purchase Line".Type::Item then begin
                            Item_GT.Get("Purchase Line"."No.");

                            if Vendor_GT."BET FN Use Vendor Colours" then
                                if VendorColoursAssigned_LT.Get("Purchase Line"."No.", "Purchase Line"."BET FN Colour", "Purchase Header"."Buy-from Vendor No.", "Purchase Line"."BET FN Vendor Colour Code") then begin
                                    "Purchase Line"."BET FN Colour" := VendorColoursAssigned_LT."Vendor Colour Code";
                                    "Purchase Line"."BET FN Colour Description" := '';
                                end;

                            if Vendor_GT."BET FN Use Vendor Colours" then
                                ReportItemNo_G := CopyStr(Item_GT."Vendor Item No.", 1, MaxStrLen(ReportItemNo_G))
                            else
                                ReportItemNo_G := GetReportItemNo("Purchase Line"."No.");

                            if ReturnReason_LT.Get("Purchase Line"."Return Reason Code") then
                                ReturnReasonDescription_G := ReturnReason_LT.Description
                            else
                                ReturnReasonDescription_G := '';

                        end;
                        // ... FN CLI 13.11.17

                    end;

                    trigger OnPostDataItem()
                    begin
                        //TempPurchLine.DeleteAll(); FN TB: wird schon vor Zeilenaufbaufunktion gemacht
                    end;

                    trigger OnPreDataItem()
                    begin
                        // FN TB 23.07.14 ...
                        if PrintMatrix_G then
                            CurrReport.Break();
                        // ... FN TB 23.07.14

                        MoreLines := TempPurchLine.Find('+');
                        while MoreLines and (TempPurchLine.Description = '') and (TempPurchLine."Description 2" = '') and
                              (TempPurchLine."No." = '') and (TempPurchLine.Quantity = 0) and
                              (TempPurchLine.Amount = 0)
                        do
                            MoreLines := TempPurchLine.Next(-1) <> 0;
                        if not MoreLines then
                            CurrReport.Break();
                        TempPurchLine.SetRange("Line No.", 0, TempPurchLine."Line No.");
                        SetRange(Number, 1, TempPurchLine.Count());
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
                    column(MatrixLine_No; ReportItemNo_G)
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
                    column(MatrixLine_UnitPriceCaption; DirectUnitCostCaptionLbl)
                    {
                    }
                    column(MatrixLine_UnitPrice; TempPrintMatrixContainer_GTT.Price)
                    {
                    }
                    column(MatrixLine_LineDiscountCaption; DiscPercentCaptionLbl)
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
                    column(MatrixLine_SumCaption; TotalLbl)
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
                        AutoFormatExpression = "Purchase Header"."Currency Code";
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
                    column(PrintThirdMatrixLine; PrintThirdMatrixLine_G)
                    {
                    }
                    column(PrintFourthMatrixLine; PrintFourthMatrixLine_G)
                    {
                    }
                    column(MatrixLine_SubtotalCaption; SubtotalCaptionLbl)
                    {
                    }
                    column(MatrixLine_TempPurchLineInvDiscAmtCaption; TempPurchLineInvDiscAmtCaptionLbl)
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
                    column(MatrixLine_VATDiscountAmountCaption; VATDiscAmtCaptionLbl)
                    {
                    }
                    column(MatrixLine_TotalText; TotalText)
                    {
                    }
                    column(MatrixLine_PricesIncVAT_PurchHdr; "Purchase Header"."Prices Including VAT")
                    {
                    }
                    column(MatrixLine_CurrencyCode; CurrencyCode_G)
                    {
                    }
                    column(MatrixLine_TotalLineAmount; TotalSubTotal)
                    {
                    }
                    column(MatrixLine_TotalInvDiscAmount; TotalInvoiceDiscountAmount)
                    {
                    }
                    column(MatrixLine_VATDiscountAmount; -VATDiscountAmount)
                    {
                        AutoFormatExpression = "Purchase Header"."Currency Code";
                        AutoFormatType = 1;
                    }
                    column(MatrixLine_VATBaseAmount; VATBaseAmount)
                    {
                        AutoFormatExpression = "Purchase Header"."Currency Code";
                        AutoFormatType = 1;
                    }
                    column(MatrixLine_VATAmount; VATAmount)
                    {
                        AutoFormatExpression = "Purchase Header"."Currency Code";
                        AutoFormatType = 1;
                    }
                    column(MatrixLine_TotalAmountInclVAT; TotalAmountInclVAT)
                    {
                        AutoFormatExpression = "Purchase Header"."Currency Code";
                        AutoFormatType = 1;
                    }
                    column(MatrixLine_ReturnReasonDescriptionCaption; ReturnReasonLbl)
                    {
                    }
                    column(MatrixLine_ReturnReasonDescription; ReturnReasonDescription_G)
                    {
                    }
                    dataitem("Print Matrix Entry Loop"; "Integer")
                    {
                        DataItemTableView = sorting(Number);
                        column(MatrixLine_Size_TempPurchLine; TempPurchLine."BET FN Size")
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
                            column(LineDimsCaption2; LineDimsCaptionLbl)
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

                                DimSetEntry2.SetRange("Dimension Set ID", TempPurchLine."Dimension Set ID");
                            end;
                        }
                        dataitem("Purch. Comment Line 3"; "Purch. Comment Line")
                        {
                            DataItemTableView = sorting("No.", "Document Line No.", "Line No.", "Document Type") where("Document Type" = const("Return Order"));
                            column(LineNo_PurchCommentLine3; "Line No.")
                            {
                            }
                            column(SizeFromComment; SizeFromComment_G)
                            {
                            }
                            column(Comment_PurchCommentLine3; Comment)
                            {
                            }

                            trigger OnAfterGetRecord()
                            begin
                                // FN TB 22.07.14 ...
                                if FirstCommentLine_G then begin
                                    SizeFromComment_G := CopyStr(StrSubstNo('%1 %2', SizeLbl, TempPurchLine."BET FN Size"), 1, MaxStrLen(SizeFromComment_G));
                                    FirstCommentLine_G := false;
                                end else
                                    Clear(SizeFromComment_G);
                                // ... FN TB 22.07.14
                            end;

                            trigger OnPreDataItem()
                            begin
                                // FN TB 22.07.14 ...
                                SetRange("No.", TempPurchLine."Document No.");
                                SetRange("Document Line No.", TempPurchLine."Line No.");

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

                            TempPurchLine.Get(TempPrintMatrixContainerEntry_GTT."Document Type",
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
                        VendorColoursAssigned_LT: Record "BET FN Vendor Colours Assigned";
                        ReturnReason_LT: Record "Return Reason";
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
                            //BEDAV HW 09.09.16...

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

                        TempPrintMatrixContainer_GTT.TranslateSizes(TempPrintMatrixContainer_GTT, Vendor_GT."Language Code");

                        PrintSecondMatrixLine_G := (TempPrintMatrixContainer_GTT."Size 13" <> ''); // 12 Größen in einer Zeile
                        PrintThirdMatrixLine_G := (TempPrintMatrixContainer_GTT."Size 25" <> '');   // FN ROP 18.06.18
                        PrintFourthMatrixLine_G := (TempPrintMatrixContainer_GTT."Size 37" <> '');  // FN ROP 18.06.18
                                                                                                    // ... FN TB 22.07.14

                        // FN CLI 13.11.17 ...
                        if Vendor_GT."BET FN Use Vendor Colours" then begin
                            VendorColoursAssigned_LT.Reset();
                            VendorColoursAssigned_LT.SetRange("Item No.", TempPrintMatrixContainer_GTT."No.");
                            VendorColoursAssigned_LT.SetRange("Colour Code", TempPrintMatrixContainer_GTT.Colour);
                            VendorColoursAssigned_LT.SetRange("Vendor No.", "Purchase Header"."Buy-from Vendor No.");
                            if VendorColoursAssigned_LT.FindFirst() then begin
                                TempPrintMatrixContainer_GTT.Colour := VendorColoursAssigned_LT."Vendor Colour Code";
                                TempPrintMatrixContainer_GTT."Colour Description" := '';
                                TempPrintMatrixContainer_GTT.Modify();
                            end;
                        end;

                        if Vendor_GT."BET FN Use Vendor Colours" then
                            ReportItemNo_G := CopyStr(Item_GT."Vendor Item No.", 1, MaxStrLen(ReportItemNo_G))
                        else
                            ReportItemNo_G := GetReportItemNo(TempPrintMatrixContainer_GTT."No.");

                        if ReturnReason_LT.Get(TempPrintMatrixContainer_GTT."Reason Code") then
                            ReturnReasonDescription_G := ReturnReason_LT.Description
                        else
                            ReturnReasonDescription_G := '';
                        //... FN CLI 13.11.17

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
                        AutoFormatExpression = "Purchase Header"."Currency Code";
                        AutoFormatType = 1;
                    }
                    column(VATAmtLineVATAmt; TempVATAmountLine."VAT Amount")
                    {
                        AutoFormatExpression = "Purchase Header"."Currency Code";
                        AutoFormatType = 1;
                    }
                    column(VATAmtLineLineAmt; TempVATAmountLine."Line Amount")
                    {
                        AutoFormatExpression = "Purchase Header"."Currency Code";
                        AutoFormatType = 1;
                    }
                    column(VATAmtLineInvDiscBaseAmt; TempVATAmountLine."Inv. Disc. Base Amount")
                    {
                        AutoFormatExpression = "Purchase Header"."Currency Code";
                        AutoFormatType = 1;
                    }
                    column(VATAmtLineInvDiscAmt; TempVATAmountLine."Invoice Discount Amount")
                    {
                        AutoFormatExpression = "Purchase Header"."Currency Code";
                        AutoFormatType = 1;
                    }
                    column(VATAmtLineVAT; TempVATAmountLine."VAT %")
                    {
                        DecimalPlaces = 0 : 5;
                    }
                    column(VATAmtLineVATIdentifier; TempVATAmountLine."VAT Identifier")
                    {
                    }
                    column(VATPercentCaption; VATPercentCaptionLbl)
                    {
                    }
                    column(VATBaseCaption; VATBaseCaptionLbl)
                    {
                    }
                    column(VATAmtCaption; VATAmtCaptionLbl)
                    {
                    }
                    column(VATAmtSpecCaption; VATAmtSpecCaptionLbl)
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
                    column(InvDisAmtCaption; InvDisAmtCaptionLbl)
                    {
                    }
                    column(VATTotalCaption; VATTotalCaptionLbl)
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
                    column(VALSpecLCYHdr; VALSpecLCYHeader)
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
                    column(VATAmtLineVAT1; TempVATAmountLine."VAT %")
                    {
                        DecimalPlaces = 0 : 5;
                    }
                    column(VATAmtLineVATIdentifier1; TempVATAmountLine."VAT Identifier")
                    {
                    }
                    column(VATIdentifierCaption1; VATIdentifierCaption1Lbl)
                    {
                    }
                    column(VATPctCaption; VATPctCaptionLbl)
                    {
                    }
                    column(VATBaseCaption2; VATBaseCaption2Lbl)
                    {
                    }
                    column(VATAmountCaption; VATAmountCaptionLbl)
                    {
                    }
                    column(TotalCaption1; TotalCaption1Lbl)
                    {
                    }

                    trigger OnAfterGetRecord()
                    begin
                        TempVATAmountLine.GetLine(Number);

                        VALVATBaseLCY := Round(CurrExchRate.ExchangeAmtFCYToLCY(
                              "Purchase Header"."Posting Date", "Purchase Header"."Currency Code",
                              TempVATAmountLine."VAT Base", "Purchase Header"."Currency Factor"));
                        VALVATAmountLCY := Round(CurrExchRate.ExchangeAmtFCYToLCY(
                              "Purchase Header"."Posting Date", "Purchase Header"."Currency Code",
                              TempVATAmountLine."VAT Amount", "Purchase Header"."Currency Factor"));
                    end;

                    trigger OnPreDataItem()
                    begin
                        if (not GLSetup."Print VAT specification in LCY") or
                           ("Purchase Header"."Currency Code" = '') or
                           (TempVATAmountLine.GetTotalVATAmount() = 0)
                        then
                            CurrReport.Break();

                        SetRange(Number, 1, TempVATAmountLine.Count());

                        if GLSetup."LCY Code" = '' then
                            VALSpecLCYHeader := VatAmountSpecificationLbl + LocalCurrencyLbl
                        else
                            VALSpecLCYHeader := VatAmountSpecificationLbl + Format(GLSetup."LCY Code");

                        CurrExchRate.FindCurrency("Purchase Header"."Posting Date", "Purchase Header"."Currency Code", 1);
                        VALExchRate := StrSubstNo(ExchangeRateLbl, CurrExchRate."Relational Exch. Rate Amount", CurrExchRate."Exchange Rate Amount");
                    end;
                }
                dataitem(Total; "Integer")
                {
                    DataItemTableView = sorting(Number) where(Number = const(1));

                    trigger OnPreDataItem()
                    begin
                        if "Purchase Header"."Buy-from Vendor No." = "Purchase Header"."Pay-to Vendor No." then
                            CurrReport.Break();
                    end;
                }
                dataitem(Total2; "Integer")
                {
                    DataItemTableView = sorting(Number) where(Number = const(1));
                    column(SelltoCustNo_PurchHdr; "Purchase Header"."Sell-to Customer No.")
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
                    column(ShiptoAddressCaption; ShiptoAddressCaptionLbl)
                    {
                    }
                    column(SelltoCustNo_PurchHdrCaption; "Purchase Header".FieldCaption("Sell-to Customer No."))
                    {
                    }

                    trigger OnPreDataItem()
                    begin
                        if ("Purchase Header"."Sell-to Customer No." = '') and (ShipToAddr[1] = '') then
                            CurrReport.Break();
                    end;
                }

                trigger OnAfterGetRecord()
                begin
                    // FN TB 23.07.14: Aufbau der gerundeten Zeilen und MwSt.-Zeilen in OnAfterGetRecord vom Purchase Header

                    if Number > 1 then
                        CopyText := CopyLbl;

                    // FN TB 23.07.14 ... berechnung im OnAfterGetRecord vom Purchase Header
                    //TotalSubTotal := 0;
                    //TotalInvoiceDiscountAmount := 0;
                    //TotalAmount := 0;
                    // ... FN TB 23.07.14
                end;

                trigger OnPostDataItem()
                begin
                    if not CurrReport.Preview() then
                        PurchCountPrinted.Run("Purchase Header");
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
                Language_LC: Codeunit Language;
            begin
                // FN TB 23.07.14 ...
                Vendor_GT.Get("Buy-from Vendor No.");
                "Language Code" := Vendor_GT."Language Code";
                // ... FN TB 23.07.14

                CurrReport.Language := Language_LC.GetLanguageIdOrDefault("Language Code");

                if RespCenter.Get("Responsibility Center") then begin
                    FormatAddr.RespCenter(CompanyAddr, RespCenter);
                    CompanyInfo."Phone No." := RespCenter."Phone No.";
                    CompanyInfo."Fax No." := RespCenter."Fax No.";
                end else
                    FormatAddr.Company(CompanyAddr, CompanyInfo);

                DimSetEntry1.SetRange("Dimension Set ID", "Dimension Set ID");

                if "Purchaser Code" = '' then begin
                    SalesPurchPerson.Init();
                    PurchaserText := '';
                end else begin
                    SalesPurchPerson.Get("Purchaser Code");
                    PurchaserText := PurchaserLbl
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
                    TotalText := StrSubstNo(TotalLbl, GLSetup."LCY Code");
                    TotalInclVATText := StrSubstNo(TotalInclVatLbl, GLSetup."LCY Code");
                    TotalExclVATText := StrSubstNo(TotalExclVatLbl, GLSetup."LCY Code");
                    CurrencyCode_G := GLSetup."LCY Code"; // FN TB 23.07.14
                end else begin
                    TotalText := StrSubstNo(TotalLbl, "Currency Code");
                    TotalInclVATText := StrSubstNo(TotalInclVatLbl, "Currency Code");
                    TotalExclVATText := StrSubstNo(TotalExclVatLbl, "Currency Code");
                    CurrencyCode_G := "Currency Code"; // FN TB 23.07.14
                end;

                FormatAddr.PurchHeaderBuyFrom(BuyFromAddr, "Purchase Header");
                if "Buy-from Vendor No." <> "Pay-to Vendor No." then
                    FormatAddr.PurchHeaderPayTo(VendAddr, "Purchase Header");

                FormatAddr.PurchHeaderShipTo(ShipToAddr, "Purchase Header");
                if LogInteraction then
                    if not CurrReport.Preview() then
                        if "Buy-from Contact No." <> '' then
                            SegManagement.LogDocument(
                              22, "No.", 0, 0, Database::Contact, "Buy-from Contact No.", "Purchaser Code", '', "Posting Description", '')
                        else
                            SegManagement.LogDocument(
                              22, "No.", 0, 0, Database::Vendor, "Buy-from Vendor No.", "Purchaser Code", '', "Posting Description", '');

                // aus OnAfterGetRecord vom CopyLoop geholt ...
                Clear(TempPurchLine);
                Clear(PurchPost);
                TempPurchLine.DeleteAll();
                TempVATAmountLine.DeleteAll();
                PurchPost.GetPurchLines("Purchase Header", TempPurchLine, 0);
                TempPurchLine.CalcVATAmountLines(0, "Purchase Header", TempPurchLine, TempVATAmountLine);
                TempPurchLine.UpdateVATOnLines(0, "Purchase Header", TempPurchLine, TempVATAmountLine);
                VATAmount := TempVATAmountLine.GetTotalVATAmount();
                VATBaseAmount := TempVATAmountLine.GetTotalVATBase();
                VATDiscountAmount :=
                  TempVATAmountLine.GetTotalVATDiscount("Purchase Header"."Currency Code", "Purchase Header"."Prices Including VAT");
                TotalAmountInclVAT := TempVATAmountLine.GetTotalAmountInclVAT();
                // ... aus OnAfterGetRecord vom Copyloop
                TotalSubTotal := TempVATAmountLine.GetTotalLineAmount(false, ''); // 2. Parameter (Currency Code) egal, wenn 1. = false
                TotalInvoiceDiscountAmount := TempVATAmountLine.GetTotalInvDiscAmount();
                TotalAmount := TempVATAmountLine.GetTotalVATBase();

                if PrintMatrix_G then begin
                    TempPrintMatrixContainer_GTT.Reset();
                    TempPrintMatrixContainer_GTT.DeleteAll();
                    TempPrintMatrixContainerEntry_GTT.Reset();
                    TempPrintMatrixContainerEntry_GTT.DeleteAll();
                    TempPrintMatrixContainer_GTT.FillPrintContainerFromT38RetOr("Purchase Header", TempPrintMatrixContainer_GTT,
                                                   TempPrintMatrixContainerEntry_GTT
                                                   , PrintAllSizes_G
                                                   , CompressSizes_G //FN ROP 14.06.18
                                                   );
                end;
                // ... FN TB 23.07.14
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
            LogInteraction := SegManagement.FindInteractionTemplateCode(Enum::"Interaction Log Entry Document Type"::"Purch. Return Ord. Cnfrmn.") <> '';
            LogInteractionEnable := LogInteraction;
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
        // FN TB 23.07.14 ...
        CompanyInfo.Get(); // aus OnAfterGetRecord von Purchase Header geholt
        if PrintLogo_G then
            CompanyInfo.CalcFields(Picture);
        // ... FN TB 23.07.14
    end;

    var
        TempPrintMatrixContainerEntry_GTT: Record "BET FN Print Matrix Cntr Ent" temporary;
        TempPrintMatrixContainer_GTT: Record "BET FN Print Matrix Container" temporary;
        CompanyInfo: Record "Company Information";
        CurrExchRate: Record "Currency Exchange Rate";
        DimSetEntry1: Record "Dimension Set Entry";
        DimSetEntry2: Record "Dimension Set Entry";
        GLSetup: Record "General Ledger Setup";
        Item_GT: Record Item;
        TempPurchLine: Record "Purchase Line" temporary;
        RespCenter: Record "Responsibility Center";
        SalesPurchPerson: Record "Salesperson/Purchaser";
        TempTenantMedia_GTT: Record "Tenant Media" temporary;
        TempVATAmountLine: Record "VAT Amount Line" temporary;
        Vendor_GT: Record Vendor;
        FormatAddr: Codeunit "Format Address";
        PurchPost: Codeunit "Purch.-Post";
        PurchCountPrinted: Codeunit "Purch.Header-Printed";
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
        CurrencyCode_G: Code[10];
        SizeFromComment_G: Code[10];
        ReportItemNo_G: Code[20];
        TotalAmount: Decimal;
        TotalAmountInclVAT: Decimal;
        TotalInvoiceDiscountAmount: Decimal;
        TotalSubTotal: Decimal;
        VALVATAmountLCY: Decimal;
        VALVATBaseLCY: Decimal;
        VATAmount: Decimal;
        VATBaseAmount: Decimal;
        VATDiscountAmount: Decimal;
        NoOfCopies: Integer;
        NoOfLoops: Integer;
        TypeInt: Integer;
        AllowInvoiceDiscCaptionLbl: Label 'Allow Invoice Discount';
        AmountLbl: Label 'Amount';
        AmtCaptionLbl: Label 'Amount';
        BankAccNoCaptionLbl: Label 'Account No.';
        BankNameCaptionLbl: Label 'Bank';
        ColourLbl: Label 'Colour';
        CopyLbl: Label 'COPY';
        DirectUnitCostCaptionLbl: Label 'Direct Unit Cost';
        DiscPercentCaptionLbl: Label 'Discount %';
        DocumentDateCaptionLbl: Label 'Document Date';
        EmailCaptionLbl: Label 'E-Mail';
        ExchangeRateLbl: Label 'Exchange rate: %1/%2', Comment = '%1 %2';
        GiroNoCaptionLbl: Label 'Giro No.';
        HdrDimsCaptionLbl: Label 'Header Dimensions';
        HomePageCaptionLbl: Label 'Home Page';
        InvDisAmtCaptionLbl: Label 'Invoice Discount Amount';
        InvDiscBaseAmtCaptionLbl: Label 'Invoice Discount Base Amount';
        LineAmtCaptionLbl: Label 'Line Amount';
        LineDimsCaptionLbl: Label 'Line Dimensions';
        LocalCurrencyLbl: Label 'Local Currency';
        PageLbl: Label 'Page %1', Comment = '%1';
        PhoneNoCaptionLbl: Label 'Phone No.';
        PurchaserLbl: Label 'Purchaser';
        QuantityLbl: Label 'Quantity';
        ReturnOrderLbl: Label 'Return Order %1', Comment = '%1';
        ReturnOrderNoCaptionLbl: Label 'Return Order No.';
        ReturnReasonLbl: Label 'Return Reason';
        ShiptoAddressCaptionLbl: Label 'Ship-to Address';
        SizeLbl: Label 'Size';
        SrLbl: Label 'SR';
        SubtotalCaptionLbl: Label 'Subtotal';
        TempPurchLineInvDiscAmtCaptionLbl: Label 'Invoice Discount Amount';
        TotalCaption1Lbl: Label 'Total';
        TotalExclVatLbl: Label 'Total %1 Excl. VAT', Comment = '%1';
        TotalInclVatLbl: Label 'Total %1 Incl. VAT', Comment = '%1';
        TotalLbl: Label 'Total %1', Comment = '%1';
        UomLbl: Label 'UOM';
        VATAmountCaptionLbl: Label 'VAT Amount';
        VatAmountSpecificationLbl: Label 'VAT Amount Specification in ';
        VATAmtCaptionLbl: Label 'VAT Amount';
        VATAmtSpecCaptionLbl: Label 'VAT Amount Specification';
        VATBaseCaption2Lbl: Label 'VAT Base';
        VATBaseCaptionLbl: Label 'VAT Base';
        VATDiscAmtCaptionLbl: Label 'Payment Discount on VAT';
        VATIdentifierCaption1Lbl: Label 'VAT Identifier';
        VATIdentifierCaptionLbl: Label 'VAT Identifier';
        VATPctCaptionLbl: Label 'VAT %';
        VATPercentCaptionLbl: Label 'VAT %';
        VATRegNoCaptionLbl: Label 'VAT Reg. No.';
        VATTotalCaptionLbl: Label 'Total';
        ReturnReasonDescription_G: Text;
        CopyText: Text[30];
        PurchaserText: Text[30];
        BuyFromAddr: array[8] of Text[50];
        CompanyAddr: array[8] of Text[50];
        ShipToAddr: array[8] of Text[50];
        TotalExclVATText: Text[50];
        TotalInclVATText: Text[50];
        TotalText: Text[50];
        VALExchRate: Text[50];
        VendAddr: array[8] of Text[50];
        OldDimText: Text[75];
        ReferenceText: Text[80];
        VALSpecLCYHeader: Text[80];
        VATNoText: Text[80];
        DimText: Text[120];

    /// <summary>
    /// GetReportItemNo.
    /// </summary>
    /// <param name="ItemNo_P">Code[20].</param>
    /// <returns>Return value of type Code[20].</returns>
    procedure GetReportItemNo(ItemNo_P: Code[20]): Code[20]
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
        Item_LT: Record Item;
    begin
        //FN CLI 13.11.17...
        if not FashionSetup_LT.Get() then
            exit(ItemNo_P);

        if not Item_LT.Get(ItemNo_P) then
            exit(ItemNo_P);

        if FashionSetup_LT."Use Item No. 2 in Reports" then
            exit(Item_LT."No. 2");

        exit(ItemNo_P);
        //...FN CLI 13.11.17
    end;
}

