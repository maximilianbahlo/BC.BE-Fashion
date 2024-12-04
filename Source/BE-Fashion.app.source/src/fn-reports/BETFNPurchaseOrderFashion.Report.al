/// <summary>
/// [fn-reports]
/// Modules: 
/// </summary>
report 5079320 "BET FN Purchase Order Fashion"
{
    // FN TB 27.05.14 Bericht 405 kopiert und für Matrixdruck angepasst
    // FN TB 13.06.14 an Änderungen von Betragsfeldern in Matrix Container angepasst
    // FN TB 12.08.14 Artikelbild wird jetzt aus Fashion-Dokumenten geholt
    // FN SF 17.04.15 Artikelnr2. schaltbar
    // FN CLI 22.09.15 Druck Lieferantenfarbe
    // BEDAV HW 12.09.16 Picture auskommentiert
    // beterna USC 12.07.17 #954 if .. then begin .. end ergänzt, sonst kommt es aufgrund fehlender Daten zu Abbruch
    // FN CLI 13.11.17 Druck Lieferantenartikelnr. wenn Kennzeichen "Kred.-Farben verwenden" gesetzt ist
    // beterna USC 29.12.2017 #1069 CommentLine3 hatte auf Sales Comment Line referenziert anstatt Purch. Comment Line
    // beterna LS  22.06.2018 : Code-Kapselung, Footer, Layoutanpassungen
    // beterna ROP 29.06.2018 #1139, Ländergrößen
    // beterna CLI 05.11.2018 #1087 PrintSize

    ApplicationArea = All;
    UsageCategory = None;
    DefaultLayout = RDLC;
    RDLCLayout = 'layout/PurchaseOrderFN.rdlc';
    Caption = 'Purchase Order';
    PreviewMode = PrintLayout;

    dataset
    {
        dataitem("Purchase Header"; "Purchase Header")
        {
            DataItemTableView = sorting("Document Type", "No.") where("Document Type" = const(Order));
            RequestFilterFields = "No.", "Buy-from Vendor No.", "No. Printed";
            RequestFilterHeading = 'Purchase Order';
            column(Purchase_Header_No_; "No.")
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
                    column(STRSUBSTNO_OrderLbl_CopyText_; StrSubstNo(OrderLbl, CopyText))
                    {
                    }
                    column(CompanyAddr_1_; CompanyAddr[1])
                    {
                    }
                    column(CompanyAddr_2_; CompanyAddr[2])
                    {
                    }
                    column(CompanyAddr_3_; CompanyAddr[3])
                    {
                    }
                    column(CompanyAddr_4_; CompanyAddr[4])
                    {
                    }
                    column(CompanyAddr_5_; CompanyAddr[5])
                    {
                    }
                    column(CompanyAddr_6_; CompanyAddr[6])
                    {
                    }
                    column(CompanyInfo__Phone_No__; CompanyInfo."Phone No.")
                    {
                    }
                    column(CompanyInfo__Fax_No__; CompanyInfo."Fax No.")
                    {
                    }
                    column(CompanyInfo__VAT_Registration_No__; CompanyInfo."VAT Registration No.")
                    {
                    }
                    column(CompanyInfo__Giro_No__; CompanyInfo."Giro No.")
                    {
                    }
                    column(CompanyInfo__Bank_Name_; CompanyInfo."Bank Name")
                    {
                    }
                    column(CompanyInfo__Bank_Account_No__; CompanyInfo."Bank Account No.")
                    {
                    }
                    column(CompanyInfo_Picture; CompanyInfo.Picture)
                    {
                    }
                    column(FORMAT__Purchase_Header___Document_Date__0_4_; Format("Purchase Header"."Document Date", 0, 4))
                    {
                    }
                    column(VATNoText; VATNoText)
                    {
                    }
                    column(Purchase_Header___VAT_Registration_No__; "Purchase Header"."VAT Registration No.")
                    {
                    }
                    column(PurchaserText; PurchaserText)
                    {
                    }
                    column(SalesPurchPerson_Name; SalesPurchPerson.Name)
                    {
                    }
                    column(ReferenceText; ReferenceText)
                    {
                    }
                    column(Purchase_Header___Your_Reference_; "Purchase Header"."Your Reference")
                    {
                    }
                    column(Purchase_Header___Buy_from_Vendor_No__Caption; "Purchase Header".FieldCaption("Buy-from Vendor No."))
                    {
                    }
                    column(Purchase_Header___Buy_from_Vendor_No__; "Purchase Header"."Buy-from Vendor No.")
                    {
                    }
                    column(BuyFromAddr_1_; BuyFromAddr[1])
                    {
                    }
                    column(BuyFromAddr_2_; BuyFromAddr[2])
                    {
                    }
                    column(BuyFromAddr_3_; BuyFromAddr[3])
                    {
                    }
                    column(BuyFromAddr_4_; BuyFromAddr[4])
                    {
                    }
                    column(BuyFromAddr_5_; BuyFromAddr[5])
                    {
                    }
                    column(BuyFromAddr_6_; BuyFromAddr[6])
                    {
                    }
                    column(BuyFromAddr_7_; BuyFromAddr[7])
                    {
                    }
                    column(BuyFromAddr_8_; BuyFromAddr[8])
                    {
                    }
                    column(PageLoop_Number; Number)
                    {
                    }
                    column(CompanyInfo__Phone_No__Caption; CompanyInfo__Phone_No__CaptionLbl)
                    {
                    }
                    column(CompanyInfo__Fax_No__Caption; CompanyInfo__Fax_No__CaptionLbl)
                    {
                    }
                    column(CompanyInfo__VAT_Registration_No__Caption; CompanyInfo__VAT_Registration_No__CaptionLbl)
                    {
                    }
                    column(CompanyInfo__Giro_No__Caption; CompanyInfo__Giro_No__CaptionLbl)
                    {
                    }
                    column(CompanyInfo__Bank_Name_Caption; CompanyInfo__Bank_Name_CaptionLbl)
                    {
                    }
                    column(CompanyInfo__Bank_Account_No__Caption; CompanyInfo__Bank_Account_No__CaptionLbl)
                    {
                    }
                    column(Order_No_Caption; Order_No_CaptionLbl)
                    {
                    }
                    column(PageCaption; PageLbl)
                    {
                    }
                    column(PaymentTerms_Description; PaymentTerms.Description)
                    {
                    }
                    column(ShipmentMethod_Description; ShipmentMethod.Description)
                    {
                    }
                    column(PaymentTerms_DescriptionCaption; PaymentTerms_DescriptionCaptionLbl)
                    {
                    }
                    column(ShipmentMethod_DescriptionCaption; ShipmentMethod_DescriptionCaptionLbl)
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
                    DataItemLinkReference = "Purchase Header";
                    DataItemTableView = sorting(Number) where(Number = filter(1 ..));
                    column(DimText_DimensionLoop1; DimText)
                    {
                    }
                    column(DimensionLoop1_Number; Number)
                    {
                    }
                    column(Header_DimensionsCaption; Header_DimensionsCaptionLbl)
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
                    column(Purchase_Line___Line_No__; "Purchase Line"."Line No.")
                    {
                    }
                    column(Purchase_Line__Type; Format("Purchase Line".Type, 0, 2))
                    {
                    }
                    column(Purchase_Line___No__Caption; "Purchase Line".FieldCaption("No."))
                    {
                    }
                    column(Purchase_Line___No__; ReportItemNo_G)
                    {
                    }
                    column(Purchase_Line__Description_Control63Caption; "Purchase Line".FieldCaption(Description))
                    {
                    }
                    column(Purchase_Line__Description; "Purchase Line".Description)
                    {
                    }
                    column(SizeRun_PurchaseLine_Caption; SrLbl)
                    {
                    }
                    column(SizeRun_PurchaseLine; "Purchase Line"."BET FN Size Run" + MatrixMgt_GC.GetSizeRunExtensionTranslationByCountry("Purchase Line"."BET FN Size Run", Vendor_GT."Country/Region Code", PrintReferenceSize_G))
                    {
                    }
                    column(Size_PurchaseLine_Caption; "Purchase Line".FieldCaption("BET FN Size"))
                    {
                    }
                    column(Size_PurchaseLine; MatrixMgt_GC.GetSizeTranslationByCountry("Purchase Line"."BET FN Size Run", "Purchase Line"."BET FN Size", Vendor_GT."Country/Region Code", PrintReferenceSize_G))
                    {
                    }
                    column(Colour_PurchaseLine_Caption; ColourLbl)
                    {
                    }
                    column(Colour_PurchaseLine; "Purchase Line"."BET FN Colour")
                    {
                    }
                    column(ColourDescription_PurchaseLine; "Purchase Line"."BET FN Colour Description")
                    {
                    }
                    column(VendorColour_PurchaseLine; "Purchase Line"."BET FN Vendor Colour Code")
                    {
                    }
                    column(VendorColourDescription_PurchaseLine; "Purchase Line"."BET FN Vendor Colour Desc")
                    {
                    }
                    column(Purchase_Line__QuantityCaption; "Purchase Line".FieldCaption(Quantity))
                    {
                    }
                    column(Purchase_Line__Quantity; "Purchase Line".Quantity)
                    {
                    }
                    column(Purchase_Line___Unit_of_Measure_Caption; "Purchase Line".FieldCaption("Unit of Measure"))
                    {
                    }
                    column(Purchase_Line___Unit_of_Measure_; "Purchase Line"."Unit of Measure")
                    {
                    }
                    column(Direct_Unit_CostCaption; Direct_Unit_CostCaptionLbl)
                    {
                    }
                    column(Purchase_Line___Direct_Unit_Cost_; "Purchase Line"."Direct Unit Cost")
                    {
                        AutoFormatExpression = "Purchase Header"."Currency Code";
                        AutoFormatType = 2;
                    }
                    column(Purchase_Line___Line_Discount___Caption; Purchase_Line___Line_Discount___CaptionLbl)
                    {
                    }
                    column(Purchase_Line___Line_Discount___; "Purchase Line"."Line Discount %")
                    {
                    }
                    column(AmountCaption; AmountCaptionLbl)
                    {
                    }
                    column(Purchase_Line___Line_Amount_; "Purchase Line"."Line Amount")
                    {
                        AutoFormatExpression = "Purchase Header"."Currency Code";
                        AutoFormatType = 1;
                    }
                    column(SubtotalCaption; SubtotalCaptionLbl)
                    {
                    }
                    column(TotalSubTotal; TotalSubTotal)
                    {
                        AutoFormatExpression = "Purchase Header"."Currency Code";
                        AutoFormatType = 1;
                    }
                    column(PurchLine__Inv__Discount_Amount_Caption; PurchLine__Inv__Discount_Amount_CaptionLbl)
                    {
                    }
                    column(TotalInvoiceDiscountAmount; TotalInvoiceDiscountAmount)
                    {
                        AutoFormatExpression = "Purchase Header"."Currency Code";
                        AutoFormatType = 1;
                    }
                    column(TotalText; TotalText)
                    {
                    }
                    column(TotalAmount; TotalAmount)
                    {
                        AutoFormatExpression = "Purchase Header"."Currency Code";
                        AutoFormatType = 1;
                    }
                    column(TotalExclVATText; TotalExclVATText)
                    {
                    }
                    column(VATAmountLine_VATAmountText; TempVATAmountLine.VATAmountText())
                    {
                    }
                    column(VATAmount; VATAmount)
                    {
                        AutoFormatExpression = "Purchase Header"."Currency Code";
                        AutoFormatType = 1;
                    }
                    column(TotalInclVATText; TotalInclVATText)
                    {
                    }
                    column(TotalAmountInclVAT; TotalAmountInclVAT)
                    {
                        AutoFormatExpression = "Purchase Header"."Currency Code";
                        AutoFormatType = 1;
                    }
                    column(VATDiscountAmountCaption; VATDiscountAmountCaptionLbl)
                    {
                    }
                    column(VATDiscountAmount; -VATDiscountAmount)
                    {
                        AutoFormatExpression = "Purchase Header"."Currency Code";
                        AutoFormatType = 1;
                    }
                    column(VATBaseAmount; VATBaseAmount)
                    {
                        AutoFormatExpression = "Purchase Header"."Currency Code";
                        AutoFormatType = 1;
                    }
                    column(Purchase_Header___Prices_Including_VAT_; "Purchase Header"."Prices Including VAT")
                    {
                    }
                    column(Purchase_Header___VAT_Base_Discount___; "Purchase Header"."VAT Base Discount %")
                    {
                    }
                    column(Picture_Item; TempTenantMedia_GTT.Content)
                    {
                    }
                    column(ItemRef_Caption; ItemReferenceNoCaption_G)
                    {
                    }
                    column(ItemRefNo_PurchLine; "Purchase Line"."Item Reference No.")
                    {
                    }
                    dataitem(DimensionLoop2; "Integer")
                    {
                        DataItemTableView = sorting(Number) where(Number = filter(1 ..));
                        column(DimText_DimensionLoop2; DimText)
                        {
                        }
                        column(DimensionLoop2_Number; Number)
                        {
                        }
                        column(Line_DimensionsCaption; Line_DimensionsCaptionLbl)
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
                        DataItemTableView = sorting("No.", "Document Line No.", "Line No.", "Document Type");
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
                        FashionDocumentMgt_LC: Codeunit "BET FN Fashion Document Mgt";
                        RecRef_LTR: RecordRef;
                        InStream_L: InStream;
                        OutStream_L: OutStream;
                    begin
                        if Number = 1 then
                            TempPurchLine2.Find('-')
                        else
                            TempPurchLine2.Next();
                        "Purchase Line" := TempPurchLine2;

                        if (TempPurchLine2.Type = TempPurchLine2.Type::"G/L Account") and (not ShowInternalInfo) then
                            "Purchase Line"."No." := '';

                        if "Purchase Header"."Prices Including VAT" or
                           not ("Purchase Line"."VAT Calculation Type" = "Purchase Line"."VAT Calculation Type"::"Full VAT")
                        then
                            TotalSubTotal += "Purchase Line"."Line Amount";

                        TotalInvoiceDiscountAmount -= "Purchase Line"."Inv. Discount Amount";
                        TotalAmount += "Purchase Line".Amount;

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
                        end else
                            Clear(Item_GT);
                        // ... FN TB 12.08.14

                        //beterna LS 22.06.2018...
                        ItemReferenceNoCaption_G := CopyStr(FormatDocument.SetText("Purchase Line"."Item Reference No." <> '', ItemReferenceNoLbl), 1, MaxStrLen(ItemReferenceNoCaption_G));
                        //...beterna LS 22.06.2018 statt:
                        // FN TB 22.05.14 ...
                        // if "Purchase Line"."Cross-Reference No." = '' then
                        //  Clear(CrossReferenceNoCaption_G)
                        // else
                        //  CrossReferenceNoCaption_G := YourReferenceLbl;

                        if not SizesAssigned_LT.Get("Purchase Line"."BET FN Size Run", "Purchase Line"."BET FN Size") then
                            Clear(SizesAssigned_LT);
                        if SizesAssigned_LT."Print Size" <> '' then
                            "Purchase Line"."BET FN Size" := SizesAssigned_LT."Print Size";
                        // ... FN TB 22.05.14

                        //FN CLI 13.11.17 ...
                        //ReportItemNo_G := GetReportItemNo("Purchase Line"."No."); //BEDAV SF 17.04.15
                        //... FN CLI 13.11.17

                        // FN CLI 22.09.15 ...
                        if Vendor_GT."BET FN Use Vendor Colours" then
                            // beterna USC 12.07.17 #954 if .. then BEGIn .. end
                            //FN CLI 13.11.17 ...
                            //statt:
                            //if VendorColoursAssigned_LT.Get(ReportItemNo_G,"Purchase Line".Colour,"Purchase Header"."Buy-from Vendor No.","Purchase Line"."Vendor Colour Code") then begin
                            if VendorColoursAssigned_LT.Get("Purchase Line"."No.", "Purchase Line"."BET FN Colour", "Purchase Header"."Buy-from Vendor No.", "Purchase Line"."BET FN Vendor Colour Code") then begin
                                //... FN CLI 13.11.17
                                "Purchase Line"."BET FN Colour" := VendorColoursAssigned_LT."Vendor Colour Code";
                                "Purchase Line"."BET FN Colour Description" := VendorColoursAssigned_LT."Vendor Colour Description";
                            end;
                        // ... FN CLI 22.09.15

                        //FN CLI 13.11.17 ...
                        if Vendor_GT."BET FN Use Vendor Colours" then
                            ReportItemNo_G := CopyStr(Item_GT."Vendor Item No.", 1, MaxStrLen(ReportItemNo_G))
                        else
                            ReportItemNo_G := FashionLayoutMgt_GC.GetItemNo("Purchase Line"."No."); //BEDAV SF 17.04.15
                        //... FN CLI 13.11.17
                    end;

                    trigger OnPostDataItem()
                    begin
                        //PurchLine.DeleteAll(); wird schon vor Erstellfunktion gemacht
                    end;

                    trigger OnPreDataItem()
                    begin
                        // FN TB 27.05.14 ...
                        if PrintMatrix_G then
                            CurrReport.Break();
                        // ... FN TB 27.05.14

                        MoreLines := TempPurchLine2.Find('+');
                        while MoreLines and (TempPurchLine2.Description = '') and (TempPurchLine2."Description 2" = '') and
                              (TempPurchLine2."No." = '') and (TempPurchLine2.Quantity = 0) and
                              (TempPurchLine2.Amount = 0)
                        do
                            MoreLines := TempPurchLine2.Next(-1) <> 0;
                        if not MoreLines then
                            CurrReport.Break();

                        TempPurchLine2.SetRange("Line No.", 0, TempPurchLine2."Line No.");
                        SetRange(Number, 1, TempPurchLine2.Count());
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
                    column(MatrixLine_Date1_Caption; RecDateLbl)
                    {
                    }
                    column(MatrixLine_Date1; TempPrintMatrixContainer_GTT."Date 1")
                    {
                    }
                    column(MatrixLine_UnitPrice_Caption; TempPrintMatrixContainer_GTT.FieldCaption(Price))
                    {
                    }
                    column(MatrixLine_UnitPrice; TempPrintMatrixContainer_GTT.Price)
                    {
                    }
                    column(MatrixLine_LineDiscount_Caption; DiscountPercentLbl)
                    {
                    }
                    column(MatrixLine_LineDiscount; TempPrintMatrixContainer_GTT."Line Discount %")
                    {
                    }
                    column(MatrixLine_LocationCode_Caption; LocationLbl)
                    {
                    }
                    column(MatrixLine_LocationCode; TempPrintMatrixContainer_GTT."Location Code")
                    {
                    }
                    column(MatrixLine_Description_Caption; TempPrintMatrixContainer_GTT.FieldCaption(Description))
                    {
                    }
                    column(MatrixLine_Description; TempPrintMatrixContainer_GTT.Description)
                    {
                    }
                    column(MatrixLine_UnitOfMeasure_Caption; UoMLbl)
                    {
                    }
                    column(MatrixLine_UnitOfMeasure; TempPrintMatrixContainer_GTT."Unit of Measure")
                    {
                    }
                    column(MatrixLine_Quantity_Caption; QuantityLbl)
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
                    column(MatrixLine_Sum_Caption; Total2Lbl)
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
                        AutoFormatExpression = "Purchase Header"."Currency Code";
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
                        AutoFormatExpression = "Purchase Header"."Currency Code";
                        AutoFormatType = 1;
                    }
                    column(MatrixLine_PurchLine__Inv__Discount_Amount_Caption; PurchLine__Inv__Discount_Amount_CaptionLbl)
                    {
                    }
                    column(MatrixLine_TotalInvoiceDiscountAmount; TotalInvoiceDiscountAmount)
                    {
                        AutoFormatExpression = "Purchase Header"."Currency Code";
                        AutoFormatType = 1;
                    }
                    column(MatrixLine_TotalText; TotalText)
                    {
                    }
                    column(MatrixLine_TotalAmount; TotalAmount)
                    {
                        AutoFormatExpression = "Purchase Header"."Currency Code";
                        AutoFormatType = 1;
                    }
                    column(MatrixLine_TotalExclVATText; TotalExclVATText)
                    {
                    }
                    column(MatrixLine_VATAmtLineVATAmtText; TempVATAmountLine.VATAmountText())
                    {
                    }
                    column(MatrixLine_VATAmount; VATAmount)
                    {
                        AutoFormatExpression = "Purchase Header"."Currency Code";
                        AutoFormatType = 1;
                    }
                    column(MatrixLine_TotalInclVATText; TotalInclVATText)
                    {
                    }
                    column(MatrixLine_TotalAmountInclVAT; TotalAmountInclVAT)
                    {
                        AutoFormatExpression = "Purchase Header"."Currency Code";
                        AutoFormatType = 1;
                    }
                    column(MatrixLine_VATDiscountAmountCaption; VATDiscountAmountCaptionLbl)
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
                    column(MatrixLine_PricesInclVAT_PurchaseHeader; "Purchase Header"."Prices Including VAT")
                    {
                    }
                    column(MatrixLine_VATBaseDisc_PurchaseHeader; "Purchase Header"."VAT Base Discount %")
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
                        dataitem(DimensionLoop3; "Integer")
                        {
                            DataItemTableView = sorting(Number) where(Number = filter(1 ..));
                            column(DimensionLoop3_Number; Number)
                            {
                            }
                            column(DimText_DimensionLoop3; DimText)
                            {
                            }
                            column(Line_DimensionsCaption2; Line_DimensionsCaptionLbl)
                            {
                            }

                            trigger OnAfterGetRecord()
                            begin
                                if Number = 1 then begin
                                    if not DimSetEntry2.FindFirst() then
                                        CurrReport.Break();
                                end else
                                    if not Continue then
                                        CurrReport.Break();

                                Clear(DimText);
                                Continue := false;
                                repeat
                                    OldDimText := CopyStr(DimText, 1, MaxStrLen(OldDimText));
                                    if DimText = '' then
                                        DimText := StrSubstNo(
                                          '%1 %2', DimSetEntry2."Dimension Code", DimSetEntry2."Dimension Value Code")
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
                                until (DimSetEntry2.Next() = 0);
                            end;

                            trigger OnPreDataItem()
                            begin
                                if not ShowInternalInfo then
                                    CurrReport.Break();

                                DimSetEntry2.SetRange("Dimension Set ID", TempPurchLine2."Dimension Set ID");
                            end;
                        }
                        dataitem("Purchase Comment Line 3"; "Purch. Comment Line")
                        {
                            DataItemTableView = sorting("No.", "Document Line No.", "Line No.", "Document Type");
                            column(SizeFromComment; SizeFromComment_G)
                            {
                            }
                            column(Comment_PurchaseCommentLine3; Comment)
                            {
                            }

                            trigger OnAfterGetRecord()
                            begin
                                if FirstComment_G then begin
                                    SizeFromComment_G := TempPurchLine2."BET FN Size";
                                    FirstComment_G := false;
                                end else
                                    Clear(SizeFromComment_G);
                            end;

                            trigger OnPreDataItem()
                            begin
                                SetRange("Document Type", TempPurchLine2."Document Type");
                                SetRange("No.", TempPurchLine2."Document No.");
                                SetRange("Document Line No.", TempPurchLine2."Line No.");

                                FirstComment_G := true;
                            end;
                        }

                        trigger OnAfterGetRecord()
                        var
                            SizesAssigned_LT: Record "BET FN Sizes Assigned";
                        begin
                            // FN TB 27.05.14 ...
                            if Number = 1 then
                                TempPrintMatrixContainerEntry_GTT.FindSet()
                            else
                                TempPrintMatrixContainerEntry_GTT.Next();

                            TempPurchLine2.Get(TempPrintMatrixContainerEntry_GTT."Document Type",
                              TempPrintMatrixContainerEntry_GTT."Document No.", TempPrintMatrixContainerEntry_GTT."Document Line No.");

                            if not SizesAssigned_LT.Get(TempPurchLine2."BET FN Size Run", TempPurchLine2."BET FN Size") then
                                Clear(SizesAssigned_LT);
                            if SizesAssigned_LT."Print Size" <> '' then
                                TempPurchLine2."BET FN Size" := SizesAssigned_LT."Print Size";
                            // ... FN TB 27.05.14
                        end;

                        trigger OnPreDataItem()
                        begin
                            // FN TB 27.05.14 ...
                            TempPrintMatrixContainerEntry_GTT.SetRange("Entry No.", TempPrintMatrixContainer_GTT."Entry No.");
                            TempPrintMatrixContainerEntry_GTT.SetRange("Document Type", TempPrintMatrixContainer_GTT."Document Type");
                            TempPrintMatrixContainerEntry_GTT.SetRange("Document No.", TempPrintMatrixContainer_GTT."Document No.");

                            SetRange(Number, 1, TempPrintMatrixContainerEntry_GTT.Count());
                            // ... FN TB 27.05.14
                        end;
                    }
                    dataitem("Print Matrix Reference Loop"; "Integer")
                    {
                        DataItemTableView = sorting(Number);
                        column(PurchaseLineMatrixEntry_Size; TempPurchLine2."BET FN Size")
                        {
                        }
                        column(PurchaseLineMatrixEntry_ItemReferenceNo_Caption; TempPurchLine2.FieldCaption("Item Reference No."))
                        {
                        }
                        column(PurchaseLineMatrixEntry_ItemReferenceNo; TempPurchLine2."Item Reference No.")
                        {
                        }

                        trigger OnAfterGetRecord()
                        var
                            SizesAssigned_LT: Record "BET FN Sizes Assigned";
                        begin
                            // FN TB 20.05.14 ...
                            if Number = 1 then
                                TempPrintMatrixContainerEntry_GTT.FindSet()
                            else
                                TempPrintMatrixContainerEntry_GTT.Next();

                            TempPurchLine2.Get(TempPrintMatrixContainerEntry_GTT."Document Type",
                              TempPrintMatrixContainerEntry_GTT."Document No.", TempPrintMatrixContainerEntry_GTT."Document Line No.");

                            if TempPurchLine2."Item Reference No." = '' then
                                CurrReport.Skip();

                            if not SizesAssigned_LT.Get(TempPurchLine2."BET FN Size Run", TempPurchLine2."BET FN Size") then
                                Clear(SizesAssigned_LT);
                            if SizesAssigned_LT."Print Size" <> '' then
                                TempPurchLine2."BET FN Size" := SizesAssigned_LT."Print Size";
                            // ... FN TB 20.05.14
                        end;

                        trigger OnPreDataItem()
                        begin
                            // FN TB 20.05.14 ...
                            TempPrintMatrixContainerEntry_GTT.SetRange("Entry No.", TempPrintMatrixContainer_GTT."Entry No.");
                            TempPrintMatrixContainerEntry_GTT.SetRange("Document Type", TempPrintMatrixContainer_GTT."Document Type");
                            TempPrintMatrixContainerEntry_GTT.SetRange("Document No.", TempPrintMatrixContainer_GTT."Document No.");

                            SetRange(Number, 1, TempPrintMatrixContainerEntry_GTT.Count());
                            // ... FN TB 20.05.14
                        end;
                    }

                    trigger OnAfterGetRecord()
                    var
                        VendorColoursAssigned_LT: Record "BET FN Vendor Colours Assigned";
                        FashionDocumentMgt_LC: Codeunit "BET FN Fashion Document Mgt";
                        RecRef_LTR: RecordRef;
                        LastLineWasItemLine_L: Boolean;
                        InStream_L: InStream;
                        OutStream_L: OutStream;
                    begin
                        // FN TB 27.05.14 ...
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

                        TempPrintMatrixContainer_GTT.TranslateSizes(TempPrintMatrixContainer_GTT, Vendor_GT."Language Code");

                        if "Purchase Header"."Prices Including VAT" or
                           not (TempPrintMatrixContainer_GTT."VAT Calculation Type" = TempPrintMatrixContainer_GTT."VAT Calculation Type"::"Full VAT")
                        then
                            TotalSubTotal += TempPrintMatrixContainer_GTT."Line Amount";
                        TotalInvoiceDiscountAmount += TempPrintMatrixContainer_GTT."Inv. Discount Amount";
                        TotalAmount := TotalSubTotal - TotalInvoiceDiscountAmount;

                        PrintSecondMatrixLine_G := (TempPrintMatrixContainer_GTT."Size 13" <> ''); // 12 Größen in einer Zeile
                        PrintThirdMatrixLine_G := (TempPrintMatrixContainer_GTT."Size 25" <> ''); // FN ROP 15.06.18
                        PrintFourthMatrixLine_G := (TempPrintMatrixContainer_GTT."Size 37" <> ''); // FN ROP 15.06.18
                        // ... FN TB 27.05.14

                        // FN CLI 22.09.15 ...
                        if Vendor_GT."BET FN Use Vendor Colours" then begin
                            VendorColoursAssigned_LT.Reset();
                            VendorColoursAssigned_LT.SetRange("Item No.", TempPrintMatrixContainer_GTT."No.");
                            VendorColoursAssigned_LT.SetRange("Colour Code", TempPrintMatrixContainer_GTT.Colour);
                            VendorColoursAssigned_LT.SetRange("Vendor No.", "Purchase Header"."Buy-from Vendor No.");
                            if VendorColoursAssigned_LT.FindFirst() then begin
                                TempPrintMatrixContainer_GTT.Colour := VendorColoursAssigned_LT."Vendor Colour Code";
                                TempPrintMatrixContainer_GTT."Colour Description" := VendorColoursAssigned_LT."Vendor Colour Description";
                                TempPrintMatrixContainer_GTT.Modify();
                            end;
                        end;
                        // ... FN CLI 22.09.15

                        //FN CLI 13.11.17 ...
                        //statt:
                        //ReportItemNo_G := GetReportItemNo(TempPrintMatrixContainer_GTT."No."); //BEDAV SF 17.04.15
                        if Vendor_GT."BET FN Use Vendor Colours" then
                            ReportItemNo_G := CopyStr(Item_GT."Vendor Item No.", 1, MaxStrLen(ReportItemNo_G))
                        else
                            ReportItemNo_G := FashionLayoutMgt_GC.GetItemNo(TempPrintMatrixContainer_GTT."No."); //BEDAV SF 17.04.15
                        //... FN CLI 13.11.17
                    end;

                    trigger OnPreDataItem()
                    begin
                        // FN TB 27.05.14 ...
                        if not PrintMatrix_G then
                            CurrReport.Break();

                        TempPrintMatrixContainer_GTT.Reset();
                        SetRange(Number, 1, TempPrintMatrixContainer_GTT.Count());

                        PrintNonItemDiscountCaption_G := false;
                        // ... FN TB 27.05.14
                    end;
                }
                dataitem(VATCounter; "Integer")
                {
                    DataItemTableView = sorting(Number);
                    column(VATAmountLine__VAT_Base_; TempVATAmountLine."VAT Base")
                    {
                        AutoFormatExpression = "Purchase Header"."Currency Code";
                        AutoFormatType = 1;
                    }
                    column(VATAmountLine__VAT_Amount_; TempVATAmountLine."VAT Amount")
                    {
                        AutoFormatExpression = "Purchase Header"."Currency Code";
                        AutoFormatType = 1;
                    }
                    column(VATAmountLine__Line_Amount_; TempVATAmountLine."Line Amount")
                    {
                        AutoFormatExpression = "Purchase Header"."Currency Code";
                        AutoFormatType = 1;
                    }
                    column(VATAmountLine__Inv__Disc__Base_Amount_; TempVATAmountLine."Inv. Disc. Base Amount")
                    {
                        AutoFormatExpression = "Purchase Header"."Currency Code";
                        AutoFormatType = 1;
                    }
                    column(VATAmountLine__Invoice_Discount_Amount_; TempVATAmountLine."Invoice Discount Amount")
                    {
                        AutoFormatExpression = "Purchase Header"."Currency Code";
                        AutoFormatType = 1;
                    }
                    column(VATAmountLine__VAT___; TempVATAmountLine."VAT %")
                    {
                        DecimalPlaces = 0 : 5;
                    }
                    column(VATAmountLine__VAT_Identifier_; TempVATAmountLine."VAT Identifier")
                    {
                    }
                    column(VATCounter_Number; Number)
                    {
                    }
                    column(VATAmountLine__VAT___Caption; VATAmountLine__VAT___CaptionLbl)
                    {
                    }
                    column(VATAmountLine__VAT_Base__Control99Caption; VATAmountLine__VAT_Base__Control99CaptionLbl)
                    {
                    }
                    column(VATAmountLine__VAT_Amount__Control100Caption; VATAmountLine__VAT_Amount__Control100CaptionLbl)
                    {
                    }
                    column(VAT_Amount_SpecificationCaption; VAT_Amount_SpecificationCaptionLbl)
                    {
                    }
                    column(VATAmountLine__VAT_Identifier_Caption; VATAmountLine__VAT_Identifier_CaptionLbl)
                    {
                    }
                    column(VATAmountLine__Inv__Disc__Base_Amount__Control132Caption; VATAmountLine__Inv__Disc__Base_Amount__Control132CaptionLbl)
                    {
                    }
                    column(VATAmountLine__Line_Amount__Control131Caption; VATAmountLine__Line_Amount__Control131CaptionLbl)
                    {
                    }
                    column(VATAmountLine__Invoice_Discount_Amount__Control133Caption; VATAmountLine__Invoice_Discount_Amount__Control133CaptionLbl)
                    {
                    }
                    column(VATAmountLine__VAT_Base__Control107Caption; VATAmountLine__VAT_Base__Control107CaptionLbl)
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
                    column(VALVATAmountLCY; VALVATAmountLCY)
                    {
                        AutoFormatType = 1;
                    }
                    column(VALVATBaseLCY; VALVATBaseLCY)
                    {
                        AutoFormatType = 1;
                    }
                    column(VATAmountLine__VAT____Control160; TempVATAmountLine."VAT %")
                    {
                        DecimalPlaces = 0 : 5;
                    }
                    column(VATAmountLine__VAT_Identifier__Control161; TempVATAmountLine."VAT Identifier")
                    {
                    }
                    column(VATCounterLCY_Number; Number)
                    {
                    }
                    column(VALVATAmountLCY_Control158Caption; VALVATAmountLCY_Control158CaptionLbl)
                    {
                    }
                    column(VALVATBaseLCY_Control159Caption; VALVATBaseLCY_Control159CaptionLbl)
                    {
                    }
                    column(VATAmountLine__VAT____Control160Caption; VATAmountLine__VAT____Control160CaptionLbl)
                    {
                    }
                    column(VATAmountLine__VAT_Identifier__Control161Caption; VATAmountLine__VAT_Identifier__Control161CaptionLbl)
                    {
                    }
                    column(VALVATBaseLCY_Control166Caption; VALVATBaseLCY_Control166CaptionLbl)
                    {
                    }

                    trigger OnAfterGetRecord()
                    begin
                        TempVATAmountLine.GetLine(Number);
                        VALVATBaseLCY :=
                          TempVATAmountLine.GetBaseLCY(
                            "Purchase Header"."Posting Date", "Purchase Header"."Currency Code", "Purchase Header"."Currency Factor");
                        VALVATAmountLCY :=
                          TempVATAmountLine.GetAmountLCY(
                            "Purchase Header"."Posting Date", "Purchase Header"."Currency Code", "Purchase Header"."Currency Factor");
                    end;

                    trigger OnPreDataItem()
                    begin
                        if (not GLSetup."Print VAT specification in LCY") or
                           ("Purchase Header"."Currency Code" = '') or
                           (TempVATAmountLine.GetTotalVATAmount() = 0) then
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
                    column(Total_Number; Number)
                    {
                    }
                }
                dataitem(Total2; "Integer")
                {
                    DataItemTableView = sorting(Number) where(Number = const(1));
                    column(Purchase_Header___Pay_to_Vendor_No__; "Purchase Header"."Pay-to Vendor No.")
                    {
                    }
                    column(VendAddr_8_; VendAddr[8])
                    {
                    }
                    column(VendAddr_7_; VendAddr[7])
                    {
                    }
                    column(VendAddr_6_; VendAddr[6])
                    {
                    }
                    column(VendAddr_5_; VendAddr[5])
                    {
                    }
                    column(VendAddr_4_; VendAddr[4])
                    {
                    }
                    column(VendAddr_3_; VendAddr[3])
                    {
                    }
                    column(VendAddr_2_; VendAddr[2])
                    {
                    }
                    column(VendAddr_1_; VendAddr[1])
                    {
                    }
                    column(Total2_Number; Number)
                    {
                    }
                    column(Payment_DetailsCaption; Payment_DetailsCaptionLbl)
                    {
                    }
                    column(Vendor_No_Caption; Vendor_No_CaptionLbl)
                    {
                    }

                    trigger OnPreDataItem()
                    begin
                        if "Purchase Header"."Buy-from Vendor No." = "Purchase Header"."Pay-to Vendor No." then
                            CurrReport.Break();
                    end;
                }
                dataitem(Total3; "Integer")
                {
                    DataItemTableView = sorting(Number) where(Number = const(1));
                    column(Purchase_Header___Sell_to_Customer_No__; "Purchase Header"."Sell-to Customer No.")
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
                    column(ShipToAddr_6_; ShipToAddr[6])
                    {
                    }
                    column(ShipToAddr_7_; ShipToAddr[7])
                    {
                    }
                    column(ShipToAddr_8_; ShipToAddr[8])
                    {
                    }
                    column(Total3_Number; Number)
                    {
                    }
                    column(Ship_to_AddressCaption; Ship_to_AddressCaptionLbl)
                    {
                    }
                    column(Purchase_Header___Sell_to_Customer_No__Caption; "Purchase Header".FieldCaption("Sell-to Customer No."))
                    {
                    }

                    trigger OnPreDataItem()
                    begin
                        if ("Purchase Header"."Sell-to Customer No." = '') and (ShipToAddr[1] = '') then
                            CurrReport.Break();
                    end;
                }
                dataitem(PrepmtLoop; "Integer")
                {
                    DataItemTableView = sorting(Number) where(Number = filter(1 ..));
                    column(PrepmtLineAmount; PrepmtLineAmount)
                    {
                        AutoFormatExpression = "Purchase Header"."Currency Code";
                        AutoFormatType = 1;
                    }
                    column(PrepmtInvBuf__G_L_Account_No__; TempPrepmtInvBuf."G/L Account No.")
                    {
                    }
                    column(PrepmtInvBuf_Description; TempPrepmtInvBuf.Description)
                    {
                    }
                    column(TotalExclVATText_Control182; TotalExclVATText)
                    {
                    }
                    column(PrepmtInvBuf_Amount; TempPrepmtInvBuf.Amount)
                    {
                        AutoFormatExpression = "Purchase Header"."Currency Code";
                        AutoFormatType = 1;
                    }
                    column(PrepmtVATAmountLine_VATAmountText; TempPrepmtVATAmountLine.VATAmountText())
                    {
                    }
                    column(PrepmtVATAmount; PrepmtVATAmount)
                    {
                        AutoFormatExpression = "Purchase Header"."Currency Code";
                        AutoFormatType = 1;
                    }
                    column(TotalInclVATText_Control186; TotalInclVATText)
                    {
                    }
                    column(PrepmtInvBuf_Amount___PrepmtVATAmount; TempPrepmtInvBuf.Amount + PrepmtVATAmount)
                    {
                        AutoFormatExpression = "Purchase Header"."Currency Code";
                        AutoFormatType = 1;
                    }
                    column(VATAmountLine_VATAmountText_Control189; TempVATAmountLine.VATAmountText())
                    {
                    }
                    column(PrepmtTotalAmountInclVAT; PrepmtTotalAmountInclVAT)
                    {
                        AutoFormatExpression = "Purchase Header"."Currency Code";
                        AutoFormatType = 1;
                    }
                    column(PrepmtVATBaseAmount; PrepmtVATBaseAmount)
                    {
                        AutoFormatExpression = "Purchase Header"."Currency Code";
                        AutoFormatType = 1;
                    }
                    column(PrepmtLoop_Number; Number)
                    {
                    }
                    column(PrepmtLineAmount_Control173Caption; PrepmtLineAmount_Control173CaptionLbl)
                    {
                    }
                    column(PrepmtInvBuf_DescriptionCaption; PrepmtInvBuf_DescriptionCaptionLbl)
                    {
                    }
                    column(PrepmtInvBuf__G_L_Account_No__Caption; PrepmtInvBuf__G_L_Account_No__CaptionLbl)
                    {
                    }
                    column(Prepayment_SpecificationCaption; Prepayment_SpecificationCaptionLbl)
                    {
                    }
                    column(Prepmt_Purchase_Header___Prices_Including_VAT_; "Purchase Header"."Prices Including VAT")
                    {
                    }
                    dataitem(PrepmtDimLoop; "Integer")
                    {
                        DataItemTableView = sorting(Number) where(Number = filter(1 ..));
                        column(DimText_PrepmtDimLoop; DimText)
                        {
                        }
                        column(Line_DimensionsCaption_Control180; Line_DimensionsCaption_Control180Lbl)
                        {
                        }

                        trigger OnAfterGetRecord()
                        begin
                            if Number = 1 then begin
                                if not PrepmtDimSetEntry.FindSet() then
                                    CurrReport.Break();
                            end else
                                if not Continue then
                                    CurrReport.Break();

                            Clear(DimText);
                            Continue := false;
                            repeat
                                OldDimText := CopyStr(DimText, 1, MaxStrLen(OldDimText));
                                if DimText = '' then
                                    DimText := StrSubstNo('%1 %2', PrepmtDimSetEntry."Dimension Code", PrepmtDimSetEntry."Dimension Value Code")
                                else
                                    DimText :=
                                      CopyStr(StrSubstNo(
                                        '%1, %2 %3', DimText,
                                        PrepmtDimSetEntry."Dimension Code", PrepmtDimSetEntry."Dimension Value Code"), 1, MaxStrLen(DimText));
                                if StrLen(DimText) > MaxStrLen(OldDimText) then begin
                                    DimText := OldDimText;
                                    Continue := true;
                                    exit;
                                end;
                            until PrepmtDimSetEntry.Next() = 0;
                        end;

                        trigger OnPreDataItem()
                        begin
                            if not ShowInternalInfo then
                                CurrReport.Break();
                        end;
                    }

                    trigger OnAfterGetRecord()
                    begin
                        if Number = 1 then begin
                            if not TempPrepmtInvBuf.Find('-') then
                                CurrReport.Break();
                        end else
                            if TempPrepmtInvBuf.Next() = 0 then
                                CurrReport.Break();

                        if ShowInternalInfo then
                            PrepmtDimSetEntry.SetRange("Dimension Set ID", TempPrepmtInvBuf."Dimension Set ID");

                        if "Purchase Header"."Prices Including VAT" then
                            PrepmtLineAmount := TempPrepmtInvBuf."Amount Incl. VAT"
                        else
                            PrepmtLineAmount := TempPrepmtInvBuf.Amount;
                    end;
                }
                dataitem(PrepmtVATCounter; "Integer")
                {
                    DataItemTableView = sorting(Number);
                    column(PrepmtVATAmountLine__VAT_Amount_; TempPrepmtVATAmountLine."VAT Amount")
                    {
                        AutoFormatExpression = "Purchase Header"."Currency Code";
                        AutoFormatType = 1;
                    }
                    column(PrepmtVATAmountLine__VAT_Base_; TempPrepmtVATAmountLine."VAT Base")
                    {
                        AutoFormatExpression = "Purchase Header"."Currency Code";
                        AutoFormatType = 1;
                    }
                    column(PrepmtVATAmountLine__Line_Amount_; TempPrepmtVATAmountLine."Line Amount")
                    {
                        AutoFormatExpression = "Purchase Header"."Currency Code";
                        AutoFormatType = 1;
                    }
                    column(PrepmtVATAmountLine__VAT___; TempPrepmtVATAmountLine."VAT %")
                    {
                        DecimalPlaces = 0 : 5;
                    }
                    column(PrepmtVATAmountLine__VAT_Identifier_; TempPrepmtVATAmountLine."VAT Identifier")
                    {
                    }
                    column(PrepmtVATCounter_Number; Number)
                    {
                    }
                    column(PrepmtVATAmountLine__VAT_Amount__Control194Caption; PrepmtVATAmountLine__VAT_Amount__Control194CaptionLbl)
                    {
                    }
                    column(PrepmtVATAmountLine__VAT_Base__Control195Caption; PrepmtVATAmountLine__VAT_Base__Control195CaptionLbl)
                    {
                    }
                    column(PrepmtVATAmountLine__Line_Amount__Control196Caption; PrepmtVATAmountLine__Line_Amount__Control196CaptionLbl)
                    {
                    }
                    column(PrepmtVATAmountLine__VAT____Control197Caption; PrepmtVATAmountLine__VAT____Control197CaptionLbl)
                    {
                    }
                    column(Prepayment_VAT_Amount_SpecificationCaption; Prepayment_VAT_Amount_SpecificationCaptionLbl)
                    {
                    }
                    column(PrepmtVATAmountLine__VAT_Identifier_Caption; PrepmtVATAmountLine__VAT_Identifier_CaptionLbl)
                    {
                    }
                    column(PrepmtVATAmountLine__VAT_Base__Control216Caption; PrepmtVATAmountLine__VAT_Base__Control216CaptionLbl)
                    {
                    }

                    trigger OnAfterGetRecord()
                    begin
                        TempPrepmtVATAmountLine.GetLine(Number);
                    end;

                    trigger OnPreDataItem()
                    begin
                        SetRange(Number, 1, TempPrepmtVATAmountLine.Count());
                    end;
                }
                dataitem(PrepmtTotal; "Integer")
                {
                    DataItemTableView = sorting(Number) where(Number = const(1));
                    column(PrepmtPaymentTerms_Description; PrepmtPaymentTerms.Description)
                    {
                    }
                    column(PrepmtTotal_Number; Number)
                    {
                    }
                    column(PrepmtPaymentTerms_DescriptionCaption; PrepmtPaymentTerms_DescriptionCaptionLbl)
                    {
                    }

                    trigger OnPreDataItem()
                    begin
                        if not TempPrepmtInvBuf.Find('-') then
                            CurrReport.Break();
                    end;
                }

                trigger OnAfterGetRecord()
                begin
                    // FN TB 27.05.14 Funktionen zum Rundung berechnen und MwSt. Zeilen aufbauen in OnAfterGetRecord von Purchase Header verschoben

                    if Number > 1 then
                        CopyText := CopyLbl;

                    TotalSubTotal := 0;
                    TotalInvoiceDiscountAmount := 0;
                    TotalAmount := 0;
                end;

                trigger OnPostDataItem()
                begin
                    if not CurrReport.Preview() then
                        PurchCountPrinted.Run("Purchase Header");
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
                TempPrepmtPurchLine: Record "Purchase Line" temporary;
                TempPurchLine: Record "Purchase Line" temporary;
                Language_LC: Codeunit Language;
            begin
                Vendor_GT.Get("Buy-from Vendor No."); // FN TB 27.05.14
                "Language Code" := Vendor_GT."Language Code"; // FN TB 27.05.14
                CurrReport.Language := Language_LC.GetLanguageIdOrDefault("Language Code");

                //beterna LS 22.06.2018...
                FormatAddressFields("Purchase Header");
                FormatDocumentFields("Purchase Header");
                //...beterna LS 22.06.2018 statt:
                // if RespCenter.Get("Responsibility Center") then begin
                //  FormatAddr.RespCenter(CompanyAddr,RespCenter);
                //  CompanyInfo."Phone No." := RespCenter."Phone No.";
                //  CompanyInfo."Fax No." := RespCenter."Fax No.";
                // end else
                //  FormatAddr.Company(CompanyAddr,CompanyInfo);

                DimSetEntry1.SetRange("Dimension Set ID", "Dimension Set ID");

                //beterna LS 22.06.2018
                // if "Purchaser Code" = '' then begin
                //  SalesPurchPerson.Init();
                //  PurchaserText := '';
                // end else begin
                //  SalesPurchPerson.Get("Purchaser Code");
                //  PurchaserText := PurchaserLbl
                // end;
                //
                // if "Your Reference" = '' then
                //  ReferenceText := ''
                // else
                //  ReferenceText := FIELDCAPTION("Your Reference");
                //
                // if "VAT Registration No." = '' then
                //  VATNoText := ''
                // else
                //  VATNoText := FIELDCAPTION("VAT Registration No.");
                //
                // if "Currency Code" = '' then begin
                //  GLSetup.TestField("LCY Code");
                //  TotalText := StrSubstNo(Total2Lbl,GLSetup."LCY Code");
                //  TotalInclVATText := StrSubstNo(TotalInclVatLbl,GLSetup."LCY Code");
                //  TotalExclVATText := StrSubstNo(TotalExclVatLbl,GLSetup."LCY Code");
                //  CurrencyCode_G := GLSetup."LCY Code"; // FN TB 22.05.14
                // end else begin
                //  TotalText := StrSubstNo(Total2Lbl,"Currency Code");
                //  TotalInclVATText := StrSubstNo(TotalInclVatLbl,"Currency Code");
                //  TotalExclVATText := StrSubstNo(TotalExclVatLbl,"Currency Code");
                //  CurrencyCode_G := "Currency Code"; // FN TB 22.05.14
                // end;
                //
                // FormatAddr.PurchHeaderBuyFrom(BuyFromAddr,"Purchase Header");
                // if "Buy-from Vendor No." <> "Pay-to Vendor No." then
                //  FormatAddr.PurchHeaderPayTo(VendAddr,"Purchase Header");
                //
                // if "Payment Terms Code" = '' then
                //  PaymentTerms.Init()
                // else begin
                //  PaymentTerms.Get("Payment Terms Code");
                //  PaymentTerms.TranslateDescription(PaymentTerms,"Language Code");
                // end;
                //
                // if "Prepmt. Payment Terms Code" = '' then
                //  PrepmtPaymentTerms.Init()
                // else begin
                //  PrepmtPaymentTerms.Get("Prepmt. Payment Terms Code");
                //  PrepmtPaymentTerms.TranslateDescription(PrepmtPaymentTerms,"Language Code");
                // end;
                //
                // if "Shipment Method Code" = '' then
                //  ShipmentMethod.Init()
                // else begin
                //  ShipmentMethod.Get("Shipment Method Code");
                //  ShipmentMethod.TranslateDescription(ShipmentMethod,"Language Code");
                // end;
                //
                // FormatAddr.PurchHeaderShipTo(ShipToAddr,"Purchase Header");

                if not CurrReport.Preview() then begin
                    if ArchiveDocument then
                        ArchiveManagement.StorePurchDocument("Purchase Header", LogInteraction);

                    if LogInteraction then begin
                        CalcFields("No. of Archived Versions");
                        SegManagement.LogDocument(
                          13, "No.", "Doc. No. Occurrence", "No. of Archived Versions", Database::Vendor, "Buy-from Vendor No.",
                          "Purchaser Code", '', "Posting Description", '');
                    end;
                end;

                // FN TB 26.05.14 ...
                // aus OnAfterGetRecord von CopyLoop verschoben ...
                Clear(TempPurchLine2);
                Clear(PurchPost);
                TempPurchLine2.DeleteAll();
                TempVATAmountLine.DeleteAll();
                PurchPost.GetPurchLines("Purchase Header", TempPurchLine2, 0);
                TempPurchLine2.CalcVATAmountLines(0, "Purchase Header", TempPurchLine2, TempVATAmountLine);
                TempPurchLine2.UpdateVATOnLines(0, "Purchase Header", TempPurchLine2, TempVATAmountLine);
                VATAmount := TempVATAmountLine.GetTotalVATAmount();
                VATBaseAmount := TempVATAmountLine.GetTotalVATBase();
                VATDiscountAmount :=
                  TempVATAmountLine.GetTotalVATDiscount("Purchase Header"."Currency Code", "Purchase Header"."Prices Including VAT");
                TotalAmountInclVAT := TempVATAmountLine.GetTotalAmountInclVAT();

                TempPrepmtInvBuf.DeleteAll();
                PurchPostPrepmt.GetPurchLines("Purchase Header", 0, TempPrepmtPurchLine);
                if (not TempPrepmtPurchLine.IsEmpty()) then begin
                    PurchPostPrepmt.GetPurchLinesToDeduct("Purchase Header", TempPurchLine);
                    if not TempPurchLine.IsEmpty() then
                        PurchPostPrepmt.CalcVATAmountLines("Purchase Header", TempPurchLine, TempPrePmtVATAmountLineDeduct, 1);
                end;
                PurchPostPrepmt.CalcVATAmountLines("Purchase Header", TempPrepmtPurchLine, TempPrepmtVATAmountLine, 0);
                if TempPrepmtVATAmountLine.FindSet() then
                    repeat
                        TempPrePmtVATAmountLineDeduct := TempPrepmtVATAmountLine;
                        if TempPrePmtVATAmountLineDeduct.Find() then begin
                            TempPrepmtVATAmountLine."VAT Base" := TempPrepmtVATAmountLine."VAT Base" - TempPrePmtVATAmountLineDeduct."VAT Base";
                            TempPrepmtVATAmountLine."VAT Amount" := TempPrepmtVATAmountLine."VAT Amount" - TempPrePmtVATAmountLineDeduct."VAT Amount";
                            TempPrepmtVATAmountLine."Amount Including VAT" := TempPrepmtVATAmountLine."Amount Including VAT" -
                              TempPrePmtVATAmountLineDeduct."Amount Including VAT";
                            TempPrepmtVATAmountLine."Line Amount" := TempPrepmtVATAmountLine."Line Amount" - TempPrePmtVATAmountLineDeduct."Line Amount";
                            TempPrepmtVATAmountLine."Inv. Disc. Base Amount" := TempPrepmtVATAmountLine."Inv. Disc. Base Amount" -
                              TempPrePmtVATAmountLineDeduct."Inv. Disc. Base Amount";
                            TempPrepmtVATAmountLine."Invoice Discount Amount" := TempPrepmtVATAmountLine."Invoice Discount Amount" -
                              TempPrePmtVATAmountLineDeduct."Invoice Discount Amount";
                            TempPrepmtVATAmountLine."Calculated VAT Amount" := TempPrepmtVATAmountLine."Calculated VAT Amount" -
                              TempPrePmtVATAmountLineDeduct."Calculated VAT Amount";
                            TempPrepmtVATAmountLine.Modify();
                        end;
                    until TempPrepmtVATAmountLine.Next() = 0;
                PurchPostPrepmt.UpdateVATOnLines("Purchase Header", TempPrepmtPurchLine, TempPrepmtVATAmountLine, 0);
                PurchPostPrepmt.BuildInvLineBuffer("Purchase Header", TempPrepmtPurchLine, 0, TempPrepmtInvBuf);
                PrepmtVATAmount := TempPrepmtVATAmountLine.GetTotalVATAmount();
                PrepmtVATBaseAmount := TempPrepmtVATAmountLine.GetTotalVATBase();
                PrepmtTotalAmountInclVAT := TempPrepmtVATAmountLine.GetTotalAmountInclVAT();
                // ... aus OnAfterGetRecord von CopyLoop verschoben

                if PrintMatrix_G then begin
                    TempPrintMatrixContainer_GTT.Reset();
                    TempPrintMatrixContainer_GTT.DeleteAll();
                    // TempPrintMatrixContainerEntry_GTT.Reset();
                    // TempPrintMatrixContainerEntry_GTT.DeleteAll();
                    //FN ROP 28.06.18...
                    TempPrintMatrixContainer_GTT.FillPrintContainerFromT38("Purchase Header", TempPrintMatrixContainer_GTT, TempPrintMatrixContainerEntry_GTT, 0, PrintAllSizes_G, CompressSizes_G, PrintReferenceSize_G);
                    //statt:TempPrintMatrixContainer_GTT.FillPrintContainerFromT38("Purchase Header",TempPrintMatrixContainer_GTT,TempPrintMatrixContainerEntry_GTT,0,PrintAllSizes_G);
                    // ...FN ROP 28.06.18

                end;
                // ... FN TB 26.05.14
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
                    field("No. of Copies"; NoOfCopies)
                    {
                        ApplicationArea = All;
                        Caption = 'No. of Copies';
                        ToolTip = 'Specifies the number of copies.';
                    }
                    field(ShowInternalInformation; ShowInternalInfo)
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
                    field("Archive Document"; ArchiveDocument)
                    {
                        ApplicationArea = All;
                        Caption = 'Archive Document';
                        ToolTip = 'Specifies whether to archive the document.';

                        trigger OnValidate()
                        begin
                            if not ArchiveDocument then
                                LogInteraction := false;
                        end;
                    }
                    field("Log Interaction"; LogInteraction)
                    {
                        ApplicationArea = All;
                        Caption = 'Log Interaction';
                        Enabled = LogInteractionEnable;
                        ToolTip = 'Specifies whether to log interaction.';

                        trigger OnValidate()
                        begin
                            if LogInteraction then
                                ArchiveDocument := ArchiveDocumentEnable;
                        end;
                    }
                    field(PrintItemPicture; PrintItemPicture_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Print Item Picture';
                        ToolTip = 'Specifies whether to print the item picture.';
                    }
                    field(PrintCompanyLogo; PrintCompanyLogo_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Print Company Logo';
                        ToolTip = 'Specifies whether to print the company logo.';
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
                                CompressSizes_G := false;//FN ROP 14.06.18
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
                            //FN ROP 14.06.18
                            if PrintAllSizes_G then
                                CompressSizes_G := false;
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
                            //FN ROP 14.06.18
                            if CompressSizes_G then
                                PrintAllSizes_G := false;
                        end;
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
            ArchiveDocument := PurchSetup."Archive Orders";
            LogInteraction := SegManagement.FindInteractionTemplateCode(Enum::"Interaction Log Entry Document Type"::"Purch. Ord.") <> '';

            LogInteractionEnable := LogInteraction;

            // PrintMatrix_G := true; #19243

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
        PurchSetup.Get();
    end;

    trigger OnPreReport()
    begin
        // FN TB 27.05.14 ...
        CompanyInfo.Get();
        if PrintCompanyLogo_G then
            CompanyInfo.CalcFields(CompanyInfo.Picture);
        // ... FN TB 27.05.14

        CurrReportNo := Report::"BET FN Purchase Order Fashion";
    end;

    var
        TempPrintMatrixContainerEntry_GTT: Record "BET FN Print Matrix Cntr Ent" temporary;
        TempPrintMatrixContainer_GTT: Record "BET FN Print Matrix Container" temporary;
        TempTenantMediaFooter_GTT: Record "Tenant Media" temporary;
        CompanyInfo: Record "Company Information";
        CurrExchRate: Record "Currency Exchange Rate";
        DimSetEntry1: Record "Dimension Set Entry";
        DimSetEntry2: Record "Dimension Set Entry";
        PrepmtDimSetEntry: Record "Dimension Set Entry";
        GLSetup: Record "General Ledger Setup";
        Item_GT: Record Item;
        PaymentTerms: Record "Payment Terms";
        PrepmtPaymentTerms: Record "Payment Terms";
        TempPrepmtInvBuf: Record "Prepayment Inv. Line Buffer" temporary;
        TempPurchLine2: Record "Purchase Line" temporary;
        PurchSetup: Record "Purchases & Payables Setup";
        RespCenter: Record "Responsibility Center";
        SalesPurchPerson: Record "Salesperson/Purchaser";
        ShipmentMethod: Record "Shipment Method";
        TempTenantMedia_GTT: Record "Tenant Media" temporary;
        TempPrepmtVATAmountLine: Record "VAT Amount Line" temporary;
        TempPrePmtVATAmountLineDeduct: Record "VAT Amount Line" temporary;
        TempVATAmountLine: Record "VAT Amount Line" temporary;
        Vendor_GT: Record Vendor;
        ArchiveManagement: Codeunit ArchiveManagement;
        FashionLayoutMgt_GC: Codeunit "BET FN Fashion Layout Mgt";
        MatrixMgt_GC: Codeunit "BET FN Matrix Mgt";
        FormatAddr: Codeunit "Format Address";
        FormatDocument: Codeunit "Format Document";
        PurchPost: Codeunit "Purch.-Post";
        PurchCountPrinted: Codeunit "Purch.Header-Printed";
        PurchPostPrepmt: Codeunit "Purchase-Post Prepayments";
        SegManagement: Codeunit SegManagement;
        TempBlob_GC: Codeunit "Temp Blob";
        ArchiveDocument: Boolean;
        ArchiveDocumentEnable: Boolean;
        CompressSizes_G: Boolean;
        Continue: Boolean;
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
        PrintThirdMatrixLine_G: Boolean;
        ShowInternalInfo: Boolean;
        UseEpostLayout_G: Boolean;
        UseFooterPicture: Boolean;
        CurrencyCode_G: Code[10];
        ReportItemNo_G: Code[20];
        PrepmtLineAmount: Decimal;
        PrepmtTotalAmountInclVAT: Decimal;
        PrepmtVATAmount: Decimal;
        PrepmtVATBaseAmount: Decimal;
        TotalAmount: Decimal;
        TotalAmountInclVAT: Decimal;
        TotalInvoiceDiscountAmount: Decimal;
        TotalSubTotal: Decimal;
        VALVATAmountLCY: Decimal;
        VALVATBaseLCY: Decimal;
        VATAmount: Decimal;
        VATBaseAmount: Decimal;
        VATDiscountAmount: Decimal;
        CurrReportNo: Integer;
        NoOfCopies: Integer;
        NoOfLoops: Integer;
        AmountCaptionLbl: Label 'Amount';
        AmountLbl: Label 'Amount';
        ColourLbl: Label 'Colour';
        CompanyInfo__Bank_Account_No__CaptionLbl: Label 'Account No.';
        CompanyInfo__Bank_Name_CaptionLbl: Label 'Bank';
        CompanyInfo__Fax_No__CaptionLbl: Label 'Fax No.';
        CompanyInfo__Giro_No__CaptionLbl: Label 'Giro No.';
        CompanyInfo__Phone_No__CaptionLbl: Label 'Phone No.';
        CompanyInfo__VAT_Registration_No__CaptionLbl: Label 'VAT Reg. No.';
        CopyLbl: Label 'COPY';
        Direct_Unit_CostCaptionLbl: Label 'Price';
        DiscountPercentLbl: Label 'Disc. %';
        ExchangeRateLbl: Label 'Exchange rate: %1/%2', Comment = '%1 %2';
        Header_DimensionsCaptionLbl: Label 'Header Dimensions';
        ItemReferenceNoLbl: Label 'Item Reference No.';
        Line_DimensionsCaption_Control180Lbl: Label 'Line Dimensions';
        Line_DimensionsCaptionLbl: Label 'Line Dimensions';
        LocalCurrencyLbl: Label 'Local Currency';
        LocationLbl: Label 'Loc';
        Order_No_CaptionLbl: Label 'Order No.';
        OrderLbl: Label 'Order %1', Comment = '%1';
        PageLbl: Label 'Page %1 of %2', Comment = '%1 %2';
        Payment_DetailsCaptionLbl: Label 'Payment Details';
        PaymentTerms_DescriptionCaptionLbl: Label 'Payment Terms';
        Prepayment_SpecificationCaptionLbl: Label 'Prepayment Specification';
        Prepayment_VAT_Amount_SpecificationCaptionLbl: Label 'Prepayment VAT Amount Specification';
        PrepmtInvBuf__G_L_Account_No__CaptionLbl: Label 'G/L Account No.';
        PrepmtInvBuf_DescriptionCaptionLbl: Label 'Description';
        PrepmtLineAmount_Control173CaptionLbl: Label 'Amount';
        PrepmtPaymentTerms_DescriptionCaptionLbl: Label 'Prepmt. Payment Terms';
        PrepmtVATAmountLine__Line_Amount__Control196CaptionLbl: Label 'Line Amount';
        PrepmtVATAmountLine__VAT____Control197CaptionLbl: Label 'VAT %';
        PrepmtVATAmountLine__VAT_Amount__Control194CaptionLbl: Label 'VAT Amount';
        PrepmtVATAmountLine__VAT_Base__Control195CaptionLbl: Label 'VAT Base';
        PrepmtVATAmountLine__VAT_Base__Control216CaptionLbl: Label 'Total';
        PrepmtVATAmountLine__VAT_Identifier_CaptionLbl: Label 'VAT Identifier';
        Purchase_Line___Line_Discount___CaptionLbl: Label 'Disc. %';
        PurchLine__Inv__Discount_Amount_CaptionLbl: Label 'Inv. Discount Amount';
        QuantityLbl: Label 'Qty';
        RecDateLbl: Label 'Rec. Date';
        Ship_to_AddressCaptionLbl: Label 'Ship-to Address';
        ShipmentMethod_DescriptionCaptionLbl: Label 'Shipment Method';
        SizeLbl: Label 'Size';
        SrLbl: Label 'SR';
        SubtotalCaptionLbl: Label 'Subtotal';
        // PurchaserLbl: Label 'Purchaser';
        Total2Lbl: Label 'Total';
        UoMLbl: Label 'UOM';
        VALVATAmountLCY_Control158CaptionLbl: Label 'VAT Amount';
        VALVATBaseLCY_Control159CaptionLbl: Label 'VAT Base';
        VALVATBaseLCY_Control166CaptionLbl: Label 'Total';
        VAT_Amount_SpecificationCaptionLbl: Label 'VAT Amount Specification';
        VATAmountLine__Inv__Disc__Base_Amount__Control132CaptionLbl: Label 'Inv. Disc. Base Amount';
        VATAmountLine__Invoice_Discount_Amount__Control133CaptionLbl: Label 'Invoice Discount Amount';
        VATAmountLine__Line_Amount__Control131CaptionLbl: Label 'Line Amount';
        VATAmountLine__VAT____Control160CaptionLbl: Label 'VAT %';
        VATAmountLine__VAT___CaptionLbl: Label 'VAT %';
        VATAmountLine__VAT_Amount__Control100CaptionLbl: Label 'VAT Amount';
        VATAmountLine__VAT_Base__Control99CaptionLbl: Label 'VAT Base';
        VATAmountLine__VAT_Base__Control107CaptionLbl: Label 'Total';
        VATAmountLine__VAT_Identifier__Control161CaptionLbl: Label 'VAT Identifier';
        VATAmountLine__VAT_Identifier_CaptionLbl: Label 'VAT Identifier';
        VatAmountSpecificationLbl: Label 'VAT Amount Specification in ';
        VATDiscountAmountCaptionLbl: Label 'Payment Discount on VAT';
        Vendor_No_CaptionLbl: Label 'Vendor No.';
        YourReferenceLbl: Label 'Your Reference';
        CopyText: Text[30];
        PurchaserText: Text[30];
        BuyFromAddr: array[8] of Text[50];
        CompanyAddr: array[8] of Text[50];
        FooterArray_G: array[4, 4] of Text[50];
        ItemReferenceNoCaption_G: Text[50];
        ShipToAddr: array[8] of Text[50];
        SizeFromComment_G: Text[50];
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
    /// InitializeRequest.
    /// </summary>
    /// <param name="NewNoOfCopies">Integer.</param>
    /// <param name="NewShowInternalInfo">Boolean.</param>
    /// <param name="NewArchiveDocument">Boolean.</param>
    /// <param name="NewLogInteraction">Boolean.</param>
    procedure InitializeRequest(NewNoOfCopies: Integer; NewShowInternalInfo: Boolean; NewArchiveDocument: Boolean; NewLogInteraction: Boolean)
    begin
        NoOfCopies := NewNoOfCopies;
        ShowInternalInfo := NewShowInternalInfo;
        ArchiveDocument := NewArchiveDocument;
        LogInteraction := NewLogInteraction;
    end;

    local procedure FormatAddressFields(var PurchaseHeader: Record "Purchase Header")
    begin
        FormatAddr.GetCompanyAddr(PurchaseHeader."Responsibility Center", RespCenter, CompanyInfo, CompanyAddr);
        FormatAddr.PurchHeaderBuyFrom(BuyFromAddr, PurchaseHeader);
        if PurchaseHeader."Buy-from Vendor No." <> PurchaseHeader."Pay-to Vendor No." then
            FormatAddr.PurchHeaderPayTo(VendAddr, PurchaseHeader);
        FormatAddr.PurchHeaderShipTo(ShipToAddr, PurchaseHeader);

        if UseEpostLayout_G then
            CompressArray(BuyFromAddr);
    end;

    local procedure FormatDocumentFields(PurchaseHeader: Record "Purchase Header")
    var
        BETFNDocumentFooterSetup: Record "BET FN Document Footer Setup";
        CurrPurchPersText: Text[50];
    begin
        FashionLayoutMgt_GC.SetTotalLabels(PurchaseHeader."Currency Code", TotalText, TotalInclVATText, TotalExclVATText, CurrencyCode_G);
        FashionLayoutMgt_GC.SetPurchaser(SalesPurchPerson, PurchaseHeader."Purchaser Code", CurrPurchPersText);
        PurchaserText := CopyStr(CurrPurchPersText, 1, maxstrlen(PurchaserText));

        FashionLayoutMgt_GC.GetDocumentFooterAsArrayOrPicture(CurrReportNo, PurchaseHeader."Language Code", PurchaseHeader."Buy-from Country/Region Code", FooterArray_G, TempTenantMediaFooter_GTT);

        FormatDocument.SetPaymentTerms(PaymentTerms, PurchaseHeader."Payment Terms Code", PurchaseHeader."Language Code");
        FormatDocument.SetPaymentTerms(PrepmtPaymentTerms, PurchaseHeader."Prepmt. Payment Terms Code", PurchaseHeader."Language Code");
        FormatDocument.SetShipmentMethod(ShipmentMethod, PurchaseHeader."Shipment Method Code", PurchaseHeader."Language Code");

        ReferenceText := FormatDocument.SetText(PurchaseHeader."Your Reference" <> '', YourReferenceLbl);
        VATNoText := FormatDocument.SetText(PurchaseHeader."VAT Registration No." <> '', CompanyInfo__VAT_Registration_No__CaptionLbl);
        CopyText := CopyStr(FormatDocument.SetText(PurchaseHeader."No. Printed" > 0, CopyLbl), 1, MaxStrLen(CopyText));

        if FashionLayoutMgt_GC.GetDocumentFooterSetup(CurrReportNo, PurchaseHeader."Language Code", PurchaseHeader."Buy-from Country/Region Code", BETFNDocumentFooterSetup) then
            UseFooterPicture := BETFNDocumentFooterSetup.Type = BETFNDocumentFooterSetup.Type::Picture;
    end;
}

