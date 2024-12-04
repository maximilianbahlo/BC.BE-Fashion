/// <summary>
/// [fn-reports]
/// Modules: 
/// </summary>
report 5079213 "BET FN Sales Order Cnfrmn FN 2"
{
    // FN TB 23.05.14 Bericht 205 kopiert und für Matrixdruck angepasst
    // FN TB 11.06.14 Layout an offiziellen Styleguide angepasst
    // FN TB 13.06.14 an Änderungen von Betragsfeldern in Matrix Container angepasst
    // FN TB 12.08.14 Artikelbild wird jetzt aus Fashion-Dokumenten geholt
    // FN TB 11.12.14 neuer Filter auf Kommentarzeilen "Order Confirmation" = true
    // FN SF 28.03.15 Artikelnr. 2 anhand von Einrichtung
    // FN CLI 09.10.15 Ticket 547: RDLC-layout -> Absender einzeilig über Kundenadresse hinzugefügt
    // BEDAV SF 18.02.16 Adressfelder (Geeignete Größe-->Abschneiten von Buchstaben wie g etc. vermeiden)
    // 
    // BEDAV HW 12.09.16 Picture als MediaSet+ Anp. CustAddr "Sales Header" - OnAfterGetRecord
    // 
    // FN      CLI 27.06.17 Ticket #923: Fehlende Gesamtmenge Matrix ergänzt
    // FN      CLI 15.03.18 Ticket #1066: Fieldcaptions durch Textkonstanten ersetzt
    // FN      CLI 19.03.18 Ticket #741: RDLC-Layout angepasst -> Textbox "STRSUBSTNO_Text004_CopyText_1" vergrößert
    // 
    // beterna LS  05.06. - 12.06.2018 : Fußzeilen-Array füllen,
    //                                   Stornierte Artikel andrucken, Anp. KOPIE-Kennzeichnung, Layout Anpassungen,
    //                                   Caption "Referenznr." statt "Ihre Referenz" verwendet,
    //                                   Druck nur bei Freigegebenen Aufträgen möglich, E-Post Layout auswählbar
    //                                   Häkchen für Stornotabelle
    // beterna ROP 14.06.18 #1141, Anp.Sales Header - OnAfterGetRecord()
    // beterna LS  15.06.2018 : Code-Auslagerung in CodeUnits "Format Document" und "Fashion Layout Mgt."
    // beterna LS  18.06.2018 : Korrektur RDLC-Layout (unsichtbare Zeile am Ende)
    // beterna ROP 29.06.2018 #1139, Druck von Ländergrößen
    // beterna LS  04.07.2018 : Status als ReqFilterField für Sales Header
    // beterna CLI 05.11.2018 #1087 PrintSize

    ApplicationArea = All;
    UsageCategory = None;
    DefaultLayout = RDLC;
    RDLCLayout = 'layout/SalesOrderConfirmationFN2.rdlc';
    Caption = 'Order Confirmation';
    PreviewMode = PrintLayout;

    dataset
    {
        dataitem("Sales Header";
        "Sales Header")
        {
            DataItemTableView = sorting("Document Type", "No.") where("Document Type" = const(Order));
            RequestFilterFields = "No.", "Sell-to Customer No.", "No. Printed", Status;
            RequestFilterHeading = 'Sales Order';
            column(No_SalesHeader; "No.")
            {
            }
            dataitem(CopyLoop; "Integer")
            {
                DataItemTableView = sorting(Number);
                column(CopyLoop_Number; Number)
                {
                }
                dataitem(SendHeaderFields; "Integer")
                {
                    DataItemTableView = sorting(Number) where(Number = const(1));
                    column(CompanyInfo2Picture; CompanyInfo2.Picture)
                    {
                    }
                    column(CompanyInfo3Picture; CompanyInfo3.Picture)
                    {
                    }
                    column(CompanyInfo1Picture; CompanyInfo1.Picture)
                    {
                    }
                    column(OrderConfirmCopyCaption; StrSubstNo(OrderConfirmLbl, CopyText))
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
                    column(CompanyAddr5; CompanyAddr[5])
                    {
                    }
                    column(CompanyAddr6; CompanyAddr[6])
                    {
                    }
                    column(DocumenDateLbl; DocumenDateLbl)
                    {
                    }
                    column(DocumentDate_SalesHeader; Format("Sales Header"."Document Date", 0, 7))
                    {
                    }
                    column(SalesPurchPersonCodeLbl; SalesPurchPersonCodeLbl)
                    {
                    }
                    column(SalesPurchPersonCode; "Sales Header"."Salesperson Code")
                    {
                    }
                    column(SalesPurchPersonPhoneNoLbl; SalesPurchPersonPhoneNoLbl)
                    {
                    }
                    column(SalesPurchPersonPhoneNo; SalesPurchPersonPhoneNo)
                    {
                    }
                    column(SalesPurchPersonEMailLbl; SalesPurchPersonEMailLbl)
                    {
                    }
                    column(SalesPurchPersonEMail; SalesPurchPersonEMail)
                    {
                    }
                    column(CompanyInfoEmail; CompanyInfo."E-Mail")
                    {
                    }
                    column(CompanyInfoPhNo; CompanyInfo."Phone No.")
                    {
                    }
                    column(CompanyInfo__Fax_No__; CompanyInfo."Fax No.")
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
                    column(BilltoCustNo_SalesHeader; "Sales Header"."Bill-to Customer No.")
                    {
                    }
                    column(VATNoText; VATNoText)
                    {
                    }
                    column(VATRegNo_SalesHeader; "Sales Header"."VAT Registration No.")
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
                    column(SalesOrderReference_SalesHeader; "Sales Header"."Your Reference")
                    {
                    }
                    column(PageCaption; PageCaptionCapLbl)
                    {
                    }
                    column(CompanyInfo_Email_Caption; CompanyInfo_Email_CaptionLbl)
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
                    column(BilltoCustNo_SalesHeaderCaption; BillToCustomerNoLbl)
                    {
                    }
                    column(SalesHeader_ExternalDocumentNoCaption; ExternalDocumentNoCaption_G)
                    {
                    }
                    column(SalesHeader_ExternalDocumentNo; "Sales Header"."External Document No.")
                    {
                    }
                    column(PaymentTerms_DescriptionCaption; PaymentTerms_DescriptionCaptionLbl)
                    {
                    }
                    column(PmntTermsDesc; PaymentTerms.Description)
                    {
                    }
                    column(ShipmentMethod_DescriptionCaption; ShipmentMethod_DescriptionCaptionLbl)
                    {
                    }
                    column(ShptMethodDesc; ShipmentMethod.Description)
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

                dataitem(AdvancedTextMgtHdr_SalesHeader; "BET FN Advanced Text Mgt Hdr")
                {
                    DataItemTableView = sorting("Source Table", "Source Field 1", "Source Field 2", "Source Field 3", "Source Field 4") where("Source Table" = const(Database::"Sales Header"), "Sales Order" = const(true));
                    column(EntryNo_AdvancedTextMgtHdr_SalesHeader; "Entry No.")
                    {
                    }
                    column(SectionType_AdvancedTextMgtHdr_SalesHeader; AdvTextSectionTypeIntSalesHeader)
                    {
                    }
                    dataitem(AdvancedTextMgtLn_SalesHeader; "BET FN Advanced Text Mgt Ln")
                    {
                        DataItemLink = "Advanced Text Mgt. No." = field("Entry No.");
                        column(LineNo_AdvancedTextMgtLn_SalesHeader; "Line No.")
                        {
                        }
                        column(Text_AdvancedTextMgtLn_SalesHeader; "Text")
                        {
                        }
                    }

                    trigger OnPreDataItem()
                    begin
                        AdvancedTextMgtHdr_SalesHeader.SetRange("Source Table", Database::"Sales Header");
                        AdvancedTextMgtHdr_SalesHeader.SetRange("Source Field 1", Format("Sales Header"."Document Type".AsInteger()));
                        AdvancedTextMgtHdr_SalesHeader.SetRange("Source Field 2", "Sales Header"."No.");
                    end;

                    trigger OnAfterGetRecord()
                    begin
                        AdvTextSectionTypeIntSalesHeader := AdvancedTextMgtHdr_SalesHeader."Section Type";
                    end;
                }

                dataitem(DimensionLoop1; "Integer")
                {
                    DataItemLinkReference = "Sales Header";
                    DataItemTableView = sorting(Number) where(Number = filter(1 ..));
                    column(DimensionLoop1_Number; Number)
                    {
                    }
                    column(DimText; DimText)
                    {
                    }
                    column(Header_DimensionsCaption; Header_DimensionsCaptionLbl)
                    {
                    }

                    trigger OnAfterGetRecord()
                    begin
                        if Number = 1 then begin
                            if not DimSetEntry1.Find('-') then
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
                                  '%1 %2', DimSetEntry1."Dimension Code", DimSetEntry1."Dimension Value Code")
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
                        until (DimSetEntry1.Next() = 0);
                    end;

                    trigger OnPreDataItem()
                    begin
                        if not ShowInternalInfo then
                            CurrReport.Break();
                    end;
                }
                dataitem("Sales Comment Line"; "Sales Comment Line")
                {
                    DataItemLink = "Document Type" = field("Document Type"), "No." = field("No.");
                    DataItemLinkReference = "Sales Header";
                    DataItemTableView = sorting("No.", "Document Line No.", "Line No.", "Document Type") where("Document Line No." = const(0), "BET FN Order Confirmation" = const(true));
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
                dataitem(CancelledSalesLine; "Sales Line")
                {
                    DataItemLink = "Document Type" = field("Document Type"), "Document No." = field("No.");
                    DataItemLinkReference = "Sales Header";
                    DataItemTableView = sorting("Document Type", "Document No.", "Line No.") where("BET FN Canceled" = const(true));
                    column(PrintCancelled; PrintCancelledPos_G)
                    {
                    }
                    column(Colour_CancelledSalesLine; CancelledSalesLine."BET FN Colour")
                    {
                    }
                    column(ItemNo_CancelledSalesLine; CancelledSalesLine."No.")
                    {
                    }
                    column(Description_CancelledSalesLine; CancelledSalesLine.Description)
                    {
                    }
                    column(SizeRun_CancelledSalesLine; CancelledSalesLine."BET FN Size Run")
                    {
                    }
                    column(Size_CancelledSalesLine; CancelledSalesLine."BET FN Size")
                    {
                    }
                    column(CanceledQuantity_CancelledSalesLine; CancelledSalesLine."BET FN Canceled Quantity")
                    {
                    }
                    column(CancelReasonCode_CancelledSalesLine; CancelledSalesLine."BET FN Cancel Reason Code")
                    {
                    }
                    column(ColourDescription_CancelledSalesLine; CancelledSalesLine."BET FN Colour Description")
                    {
                    }
                    column(UnitofMeasure_CancelledSalesLine; CancelledSalesLine."Unit of Measure")
                    {
                    }
                    column(CancelledPosNo_CancelledSalesLine; CancelledPosNo_G)
                    {
                    }
                    column(CancelPosCaption_CancelledSalesLine; CancelledPosNoCaptionLbl)
                    {
                    }
                    column(CancelHeaderCaption_CancelledSalesLine; CancelledHeaderTextCaptionLbl)
                    {
                    }
                    column(CancelReasonCaptionLbl_CancelledSalesLine; CancelReasonCaptionLbl)
                    {
                    }
                    column(CancelQtyCaption_CancelledSalesLine; QtyLbl)
                    {
                    }
                    column(CancelSizeRunCaption_CancelledSalesLine; SrLbl)
                    {
                    }
                    column(CancelSizeCaption_CancelledSalesLine; SizeLbl)
                    {
                    }
                    column(CancelColourCaption_CancelledSalesLine; ColourLbl)
                    {
                    }
                    column(ItemDescriptionCaption_CancelledSalesLine; CancelItemDescriptionCaptionLbl)
                    {
                    }
                    column(CancelUOMCaption_CancelledSalesLine; UomLbl)
                    {
                    }
                    column(CancelQtyTotalCaptionLbl_CancelledSalesLine; CancelQtyTotalCaptionLbl)
                    {
                    }
                    dataitem("Cancel Reason"; "BET FN Cancel Reason")
                    {
                        DataItemLink = Code = field("BET FN Cancel Reason Code");
                        column(Description_CancelReason; "Cancel Reason".Description)
                        {
                        }
                    }

                    trigger OnAfterGetRecord()
                    begin
                        CancelledPosNo_G += 1;
                    end;

                    trigger OnPreDataItem()
                    begin
                        //beterna LS 06.06.2018
                        CancelledPosNo_G := 0;
                    end;
                }
                dataitem(RoundLoop; "Integer")
                {
                    DataItemTableView = sorting(Number);
                    column(RoundLoop_Number; Number)
                    {
                    }
                    column(NNC_SalesLineLineAmt; NNC_SalesLineLineAmt)
                    {
                    }
                    column(NNC_SalesLineInvDiscAmt; NNC_SalesLineInvDiscAmt)
                    {
                    }
                    column(NNC_TotalLCY; NNC_TotalLCY)
                    {
                    }
                    column(NNC_TotalExclVAT; NNC_TotalExclVAT)
                    {
                    }
                    column(NNC_VATAmt; NNC_VATAmt)
                    {
                    }
                    column(NNC_TotalInclVAT; NNC_TotalInclVAT)
                    {
                    }
                    column(NNC_PmtDiscOnVAT; NNC_PmtDiscOnVAT)
                    {
                    }
                    column(NNC_TotalInclVAT2; NNC_TotalInclVAT2)
                    {
                    }
                    column(NNC_VatAmt2; NNC_VatAmt2)
                    {
                    }
                    column(NNC_TotalExclVAT2; NNC_TotalExclVAT2)
                    {
                    }
                    column(VATBaseDisc_SalesHeader; "Sales Header"."VAT Base Discount %")
                    {
                    }
                    column(DisplayAssemblyInfo; DisplayAssemblyInfo)
                    {
                    }
                    column(AsmInfoExistsForLine; AsmInfoExistsForLine)
                    {
                    }
                    column(LineNo_SalesLine; "Sales Line"."Line No.")
                    {
                    }
                    column(Type_SalesLine; Format("Sales Line".Type))
                    {
                    }
                    column(No_SalesLineCaption; NoLbl)
                    {
                    }
                    column(No_SalesLine; ReportNo_G)
                    {
                    }
                    column(Desc_SalesLineCaption; DescriptionLbl)
                    {
                    }
                    column(Desc_SalesLine; "Sales Line".Description)
                    {
                    }
                    column(Qty_SalesLineCaption; QuantityLbl)
                    {
                    }
                    column(Qty_SalesLine; "Sales Line".Quantity)
                    {
                    }
                    column(UOM_SalesLineCaption; UnitOfMeasureLbl)
                    {
                    }
                    column(UOM_SalesLine; "Sales Line"."Unit of Measure")
                    {
                    }
                    column(Unit_PriceCaption; Unit_PriceCaptionLbl)
                    {
                    }
                    column(UnitPrice_SalesLine; "Sales Line"."Unit Price")
                    {
                        AutoFormatExpression = "Sales Header"."Currency Code";
                        AutoFormatType = 2;
                    }
                    column(Sales_Line___Line_Discount___Caption; Sales_Line___Line_Discount___CaptionLbl)
                    {
                    }
                    column(LineDisc_SalesLine; "Sales Line"."Line Discount %")
                    {
                    }
                    column(AmountCaption; AmountCaptionLbl)
                    {
                    }
                    column(LineAmt_SalesLine; "Sales Line"."Line Amount")
                    {
                        AutoFormatExpression = "Sales Header"."Currency Code";
                        AutoFormatType = 1;
                    }
                    column(SalesLine__Inv__Discount_Amount_Caption; SalesLine__Inv__Discount_Amount_CaptionLbl)
                    {
                    }
                    column(SalesLine__Inv__Discount_Amount_; TempSalesLine."Inv. Discount Amount")
                    {
                        AutoFormatExpression = "Sales Header"."Currency Code";
                        AutoFormatType = 1;
                    }
                    column(TotalText; TotalText)
                    {
                    }
                    column(SalsLinAmtExclLineDiscAmt; TempSalesLine."Line Amount" - TempSalesLine."Inv. Discount Amount")
                    {
                        AutoFormatExpression = "Sales Header"."Currency Code";
                        AutoFormatType = 1;
                    }
                    column(TotalExclVATText; TotalExclVATText)
                    {
                    }
                    column(VATAmtLineVATAmtText3; TempVATAmountLine.VATAmountText())
                    {
                    }
                    column(TotalInclVATText; TotalInclVATText)
                    {
                    }
                    column(VATAmount; VATAmount)
                    {
                        AutoFormatExpression = "Sales Header"."Currency Code";
                        AutoFormatType = 1;
                    }
                    column(SalesLineAmtExclLineDisc; TempSalesLine."Line Amount" - TempSalesLine."Inv. Discount Amount" + VATAmount)
                    {
                        AutoFormatExpression = "Sales Header"."Currency Code";
                        AutoFormatType = 1;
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
                    column(TotalAmountInclVAT; TotalAmountInclVAT)
                    {
                        AutoFormatExpression = "Sales Header"."Currency Code";
                        AutoFormatType = 1;
                    }
                    column(SubtotalCaption; SubtotalCaptionLbl)
                    {
                    }
                    column(VATDiscountAmountCaption; VATDiscountAmountCaptionLbl)
                    {
                    }
                    column(Item_Picture; TempTenantMedia_GTT.Content)
                    {
                    }
                    column(SizeRun_SalesLine_Caption; SrLbl)
                    {
                    }
                    column(SizeRun_SalesLine; "Sales Line"."BET FN Size Run" + MatrixMgt_GC.GetSizeRunExtensionTranslationByCountry("Sales Line"."BET FN Size Run", Customer_GT."Country/Region Code", PrintReferenceSize_G))
                    {
                    }
                    column(Size_SalesLine_Caption; SizeLbl)
                    {
                    }
                    column(Size_SalesLine; MatrixMgt_GC.GetSizeTranslationByCountry("Sales Line"."BET FN Size Run", "Sales Line"."BET FN Size", Customer_GT."Country/Region Code", PrintReferenceSize_G))
                    {
                    }
                    column(Colour_SalesLine_Caption; ColourLbl)
                    {
                    }
                    column(Colour_SalesLine; "Sales Line"."BET FN Colour")
                    {
                    }
                    column(ColourDescription_SalesLine; "Sales Line"."BET FN Colour Description")
                    {
                    }
                    column(PricesInclVAT_SalesHeader; "Sales Header"."Prices Including VAT")
                    {
                    }
                    column(ShipmentDate_SalesLine_Caption; ShipDateLbl)
                    {
                    }
                    column(ShipmentDate_SalesLine; Format("Sales Line"."Shipment Date", 0, 7))
                    {
                    }
                    column(ItemReferenceNo_SalesLine_Caption; ItemReferenceNoCaption_G)
                    {
                    }
                    column(ItemReferenceNo_SalesLine; "Sales Line"."Item Reference No.")
                    {
                    }
                    dataitem(DimensionLoop2; "Integer")
                    {
                        DataItemTableView = sorting(Number) where(Number = filter(1 ..));
                        column(DimensionLoop2_Number; Number)
                        {
                        }
                        column(DimText_Control82; DimText)
                        {
                        }
                        column(Line_DimensionsCaption; Line_DimensionsCaptionLbl)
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

                            DimSetEntry2.SetRange("Dimension Set ID", "Sales Line"."Dimension Set ID");
                        end;
                    }
                    dataitem(AsmLoop; "Integer")
                    {
                        DataItemTableView = sorting(Number);
                        column(AsmLineUOMText; GetUnitOfMeasureDescr(AsmLine."Unit of Measure Code"))
                        {
                        }
                        column(AsmLineQuantity; AsmLine.Quantity)
                        {
                        }
                        column(AsmLineDescription; BlanksForIndent() + AsmLine.Description)
                        {
                        }
                        column(AsmLineNo; BlanksForIndent() + AsmLine."No.")
                        {
                        }
                        column(AsmLineType; AsmLine.Type)
                        {
                        }
                        column(AsmLoop_Number; Number)
                        {
                        }

                        trigger OnAfterGetRecord()
                        begin
                            if Number = 1 then
                                AsmLine.FindSet()
                            else
                                AsmLine.Next();
                        end;

                        trigger OnPreDataItem()
                        begin
                            if not DisplayAssemblyInfo then
                                CurrReport.Break();
                            if not AsmInfoExistsForLine then
                                CurrReport.Break();
                            AsmLine.SetRange("Document Type", AsmHeader."Document Type");
                            AsmLine.SetRange("Document No.", AsmHeader."No.");
                            SetRange(Number, 1, AsmLine.Count());
                        end;
                    }
                    dataitem("Sales Comment Line 2"; "Sales Comment Line")
                    {
                        DataItemTableView = sorting("No.", "Document Line No.", "Line No.", "Document Type");
                        column(Comment_SalesCommentLine2; Comment)
                        {
                        }

                        trigger OnPreDataItem()
                        begin
                            SetRange("Document Type", "Sales Line"."Document Type");
                            SetRange("No.", "Sales Line"."Document No.");
                            SetRange("Document Line No.", "Sales Line"."Line No.");
                            SetRange("BET FN Order Confirmation", true);
                        end;
                    }
                    dataitem(AdvancedTextMgtHdr_SalesLine; "BET FN Advanced Text Mgt Hdr")
                    {
                        DataItemTableView = sorting("Source Table", "Source Field 1", "Source Field 2", "Source Field 3", "Source Field 4") where("Source Table" = const(Database::"Sales Line"), "Sales Order" = const(true));
                        column(EntryNo_AdvancedTextMgtHdr_SalesLine; "Entry No.")
                        {
                        }
                        column(SectionType_AdvancedTextMgtHdr_SalesLine; AdvTextSectionTypeSalesLine)
                        {
                        }
                        dataitem(AdvancedTextMgtLn_SalesLine; "BET FN Advanced Text Mgt Ln")
                        {
                            DataItemLink = "Advanced Text Mgt. No." = field("Entry No.");
                            column(LineNo_AdvancedTextMgtLn_SalesLine; "Line No.")
                            {
                            }
                            column(Text_AdvancedTextMgtLn_SalesLine; "Text")
                            {
                            }
                        }

                        trigger OnPreDataItem()
                        begin
                            AdvancedTextMgtHdr_SalesLine.SetRange("Source Table", Database::"Sales Line");
                            AdvancedTextMgtHdr_SalesLine.SetRange("Source Field 1", Format("Sales Line"."Document Type".AsInteger()));
                            AdvancedTextMgtHdr_SalesLine.SetRange("Source Field 2", "Sales Line"."Document No.");
                            AdvancedTextMgtHdr_SalesLine.SetRange("Source Field 3", Format("Sales Line"."Line No."));
                        end;

                        trigger OnAfterGetRecord()
                        begin
                            AdvTextSectionTypeSalesLine := AdvancedTextMgtHdr_SalesLine."Section Type";
                        end;
                    }

                    trigger OnAfterGetRecord()
                    var
                        SizesAssigned_LT: Record "BET FN Sizes Assigned";
                        FashionDocumentMgt_LC: Codeunit "BET FN Fashion Document Mgt";
                        RecRef_LTR: RecordRef;
                        InStream_L: InStream;
                        OutStream_L: OutStream;
                    begin
                        if Number = 1 then
                            TempSalesLine.Find('-')
                        else
                            TempSalesLine.Next();
                        "Sales Line" := TempSalesLine;
                        if DisplayAssemblyInfo then
                            AsmInfoExistsForLine := TempSalesLine.AsmToOrderExists(AsmHeader);

                        if (TempSalesLine.Type = TempSalesLine.Type::"G/L Account") and (not ShowInternalInfo) then
                            "Sales Line"."No." := '';

                        if "Sales Header"."Prices Including VAT" or
                           not ("Sales Line"."VAT Calculation Type" = "Sales Line"."VAT Calculation Type"::"Full VAT")
                        then
                            NNC_SalesLineLineAmt += "Sales Line"."Line Amount";

                        NNC_SalesLineInvDiscAmt += "Sales Line"."Inv. Discount Amount";

                        NNC_TotalLCY := NNC_SalesLineLineAmt - NNC_SalesLineInvDiscAmt;

                        NNC_TotalExclVAT := NNC_TotalLCY;
                        NNC_VATAmt := VATAmount;
                        NNC_TotalInclVAT := NNC_TotalLCY + NNC_VATAmt;

                        NNC_PmtDiscOnVAT := -VATDiscountAmount;

                        NNC_TotalInclVAT2 := TotalAmountInclVAT;

                        NNC_VatAmt2 := VATAmount;
                        NNC_TotalExclVAT2 := VATBaseAmount;

                        // FN TB 12.08.14 ...
                        Clear(TempBlob_GC);
                        TempTenantMedia_GTT.Reset();
                        TempTenantMedia_GTT.DeleteAll();
                        if "Sales Line".Type = "Sales Line".Type::Item then begin
                            Item_GT.Get("Sales Line"."No.");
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

                        // FN TB 22.05.14 ...
                        ItemReferenceNoCaption_G := CopyStr(FormatDocument.SetText("Sales Line"."Item Reference No." = '', ItemReferenceNoLbl), 1, MaxStrLen(ItemReferenceNoCaption_G)); //beterna LS 07.06.2018

                        if not SizesAssigned_LT.Get("Sales Line"."BET FN Size Run", "Sales Line"."BET FN Size") then
                            Clear(SizesAssigned_LT);
                        if SizesAssigned_LT."Print Size" <> '' then
                            "Sales Line"."BET FN Size" := SizesAssigned_LT."Print Size";
                        // ... FN TB 22.05.14

                        ReportNo_G := FashionLayoutMgt_GC.GetItemNo("Sales Line"."No.");//BEDAV SF 28.03.15
                    end;

                    trigger OnPostDataItem()
                    begin
                        //SalesLine.DeleteAll(); FN TB 20.05.14, wird schon vor neuem befüllen gemacht
                    end;

                    trigger OnPreDataItem()
                    begin
                        // FN TB 19.05.14 ...
                        if PrintMatrix_G then
                            CurrReport.Break();
                        // ... FN TB 19.05.14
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
                    column(MatrixLine_No_Caption; NoLbl)
                    {
                    }
                    column(MatrixLine_No; ReportNo_G)
                    {
                    }
                    column(MatrixLine_Colour_Caption; ColourLbl)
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
                    column(MatrixLine_SizeRun; TempPrintMatrixContainer_GTT."Size Run" + MatrixMgt_GC.GetSizeRunExtensionTranslationByCountry(TempPrintMatrixContainer_GTT."Size Run", Customer_GT."Country/Region Code", PrintReferenceSize_G))
                    {
                    }
                    column(MatrixLine_Date1_Caption; ShipmentDateLbl)
                    {
                    }
                    column(MatrixLine_Date1; Format(TempPrintMatrixContainer_GTT."Date 1", 0, 7))
                    {
                    }
                    column(MatrixLine_UnitPrice_Caption; Unit_PriceCaptionLbl)
                    {
                    }
                    column(MatrixLine_UnitPrice; TempPrintMatrixContainer_GTT.Price)
                    {
                    }
                    column(MatrixLine_LineDiscount_Caption; DiscountPercentageLbl)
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
                    column(MatrixLine_Description_Caption; DescriptionLbl)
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
                        AutoFormatExpression = "Sales Header"."Currency Code";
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
                    column(MatrixLine_NNC_SalesLineLineAmt; NNC_SalesLineLineAmt)
                    {
                        AutoFormatExpression = "Sales Header"."Currency Code";
                        AutoFormatType = 1;
                    }
                    column(MatrixLine_NNC_SalesLineInvDiscAmt; NNC_SalesLineInvDiscAmt)
                    {
                        AutoFormatExpression = "Sales Header"."Currency Code";
                        AutoFormatType = 1;
                    }
                    column(MatrixLine_NNC_TotalLCY; NNC_TotalLCY)
                    {
                        AutoFormatExpression = "Sales Header"."Currency Code";
                        AutoFormatType = 1;
                    }
                    column(MatrixLine_NNC_TotalExclVAT; NNC_TotalExclVAT)
                    {
                        AutoFormatExpression = "Sales Header"."Currency Code";
                        AutoFormatType = 1;
                    }
                    column(MatrixLine_NNC_VATAmt; NNC_VATAmt)
                    {
                        AutoFormatExpression = "Sales Header"."Currency Code";
                        AutoFormatType = 1;
                    }
                    column(MatrixLine_NNC_TotalInclVAT; NNC_TotalInclVAT)
                    {
                        AutoFormatExpression = "Sales Header"."Currency Code";
                        AutoFormatType = 1;
                    }
                    column(MatrixLine_NNC_PmtDiscOnVAT; NNC_PmtDiscOnVAT)
                    {
                        AutoFormatExpression = "Sales Header"."Currency Code";
                        AutoFormatType = 1;
                    }
                    column(MatrixLine_NNC_TotalInclVAT2; NNC_TotalInclVAT2)
                    {
                        AutoFormatExpression = "Sales Header"."Currency Code";
                        AutoFormatType = 1;
                    }
                    column(MatrixLine_NNC_VatAmt2; NNC_VatAmt2)
                    {
                        AutoFormatExpression = "Sales Header"."Currency Code";
                        AutoFormatType = 1;
                    }
                    column(MatrixLine_NNC_TotalExclVAT2; NNC_TotalExclVAT2)
                    {
                        AutoFormatExpression = "Sales Header"."Currency Code";
                        AutoFormatType = 1;
                    }
                    column(MatrixLine_SubtotalCaption; SubtotalCaptionLbl)
                    {
                    }
                    column(MatrixLine_SalesLine__Inv__Discount_Amount_Caption; SalesLine__Inv__Discount_Amount_CaptionLbl)
                    {
                    }
                    column(MatrixLine_TotalText; TotalText)
                    {
                    }
                    column(MatrixLine_TotalExclVATText; TotalExclVATText)
                    {
                    }
                    column(MatrixLine_VATAmtLineVATAmtText; TempVATAmountLine.VATAmountText())
                    {
                    }
                    column(MatrixLine_TotalInclVATText; TotalInclVATText)
                    {
                    }
                    column(MatrixLine_VATDiscountAmountCaption; VATDiscountAmountCaptionLbl)
                    {
                    }
                    column(MatrixLine_PricesInclVAT_SalesHeader; "Sales Header"."Prices Including VAT")
                    {
                    }
                    column(MatrixLine_CurrencyCode; CurrencyCode_G)
                    {
                    }
                    column(MatrixLine_TotalQty_Caption; TotalQuantityLbl)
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

                                DimSetEntry2.SetRange("Dimension Set ID", TempSalesLine."Dimension Set ID");
                            end;
                        }
                        dataitem(AsmLoop2; "Integer")
                        {
                            DataItemTableView = sorting(Number);
                            column(MatrixLine_AsmInfoExistsForLine; AsmInfoExistsForLine)
                            {
                            }
                            column(MatrixLine_AsmLineUOMText; GetUnitOfMeasureDescr(AsmLine."Unit of Measure Code"))
                            {
                            }
                            column(MatrixLine_AsmLineQuantity; AsmLine.Quantity)
                            {
                            }
                            column(MatrixLine_AsmLineDescription; BlanksForIndent() + AsmLine.Description)
                            {
                            }
                            column(MatrixLine_AsmLineNo; BlanksForIndent() + AsmLine."No.")
                            {
                            }
                            column(MatrixLine_AsmLineType; AsmLine.Type)
                            {
                            }
                            column(MatrixLine_AsmLoop_Number; Number)
                            {
                            }

                            trigger OnAfterGetRecord()
                            begin
                                if Number = 1 then
                                    AsmLine.FindSet()
                                else
                                    AsmLine.Next();
                            end;

                            trigger OnPreDataItem()
                            begin
                                if not DisplayAssemblyInfo then
                                    CurrReport.Break();
                                if not AsmInfoExistsForLine then
                                    CurrReport.Break();
                                AsmLine.SetRange("Document Type", AsmHeader."Document Type");
                                AsmLine.SetRange("Document No.", AsmHeader."No.");
                                SetRange(Number, 1, AsmLine.Count());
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
                                    SizeFromComment_G := StrSubstNo('%1 %2', SizeLbl, TempSalesLine."BET FN Size");
                                    FirstComment_G := false;
                                end else
                                    Clear(SizeFromComment_G);
                            end;

                            trigger OnPreDataItem()
                            begin
                                SetRange("Document Type", TempSalesLine."Document Type");
                                SetRange("No.", TempSalesLine."Document No.");
                                SetRange("Document Line No.", TempSalesLine."Line No.");
                                SetRange("BET FN Order Confirmation", true);

                                FirstComment_G := true;
                            end;
                        }

                        trigger OnAfterGetRecord()
                        begin
                            // FN TB 20.05.14 ...
                            if Number = 1 then
                                TempPrintMatrixContainerEntry_GTT.FindSet()
                            else
                                TempPrintMatrixContainerEntry_GTT.Next();

                            TempSalesLine.Get(TempPrintMatrixContainerEntry_GTT."Document Type",
                              TempPrintMatrixContainerEntry_GTT."Document No.", TempPrintMatrixContainerEntry_GTT."Document Line No.");

                            if DisplayAssemblyInfo then
                                AsmInfoExistsForLine := TempSalesLine.AsmToOrderExists(AsmHeader);
                            // ... FN TB 20.05.14
                        end;

                        trigger OnPreDataItem()
                        begin
                            // FN TB 20.05.14 ...
                            TempPrintMatrixContainerEntry_GTT.SetRange("Entry No.", TempPrintMatrixContainer_GTT."Entry No.");

                            SetRange(Number, 1, TempPrintMatrixContainerEntry_GTT.Count());
                            // ... FN TB 20.05.14
                        end;
                    }
                    dataitem("Print Matrix Reference Loop"; "Integer")
                    {
                        DataItemTableView = sorting(Number);
                        column(SalesLineMatrixEntry_Size; TempSalesLine."BET FN Size")
                        {
                        }
                        column(SalesLineMatrixEntry_ItemReferenceNo_Caption; ItemReferenceNoLbl)
                        {
                        }
                        column(SalesLineMatrixEntry_ItemReferenceNo; TempSalesLine."Item Reference No.")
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

                            TempSalesLine.Get(TempPrintMatrixContainerEntry_GTT."Document Type",
                              TempPrintMatrixContainerEntry_GTT."Document No.", TempPrintMatrixContainerEntry_GTT."Document Line No.");

                            if TempSalesLine."Item Reference No." = '' then
                                CurrReport.Skip();

                            if not SizesAssigned_LT.Get(TempSalesLine."BET FN Size Run", TempSalesLine."BET FN Size") then
                                Clear(SizesAssigned_LT);
                            if SizesAssigned_LT."Print Size" <> '' then
                                TempSalesLine."BET FN Size" := SizesAssigned_LT."Print Size";
                            // ... FN TB 20.05.14
                        end;

                        trigger OnPreDataItem()
                        begin
                            // FN TB 20.05.14 ...
                            TempPrintMatrixContainerEntry_GTT.SetRange("Entry No.", TempPrintMatrixContainer_GTT."Entry No.");

                            SetRange(Number, 1, TempPrintMatrixContainerEntry_GTT.Count());
                            // ... FN TB 20.05.14
                        end;
                    }
                    dataitem(AdvancedTextMgtHdr_SalesLineMatrix; "BET FN Advanced Text Mgt Hdr")
                    {
                        DataItemTableView = sorting("Source Table", "Source Field 1", "Source Field 2", "Source Field 3", "Source Field 4") where("Source Table" = const(Database::"Sales Line"), "Sales Order" = const(true));
                        column(EntryNo_AdvancedTextMgtHdr_SalesLineMatrix; "Entry No.")
                        {
                        }
                        column(SectionType_AdvancedTextMgtHdr_SalesLineMatrix; AdvTextSectionTypeSalesLineMatrix)
                        {
                        }
                        dataitem(AdvancedTextMgtLn_SalesLineMatrix; "BET FN Advanced Text Mgt Ln")
                        {
                            DataItemLink = "Advanced Text Mgt. No." = field("Entry No.");
                            column(LineNo_AdvancedTextMgtLn_SalesLineMatrix; "Line No.")
                            {
                            }
                            column(Text_AdvancedTextMgtLn_SalesLineMatrix; "Text")
                            {
                            }
                        }

                        trigger OnPreDataItem()
                        begin
                            AdvancedTextMgtHdr_SalesLineMatrix.SetRange("Source Table", Database::"Sales Line");
                            AdvancedTextMgtHdr_SalesLineMatrix.SetRange("Source Field 1", Format(TempSalesLine."Document Type".AsInteger()));
                            AdvancedTextMgtHdr_SalesLineMatrix.SetRange("Source Field 2", TempSalesLine."Document No.");
                            AdvancedTextMgtHdr_SalesLineMatrix.SetRange("Source Field 3", Format(TempSalesLine."Line No."));
                        end;

                        trigger OnAfterGetRecord()
                        begin
                            AdvTextSectionTypeSalesLineMatrix := AdvancedTextMgtHdr_SalesLineMatrix."Section Type";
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
                        // FN TB 20.05.14 ...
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

                        TempPrintMatrixContainer_GTT.TranslateSizes(TempPrintMatrixContainer_GTT, "Sales Header"."Language Code");

                        PrintSecondMatrixLine_G := (TempPrintMatrixContainer_GTT."Size 13" <> ''); // 12 Größen in einer Zeile
                        PrintThirdMatrixLine_G := (TempPrintMatrixContainer_GTT."Size 25" <> '');   // FN ROP 20.06.18
                        PrintFourthMatrixLine_G := (TempPrintMatrixContainer_GTT."Size 37" <> '');  // FN ROP 20.06.18

                        if "Sales Header"."Prices Including VAT" or
                           not (TempPrintMatrixContainer_GTT."VAT Calculation Type" = TempPrintMatrixContainer_GTT."VAT Calculation Type"::"Full VAT")
                        then
                            NNC_SalesLineLineAmt += TempPrintMatrixContainer_GTT."Line Amount";
                        NNC_SalesLineInvDiscAmt += TempPrintMatrixContainer_GTT."Inv. Discount Amount";
                        NNC_TotalLCY := NNC_SalesLineLineAmt - NNC_SalesLineInvDiscAmt;
                        NNC_TotalExclVAT := NNC_TotalLCY;
                        NNC_TotalInclVAT += TempPrintMatrixContainer_GTT."Amount incl. VAT";
                        NNC_VATAmt := NNC_TotalInclVAT - NNC_TotalExclVAT;
                        NNC_PmtDiscOnVAT := -VATDiscountAmount;
                        NNC_TotalInclVAT2 := TotalAmountInclVAT;
                        NNC_VatAmt2 := VATAmount;
                        NNC_TotalExclVAT2 := VATBaseAmount;
                        // ... FN TB 20.05.14

                        ReportNo_G := FashionLayoutMgt_GC.GetItemNo(TempPrintMatrixContainer_GTT."No.");//BEDAV SF 28.03.15

                        TotalQty_G := TotalQty_G + TempPrintMatrixContainer_GTT.Sum; //FN CLI 27.06.17
                    end;

                    trigger OnPreDataItem()
                    begin
                        // FN TB 19.05.14 ...
                        if not PrintMatrix_G then
                            CurrReport.Break();

                        TempPrintMatrixContainer_GTT.Reset();
                        SetRange(Number, 1, TempPrintMatrixContainer_GTT.Count());

                        PrintNonItemDiscountCaption_G := false;
                        // ... FN TB 19.05.14
                    end;
                }
                dataitem(VATCounter; "Integer")
                {
                    DataItemTableView = sorting(Number);
                    column(VATCounter_Number; Number)
                    {
                    }
                    column(VATAmountLineVATBase; TempVATAmountLine."VAT Base")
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
                    column(SalesLineInvDiscAmt; TempVATAmountLine."Invoice Discount Amount")
                    {
                        AutoFormatExpression = "Sales Header"."Currency Code";
                        AutoFormatType = 1;
                    }
                    column(VATAmountLine__VAT___; TempVATAmountLine."VAT %")
                    {
                        DecimalPlaces = 0 : 5;
                    }
                    column(VATAmtLineVATIdentifier; TempVATAmountLine."VAT Identifier")
                    {
                    }
                    column(VATAmountLine__VAT___Caption; VATAmountLine__VAT___CaptionLbl)
                    {
                    }
                    column(VATAmountLine__VAT_Base__Control106Caption; VATAmountLine__VAT_Base__Control106CaptionLbl)
                    {
                    }
                    column(VATAmountLine__VAT_Amount__Control107Caption; VATAmountLine__VAT_Amount__Control107CaptionLbl)
                    {
                    }
                    column(VAT_Amount_SpecificationCaption; VAT_Amount_SpecificationCaptionLbl)
                    {
                    }
                    column(VATAmountLine__Inv__Disc__Base_Amount__Control73Caption; VATAmountLine__Inv__Disc__Base_Amount__Control73CaptionLbl)
                    {
                    }
                    column(VATAmountLine__Line_Amount__Control72Caption; VATAmountLine__Line_Amount__Control72CaptionLbl)
                    {
                    }
                    column(VATAmountLine__Invoice_Discount_Amount__Control74Caption; VATAmountLine__Invoice_Discount_Amount__Control74CaptionLbl)
                    {
                    }
                    column(VATAmountLine__VAT_Identifier_Caption; VATAmountLine__VAT_Identifier_CaptionLbl)
                    {
                    }
                    column(VATAmountLine__VAT_Base__Control114Caption; VATAmountLine__VAT_Base__Control114CaptionLbl)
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
                    column(VATCounterLCY_Number; Number)
                    {
                    }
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
                    column(VATAmountLine__VAT____Control151; TempVATAmountLine."VAT %")
                    {
                        DecimalPlaces = 0 : 5;
                    }
                    column(VATAmountLine__VAT_Identifier__Control152; TempVATAmountLine."VAT Identifier")
                    {
                    }
                    column(VALVATAmountLCY_Control149Caption; VALVATAmountLCY_Control149CaptionLbl)
                    {
                    }
                    column(VALVATBaseLCY_Control150Caption; VALVATBaseLCY_Control150CaptionLbl)
                    {
                    }
                    column(VATAmountLine__VAT____Control151Caption; VATAmountLine__VAT____Control151CaptionLbl)
                    {
                    }
                    column(VATAmountLine__VAT_Identifier__Control152Caption; VATAmountLine__VAT_Identifier__Control152CaptionLbl)
                    {
                    }
                    column(VALVATBaseLCY_Control160Caption; VALVATBaseLCY_Control160CaptionLbl)
                    {
                    }

                    trigger OnAfterGetRecord()
                    begin
                        TempVATAmountLine.GetLine(Number);
                        VALVATBaseLCY :=
                          TempVATAmountLine.GetBaseLCY(
                            "Sales Header"."Posting Date", "Sales Header"."Currency Code", "Sales Header"."Currency Factor");
                        VALVATAmountLCY :=
                          TempVATAmountLine.GetAmountLCY(
                            "Sales Header"."Posting Date", "Sales Header"."Currency Code", "Sales Header"."Currency Factor");
                    end;

                    trigger OnPreDataItem()
                    begin
                        if (not GLSetup."Print VAT specification in LCY") or
                           ("Sales Header"."Currency Code" = '') or
                           (TempVATAmountLine.GetTotalVATAmount() = 0) then
                            CurrReport.Break();

                        SetRange(Number, 1, TempVATAmountLine.Count());

                        if GLSetup."LCY Code" = '' then
                            VALSpecLCYHeader := VatAmountSpecLbl + LocalCurrencyLbl
                        else
                            VALSpecLCYHeader := VatAmountSpecLbl + Format(GLSetup."LCY Code");

                        CurrExchRate.FindCurrency("Sales Header"."Posting Date", "Sales Header"."Currency Code", 1);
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
                    column(Total2_Number; Number)
                    {
                    }
                    column(SelltoCustNo_SalesHeader; "Sales Header"."Sell-to Customer No.")
                    {
                    }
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
                    column(Ship_to_AddressCaption; Ship_to_AddressCaptionLbl)
                    {
                    }
                    column(SelltoCustNo_SalesHeaderCaption; SellToCustomerNoLbl)
                    {
                    }

                    trigger OnPreDataItem()
                    begin
                        if not ShowShippingAddr then
                            CurrReport.Break();
                    end;
                }
                dataitem(PrepmtLoop; "Integer")
                {
                    DataItemTableView = sorting(Number) where(Number = filter(1 ..));
                    column(PrepmtLoop_Number; Number)
                    {
                    }
                    column(PrepmtLineAmount; PrepmtLineAmount)
                    {
                        AutoFormatExpression = "Sales Header"."Currency Code";
                        AutoFormatType = 1;
                    }
                    column(PrepmtInvBufDesc; TempPrepmtInvBuf.Description)
                    {
                    }
                    column(PrepmtInvBufGLAccNo; TempPrepmtInvBuf."G/L Account No.")
                    {
                    }
                    column(TotalExclVATText_Control175; TotalExclVATText)
                    {
                    }
                    column(PrepmtVATAmtLineVATAmtTxt; TempPrepmtVATAmountLine.VATAmountText())
                    {
                    }
                    column(TotalInclVATText_Control177; TotalInclVATText)
                    {
                    }
                    column(PrepmtInvAmount; TempPrepmtInvBuf.Amount)
                    {
                        AutoFormatExpression = "Sales Header"."Currency Code";
                        AutoFormatType = 1;
                    }
                    column(PrepmtVATAmount; PrepmtVATAmount)
                    {
                        AutoFormatExpression = "Sales Header"."Currency Code";
                        AutoFormatType = 1;
                    }
                    column(PrepmtInvAmtInclVATAmt; TempPrepmtInvBuf.Amount + PrepmtVATAmount)
                    {
                        AutoFormatExpression = "Sales Header"."Currency Code";
                        AutoFormatType = 1;
                    }
                    column(VATAmountLine_VATAmountText_Control182; TempVATAmountLine.VATAmountText())
                    {
                    }
                    column(PrepmtTotalAmountInclVAT; PrepmtTotalAmountInclVAT)
                    {
                        AutoFormatExpression = "Sales Header"."Currency Code";
                        AutoFormatType = 1;
                    }
                    column(PrepmtVATBaseAmount; PrepmtVATBaseAmount)
                    {
                        AutoFormatExpression = "Sales Header"."Currency Code";
                        AutoFormatType = 1;
                    }
                    column(PrepmtLineAmount_Control166Caption; PrepmtLineAmount_Control166CaptionLbl)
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
                    column(Prepmt_PricesInclVAT_SalesHeader; "Sales Header"."Prices Including VAT")
                    {
                    }
                    dataitem(PrepmtDimLoop; "Integer")
                    {
                        DataItemTableView = sorting(Number) where(Number = filter(1 ..));
                        column(PrepmtDimLoop_Number; Number)
                        {
                        }
                        column(DimText_Control173; DimText)
                        {
                        }
                        column(Line_DimensionsCaption_Control174; Line_DimensionsCaption_Control174Lbl)
                        {
                        }

                        trigger OnAfterGetRecord()
                        begin
                            if Number = 1 then begin
                                if not TempPrepmtDimSetEntry.Find('-') then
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
                                      '%1 %2', TempPrepmtDimSetEntry."Dimension Code", TempPrepmtDimSetEntry."Dimension Value Code")
                                else
                                    DimText :=
                                      CopyStr(StrSubstNo(
                                        '%1, %2 %3', DimText,
                                        TempPrepmtDimSetEntry."Dimension Code", TempPrepmtDimSetEntry."Dimension Value Code"), 1, MaxStrLen(DimText));
                                if StrLen(DimText) > MaxStrLen(OldDimText) then begin
                                    DimText := OldDimText;
                                    Continue := true;
                                    exit;
                                end;
                            until TempPrepmtDimSetEntry.Next() = 0;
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
                            DimMgt.GetDimensionSet(TempPrepmtDimSetEntry, TempPrepmtInvBuf."Dimension Set ID");

                        if "Sales Header"."Prices Including VAT" then
                            PrepmtLineAmount := TempPrepmtInvBuf."Amount Incl. VAT"
                        else
                            PrepmtLineAmount := TempPrepmtInvBuf.Amount;
                    end;
                }
                dataitem(PrepmtVATCounter; "Integer")
                {
                    DataItemTableView = sorting(Number);
                    column(PrepmtVATCounter_Number; Number)
                    {
                    }
                    column(PrepmtVATAmtLineVATAmt; TempPrepmtVATAmountLine."VAT Amount")
                    {
                        AutoFormatExpression = "Sales Header"."Currency Code";
                        AutoFormatType = 1;
                    }
                    column(PrepmtVATAmtLineVATBase; TempPrepmtVATAmountLine."VAT Base")
                    {
                        AutoFormatExpression = "Sales Header"."Currency Code";
                        AutoFormatType = 1;
                    }
                    column(PrepmtVATAmtLineLineAmt; TempPrepmtVATAmountLine."Line Amount")
                    {
                        AutoFormatExpression = "Sales Header"."Currency Code";
                        AutoFormatType = 1;
                    }
                    column(PrepmtVATAmountLine__VAT___; TempPrepmtVATAmountLine."VAT %")
                    {
                        DecimalPlaces = 0 : 5;
                    }
                    column(PrepmtVATAmtLineVATIdent; TempPrepmtVATAmountLine."VAT Identifier")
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
                    column(PrepmtVATAmountLine__VAT_Base__Control208Caption; PrepmtVATAmountLine__VAT_Base__Control208CaptionLbl)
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
                    column(PrepmtTotal_Number; Number)
                    {
                    }
                    column(PrepmtPmtTermsDesc; PrepmtPaymentTerms.Description)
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
                    // FN TB 20.05.14 Funktionen zum Rundung berechnen und MwSt. Zeilen aufbauen in OnAfterGetRecord von Sales Header verschoben

                    if Number > 1 then
                        CopyText := CopyLbl;

                    NNC_TotalLCY := 0;
                    NNC_TotalExclVAT := 0;
                    NNC_VATAmt := 0;
                    NNC_TotalInclVAT := 0;
                    NNC_PmtDiscOnVAT := 0;
                    NNC_TotalInclVAT2 := 0;
                    NNC_VatAmt2 := 0;
                    NNC_TotalExclVAT2 := 0;
                    NNC_SalesLineLineAmt := 0;
                    NNC_SalesLineInvDiscAmt := 0;

                    TotalQty_G := 0;  //FN CLI 27.06.17
                end;

                trigger OnPostDataItem()
                begin
                    if Print then
                        SalesCountPrinted.Run("Sales Header");
                end;

                trigger OnPreDataItem()
                begin
                    NoOfLoops := Abs(NoOfCopies) + 1;
                    //CopyText := ''; beterna LS 06.06.2018
                    SetRange(Number, 1, NoOfLoops);
                end;
            }

            trigger OnAfterGetRecord()
            var
                TempPrepmtSalesLine: Record "Sales Line" temporary;
                TempSalesLine2: Record "Sales Line" temporary;
                Language_LC: Codeunit Language;
                SalesPost: Codeunit "Sales-Post";
            begin
                TestField(Status, Status::Released); //beterna LS 08.06.2018

                CurrReport.Language := Language_LC.GetLanguageIdOrDefault("Language Code");

                //beterna LS 15.06.2018...
                FormatAddressFields("Sales Header");
                FormatDocumentFields("Sales Header");

                //...beterna LS 15.06.2018 statt:
                // if RespCenter.Get("Responsibility Center") then begin
                //  FormatAddr.RespCenter(CompanyAddr,RespCenter);
                //  CompanyInfo."Phone No." := RespCenter."Phone No.";
                //  CompanyInfo."Fax No." := RespCenter."Fax No.";
                // end else
                //  FormatAddr.Company(CompanyAddr,CompanyInfo);

                DimSetEntry1.SetRange("Dimension Set ID", "Sales Header"."Dimension Set ID");

                //beterna LS 15.06.2018
                //beterna LS 11.06.2018...
                // Clear(SalesPurchPerson);
                // SalesPersonText := '';
                //
                // if ("Salesperson Code" <> '') and SalesPurchPerson.Get("Salesperson Code") then
                //  SalesPersonText := Text000;
                //...beterna LS 11.06.2018 statt:

                // if "Salesperson Code" = '' then begin
                //  Clear(SalesPurchPerson);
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

                //beterna LS 15.06.2018
                // if "VAT Registration No." = '' then
                //  VATNoText := ''
                // else
                //  //FN CLI 15.03.18 ...
                //  //statt:  VATNoText := FIELDCAPTION("VAT Registration No.");
                //  VATNoText := VatRegistrationNoLbl;
                //  //... FN CLI 15.03.18
                //
                // if "Currency Code" = '' then begin
                //  GLSetup.TestField("LCY Code");
                //  TotalText := StrSubstNo(Text001,GLSetup."LCY Code");
                //  TotalInclVATText := StrSubstNo(Text002,GLSetup."LCY Code");
                //  TotalExclVATText := StrSubstNo(Text006,GLSetup."LCY Code");
                //  CurrencyCode_G := GLSetup."LCY Code"; // FN TB 22.05.14
                // end else begin
                //  TotalText := StrSubstNo(Text001,"Currency Code");
                //  TotalInclVATText := StrSubstNo(Text002,"Currency Code");
                //  TotalExclVATText := StrSubstNo(Text006,"Currency Code");
                //  CurrencyCode_G := "Currency Code"; // FN TB 22.05.14
                // end;
                //
                // FormatAddr.SalesHeaderBillTo(CustAddr,"Sales Header");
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
                //beterna LS 11.06.2018...
                //  if "Shipment Method Code" = '' then
                //   ShipmentMethod.Init()
                //  else if ShipmentMethod.Get("Shipment Method Code") then
                //   ShipmentMethod.TranslateDescription(ShipmentMethod,"Language Code")
                //  else
                //   ShipmentMethod.Init();
                //...beterna LS 11.06.2018 statt:

                // if "Shipment Method Code" = '' then
                //  ShipmentMethod.Init()
                // else begin
                //  ShipmentMethod.Get("Shipment Method Code");
                //  ShipmentMethod.TranslateDescription(ShipmentMethod,"Language Code");
                // end;
                //
                // FormatAddr.SalesHeaderShipTo(ShipToAddr,CustAddr,"Sales Header"); //BEDAV HW 12.09.16 +CustAddr
                // ShowShippingAddr := "Sell-to Customer No." <> "Bill-to Customer No.";
                // for i := 1 to ArrayLen(ShipToAddr) do
                //  if ShipToAddr[i] <> CustAddr[i] then
                //    ShowShippingAddr := true;

                if Print then begin
                    if ArchiveDocument then
                        ArchiveManagement.StoreSalesDocument("Sales Header", LogInteraction);
                    if LogInteraction then begin
                        CalcFields("No. of Archived Versions");
                        if "Bill-to Contact No." <> '' then
                            SegManagement.LogDocument(
                              3, "No.", "Doc. No. Occurrence",
                              "No. of Archived Versions", Database::Contact, "Bill-to Contact No."
                              , "Salesperson Code", "Campaign No.", "Posting Description", "Opportunity No.")
                        else
                            SegManagement.LogDocument(
                              3, "No.", "Doc. No. Occurrence",
                              "No. of Archived Versions", Database::Customer, "Bill-to Customer No.",
                              "Salesperson Code", "Campaign No.", "Posting Description", "Opportunity No.");
                    end;
                end;

                //beterna LS 15.06.2018
                // FN TB 20.05.14 ...
                // if "External Document No." <> '' then
                //  ExternalDocumentNoCaption_G := ExtDocNoLbl
                // else
                //  Clear(ExternalDocumentNoCaption_G);

                // aus CopyLoop OnAfterGetRecord verschoben ...
                Clear(TempSalesLine);
                Clear(SalesPost);
                TempVATAmountLine.DeleteAll();
                TempSalesLine.DeleteAll();
                SalesPost.GetSalesLines("Sales Header", TempSalesLine, 0);
                TempSalesLine.CalcVATAmountLines(0, "Sales Header", TempSalesLine, TempVATAmountLine);
                TempSalesLine.UpdateVATOnLines(0, "Sales Header", TempSalesLine, TempVATAmountLine);
                VATAmount := TempVATAmountLine.GetTotalVATAmount();
                VATBaseAmount := TempVATAmountLine.GetTotalVATBase();
                VATDiscountAmount :=
                  TempVATAmountLine.GetTotalVATDiscount("Sales Header"."Currency Code", "Sales Header"."Prices Including VAT");
                TotalAmountInclVAT := TempVATAmountLine.GetTotalAmountInclVAT();

                TempPrepmtInvBuf.DeleteAll();
                SalesPostPrepmt.GetSalesLines("Sales Header", 0, TempPrepmtSalesLine);

                if (not TempPrepmtSalesLine.IsEmpty()) then begin
                    SalesPostPrepmt.GetSalesLinesToDeduct("Sales Header", TempSalesLine2);
                    if not TempSalesLine2.IsEmpty() then
                        SalesPostPrepmt.CalcVATAmountLines("Sales Header", TempSalesLine2, TempPrepmtVATAmountLineDeduct, 1);
                end;
                SalesPostPrepmt.CalcVATAmountLines("Sales Header", TempPrepmtSalesLine, TempPrepmtVATAmountLine, 0);
                if TempPrepmtVATAmountLine.FindSet() then
                    repeat
                        TempPrepmtVATAmountLineDeduct := TempPrepmtVATAmountLine;
                        if TempPrepmtVATAmountLineDeduct.Find() then begin
                            TempPrepmtVATAmountLine."VAT Base" := TempPrepmtVATAmountLine."VAT Base" - TempPrepmtVATAmountLineDeduct."VAT Base";
                            TempPrepmtVATAmountLine."VAT Amount" := TempPrepmtVATAmountLine."VAT Amount" - TempPrepmtVATAmountLineDeduct."VAT Amount";
                            TempPrepmtVATAmountLine."Amount Including VAT" := TempPrepmtVATAmountLine."Amount Including VAT" -
                              TempPrepmtVATAmountLineDeduct."Amount Including VAT";
                            TempPrepmtVATAmountLine."Line Amount" := TempPrepmtVATAmountLine."Line Amount" - TempPrepmtVATAmountLineDeduct."Line Amount";
                            TempPrepmtVATAmountLine."Inv. Disc. Base Amount" := TempPrepmtVATAmountLine."Inv. Disc. Base Amount" -
                              TempPrepmtVATAmountLineDeduct."Inv. Disc. Base Amount";
                            TempPrepmtVATAmountLine."Invoice Discount Amount" := TempPrepmtVATAmountLine."Invoice Discount Amount" -
                              TempPrepmtVATAmountLineDeduct."Invoice Discount Amount";
                            TempPrepmtVATAmountLine."Calculated VAT Amount" := TempPrepmtVATAmountLine."Calculated VAT Amount" -
                              TempPrepmtVATAmountLineDeduct."Calculated VAT Amount";
                            TempPrepmtVATAmountLine.Modify();
                        end;
                    until TempPrepmtVATAmountLine.Next() = 0;

                SalesPostPrepmt.UpdateVATOnLines("Sales Header", TempPrepmtSalesLine, TempPrepmtVATAmountLine, 0);
                SalesPostPrepmt.BuildInvLineBuffer("Sales Header", TempPrepmtSalesLine, 0, TempPrepmtInvBuf);
                PrepmtVATAmount := TempPrepmtVATAmountLine.GetTotalVATAmount();
                PrepmtVATBaseAmount := TempPrepmtVATAmountLine.GetTotalVATBase();
                PrepmtTotalAmountInclVAT := TempPrepmtVATAmountLine.GetTotalAmountInclVAT();
                // ... aus CopyLoop OnAfterGetRecord verschoben

                if PrintMatrix_G then begin
                    TempPrintMatrixContainer_GTT.Reset();
                    TempPrintMatrixContainer_GTT.DeleteAll();
                    TempPrintMatrixContainerEntry_GTT.Reset();
                    TempPrintMatrixContainerEntry_GTT.DeleteAll();
                    TempPrintMatrixContainer_GTT.FillPrintContainerFromT36("Sales Header"
                                                                            , TempPrintMatrixContainer_GTT
                                                                            , TempPrintMatrixContainerEntry_GTT
                                                                            , 0
                                                                            , PrintAllSizes_G
                                                                            , CompressSizes_G      //FN ROP 14.06.18
                                                                            , PrintReferenceSize_G //FN ROP 29.06.18
                                                                            );
                end;
                // ... FN TB 20.05.14

                //FN ROP 29.06.18...
                if Customer_GT.Get("Sales Header"."Sell-to Customer No.") then;
                // ...FN ROP 29.06.18
            end;

            trigger OnPreDataItem()
            begin
                Print := Print or not CurrReport.Preview();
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
                            if ShowInternalInfo then
                                PrintMatrix_G := false;
                        end;
                    }
                    field("Show Shipment Date"; ShowShipmentDate)
                    {
                        ApplicationArea = All;
                        Caption = 'Show Shipment Date';
                        ToolTip = 'Specifies the value of the Show Shipment Date field.';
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
                    field("Show Assembly Components"; DisplayAssemblyInfo)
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
                                CompressSizes_G := false; //FN ROP 21.06.18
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
                        ToolTip = 'Specifies whether to print reference size.';
                    }
                    field("Print Item Picture"; PrintItemPicture_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Print Item Picture';
                        ToolTip = 'Specifies whether to print the item picture.';
                    }
                    field("Print Cancelled"; PrintCancelledPos_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Print Cancelled Items';
                        ToolTip = 'Specifies whether to print cancelled items.';
                    }
                    field("Print Epost Layout"; UseEpostLayout_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Use E-Post Layout';
                        ToolTip = 'Specifies whether to print Epost layout.';
                    }
                    field("Print Company Logo"; PrintCompanyLogo_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Print Company Logo';
                        Visible = ShowPrintCompanyLogo_G;
                        ToolTip = 'Specifies whether to print the company logo.';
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

            //beterna LS 12.06.2018
            PrintCancelledPos_G := true;
        end;

        trigger OnOpenPage()
        begin
            ArchiveDocument := SalesSetup."Archive Orders";
            LogInteraction := SegManagement.FindInteractionTemplateCode(Enum::"Interaction Log Entry Document Type"::"Sales Ord. Cnfrmn.") <> '';

            LogInteractionEnable := LogInteraction;

            //beterna LS 11.06.2018
            if ShowInternalInfo then
                PrintMatrix_G := false;

            PrintReferenceSize_G := true;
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
        // FN TB 23.05.14 ...
        FashionSetup_GT.Get();

        ShowPrintCompanyLogo_G := not (SalesSetup."Logo Position on Documents" = SalesSetup."Logo Position on Documents"::"No Logo");
        if not ShowPrintCompanyLogo_G then
            PrintCompanyLogo_G := false;
        // ... FN TB 23.05.14
    end;

    trigger OnPreReport()
    begin
        //beterna LS 15.06.2018...
        if PrintCompanyLogo_G then
            FashionLayoutMgt_GC.SetLogoPosition(SalesSetup."Logo Position on Documents",
                                                CompanyInfo3, CompanyInfo1, CompanyInfo2);
        //...beterna LS 15.06.2018 statt:
        // FN TB 20.05.14 ... aus OnInitReport verschoben
        // if PrintCompanyLogo_G then
        //  case SalesSetup."Logo Position on Documents" of
        //    SalesSetup."Logo Position on Documents"::"No Logo":;
        //    SalesSetup."Logo Position on Documents"::Left:
        //      BEGIN
        //        CompanyInfo.CalcFields(Picture);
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
        // ... FN TB 20.05.14

        CurrReportNo := Report::"BET FN Sales Order Cnfrmn FN";
    end;

    var
        AsmHeader: Record "Assembly Header";
        AsmLine: Record "Assembly Line";
        FashionSetup_GT: Record "BET FN Fashion Setup";
        TempPrintMatrixContainerEntry_GTT: Record "BET FN Print Matrix Cntr Ent" temporary;
        TempPrintMatrixContainer_GTT: Record "BET FN Print Matrix Container" temporary;
        TempTenantMediaFooter_GTT: Record "Tenant Media" temporary;
        CompanyInfo: Record "Company Information";
        CompanyInfo1: Record "Company Information";
        CompanyInfo2: Record "Company Information";
        CompanyInfo3: Record "Company Information";
        CurrExchRate: Record "Currency Exchange Rate";
        Customer_GT: Record Customer;
        DimSetEntry1: Record "Dimension Set Entry";
        DimSetEntry2: Record "Dimension Set Entry";
        TempPrepmtDimSetEntry: Record "Dimension Set Entry" temporary;
        GLSetup: Record "General Ledger Setup";
        Item_GT: Record Item;
        PaymentTerms: Record "Payment Terms";
        PrepmtPaymentTerms: Record "Payment Terms";
        TempPrepmtInvBuf: Record "Prepayment Inv. Line Buffer" temporary;
        RespCenter: Record "Responsibility Center";
        SalesSetup: Record "Sales & Receivables Setup";
        TempSalesLine: Record "Sales Line" temporary;
        SalesPurchPerson: Record "Salesperson/Purchaser";
        ShipmentMethod: Record "Shipment Method";
        TempTenantMedia_GTT: Record "Tenant Media" temporary;
        TempPrepmtVATAmountLine: Record "VAT Amount Line" temporary;
        TempPrepmtVATAmountLineDeduct: Record "VAT Amount Line" temporary;
        TempVATAmountLine: Record "VAT Amount Line" temporary;
        ArchiveManagement: Codeunit ArchiveManagement;
        FashionLayoutMgt_GC: Codeunit "BET FN Fashion Layout Mgt";
        MatrixMgt_GC: Codeunit "BET FN Matrix Mgt";
        DimMgt: Codeunit DimensionManagement;
        FormatAddr: Codeunit "Format Address";
        FormatDocument: Codeunit "Format Document";
        SalesPostPrepmt: Codeunit "Sales-Post Prepayments";
        SalesCountPrinted: Codeunit "Sales-Printed";
        SegManagement: Codeunit SegManagement;
        TempBlob_GC: Codeunit "Temp Blob";
        ArchiveDocument: Boolean;
        ArchiveDocumentEnable: Boolean;
        AsmInfoExistsForLine: Boolean;
        CompressSizes_G: Boolean;
        Continue: Boolean;
        DisplayAssemblyInfo: Boolean;
        FirstComment_G: Boolean;
        LogInteraction: Boolean;
        LogInteractionEnable: Boolean;
        MoreLines: Boolean;
        Print: Boolean;
        PrintAllSizes_G: Boolean;
        PrintCancelledPos_G: Boolean;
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
        ShowPrintCompanyLogo_G: Boolean;
        ShowShipmentDate: Boolean;
        ShowShippingAddr: Boolean;
        UseEpostLayout_G: Boolean;
        UseFooterPicture: Boolean;
        CurrencyCode_G: Code[10];
        ReportNo_G: Code[20];
        NNC_PmtDiscOnVAT: Decimal;
        NNC_SalesLineInvDiscAmt: Decimal;
        NNC_SalesLineLineAmt: Decimal;
        NNC_TotalExclVAT: Decimal;
        NNC_TotalExclVAT2: Decimal;
        NNC_TotalInclVAT: Decimal;
        NNC_TotalInclVAT2: Decimal;
        NNC_TotalLCY: Decimal;
        NNC_VATAmt: Decimal;
        NNC_VatAmt2: Decimal;
        PrepmtLineAmount: Decimal;
        PrepmtTotalAmountInclVAT: Decimal;
        PrepmtVATAmount: Decimal;
        PrepmtVATBaseAmount: Decimal;
        TotalAmountInclVAT: Decimal;
        TotalQty_G: Decimal;
        VALVATAmountLCY: Decimal;
        VALVATBaseLCY: Decimal;
        VATAmount: Decimal;
        VATBaseAmount: Decimal;
        VATDiscountAmount: Decimal;
        AdvTextSectionTypeIntSalesHeader: Integer;
        AdvTextSectionTypeSalesLine: Integer;
        AdvTextSectionTypeSalesLineMatrix: Integer;
        CancelledPosNo_G: Integer;
        CurrReportNo: Integer;
        NoOfCopies: Integer;
        NoOfLoops: Integer;
        AmountCaptionLbl: Label 'Amount';
        AmountLbl: Label 'Amount';
        BillToCustomerNoLbl: Label 'Bill-to Customer No.';
        CancelItemDescriptionCaptionLbl: Label 'Description';
        CancelledHeaderTextCaptionLbl: Label 'Cancelled Items';
        CancelledPosNoCaptionLbl: Label 'No.';
        CancelQtyTotalCaptionLbl: Label 'Total Cancel Quantity';
        CancelReasonCaptionLbl: Label 'Cancel Reason';
        ColourLbl: Label 'Colour';
        CompanyInfo__Bank_Account_No__CaptionLbl: Label 'Account No.';
        CompanyInfo__Bank_Name_CaptionLbl: Label 'Bank';
        CompanyInfo__Fax_No__CaptionLbl: Label 'Fax No.';
        CompanyInfo__Giro_No__CaptionLbl: Label 'Giro No.';
        CompanyInfo__Phone_No__CaptionLbl: Label 'Phone No.';
        CompanyInfo__VAT_Registration_No__CaptionLbl: Label 'VAT Reg. No.';
        CompanyInfo_Email_CaptionLbl: Label 'E-Mail';
        CopyLbl: Label 'COPY';
        DescriptionLbl: Label 'Description';
        DiscountPercentageLbl: Label 'Disc. %';
        DocumenDateLbl: Label 'Document Date';
        ExchangeRateLbl: Label 'Exchange rate: %1/%2', Comment = '%1 %2';
        ExtDocNoLbl: Label 'Ext. Doc. No.';
        Header_DimensionsCaptionLbl: Label 'Header Dimensions';
        ItemReferenceNoLbl: Label 'Item Reference No.';
        Line_DimensionsCaption_Control174Lbl: Label 'Line Dimensions';
        Line_DimensionsCaptionLbl: Label 'Line Dimensions';
        LocalCurrencyLbl: Label 'Local Currency';
        LocationLbl: Label 'Loc';
        NoLbl: Label 'No.';
        OrderConfirmLbl: Label 'Order Confirmation %1', Comment = '%1';
        PageCaptionCapLbl: Label 'Page %1 of %2', Comment = '%1 %2';
        PaymentTerms_DescriptionCaptionLbl: Label 'Payment Terms';
        Prepayment_SpecificationCaptionLbl: Label 'Prepayment Specification';
        Prepayment_VAT_Amount_SpecificationCaptionLbl: Label 'Prepayment VAT Amount Specification';
        PrepmtInvBuf__G_L_Account_No__CaptionLbl: Label 'G/L Account No.';
        PrepmtInvBuf_DescriptionCaptionLbl: Label 'Description';
        PrepmtLineAmount_Control166CaptionLbl: Label 'Amount';
        PrepmtPaymentTerms_DescriptionCaptionLbl: Label 'Prepmt. Payment Terms';
        PrepmtVATAmountLine__Line_Amount__Control196CaptionLbl: Label 'Line Amount';
        PrepmtVATAmountLine__VAT____Control197CaptionLbl: Label 'VAT %';
        PrepmtVATAmountLine__VAT_Amount__Control194CaptionLbl: Label 'VAT Amount';
        PrepmtVATAmountLine__VAT_Base__Control195CaptionLbl: Label 'VAT Base';
        PrepmtVATAmountLine__VAT_Base__Control208CaptionLbl: Label 'Total';
        PrepmtVATAmountLine__VAT_Identifier_CaptionLbl: Label 'VAT Identifier';
        QtyLbl: Label 'Qty';
        QuantityLbl: Label 'Quantity';
        Sales_Line___Line_Discount___CaptionLbl: Label 'Disc. %';
        SalesLine__Inv__Discount_Amount_CaptionLbl: Label 'Inv. Discount Amount';
        SalesPurchPersonCodeLbl: Label 'Salesperson';
        SalesPurchPersonEMailLbl: Label 'Email';
        SalesPurchPersonPhoneNoLbl: Label 'Phone No.';
        SellToCustomerNoLbl: Label 'Sell-to Customer No.';
        Ship_to_AddressCaptionLbl: Label 'Ship-to Address';
        ShipDateLbl: Label 'Ship. Date';
        ShipmentDateLbl: Label 'Shpt. Date';
        ShipmentMethod_DescriptionCaptionLbl: Label 'Shipment Method';
        SizeLbl: Label 'Size';
        SrLbl: Label 'SR';
        SubtotalCaptionLbl: Label 'Subtotal';
        TotalLbl: Label 'Total';
        TotalQuantityLbl: Label 'Total Quantity';
        Unit_PriceCaptionLbl: Label 'Price';
        UnitOfMeasureLbl: Label 'Unit of Measure';
        UomLbl: Label 'UOM';
        VALVATAmountLCY_Control149CaptionLbl: Label 'VAT Amount';
        VALVATBaseLCY_Control150CaptionLbl: Label 'VAT Base';
        VALVATBaseLCY_Control160CaptionLbl: Label 'Total';
        VAT_Amount_SpecificationCaptionLbl: Label 'VAT Amount Specification';
        VATAmountLine__Inv__Disc__Base_Amount__Control73CaptionLbl: Label 'Inv. Disc. Base Amount';
        VATAmountLine__Invoice_Discount_Amount__Control74CaptionLbl: Label 'Invoice Discount Amount';
        VATAmountLine__Line_Amount__Control72CaptionLbl: Label 'Line Amount';
        VATAmountLine__VAT____Control151CaptionLbl: Label 'VAT %';
        VATAmountLine__VAT___CaptionLbl: Label 'VAT %';
        VATAmountLine__VAT_Amount__Control107CaptionLbl: Label 'VAT Amount';
        VATAmountLine__VAT_Base__Control106CaptionLbl: Label 'VAT Base';
        VATAmountLine__VAT_Base__Control114CaptionLbl: Label 'Total';
        VATAmountLine__VAT_Identifier__Control152CaptionLbl: Label 'VAT Identifier';
        VATAmountLine__VAT_Identifier_CaptionLbl: Label 'VAT Identifier';
        VatAmountSpecLbl: Label 'VAT Amount Specification in ';
        VATDiscountAmountCaptionLbl: Label 'Payment Discount on VAT';
        VatRegistrationNoLbl: Label 'VAT Registration No.';
        YourReferenceLbl: Label 'Your Reference';
        CopyText: Text[30];
        SalesPersonText: Text[30];
        SalesPurchPersonPhoneNo: Text[30];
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
        ReferenceText: Text[80];
        SalesPurchPersonEMail: Text[80];
        VALSpecLCYHeader: Text[80];
        VATNoText: Text[80];
        DimText: Text[120];

    /// <summary>
    /// InitializeRequest.
    /// </summary>
    /// <param name="NoOfCopiesFrom">Integer.</param>
    /// <param name="ShowInternalInfoFrom">Boolean.</param>
    /// <param name="ArchiveDocumentFrom">Boolean.</param>
    /// <param name="LogInteractionFrom">Boolean.</param>
    /// <param name="PrintFrom">Boolean.</param>
    /// <param name="DisplayAsmInfo">Boolean.</param>
    procedure InitializeRequest(NoOfCopiesFrom: Integer; ShowInternalInfoFrom: Boolean; ArchiveDocumentFrom: Boolean; LogInteractionFrom: Boolean; PrintFrom: Boolean; DisplayAsmInfo: Boolean)
    begin
        NoOfCopies := NoOfCopiesFrom;
        ShowInternalInfo := ShowInternalInfoFrom;
        ArchiveDocument := ArchiveDocumentFrom;
        LogInteraction := LogInteractionFrom;
        Print := PrintFrom;
        DisplayAssemblyInfo := DisplayAsmInfo;
    end;

    local procedure FormatAddressFields(var SalesHeader: Record "Sales Header")
    begin
        FormatAddr.GetCompanyAddr(SalesHeader."Responsibility Center", RespCenter, CompanyInfo, CompanyAddr);
        FormatAddr.SalesHeaderBillTo(CustAddr, SalesHeader);
        ShowShippingAddr := FormatAddr.SalesHeaderShipTo(ShipToAddr, CustAddr, SalesHeader);

        //beterna LS 11.06.2018...
        if UseEpostLayout_G then
            CompressArray(CustAddr);
        //...beterna LS 11.06.2018
    end;

    local procedure FormatDocumentFields(SalesHeader: Record "Sales Header")
    var
        BETFNDocumentFooterSetup: Record "BET FN Document Footer Setup";
        CurrSalesPersText: Text[50];
    begin
        FashionLayoutMgt_GC.SetTotalLabels(SalesHeader."Currency Code", TotalText, TotalInclVATText, TotalExclVATText, CurrencyCode_G);
        FashionLayoutMgt_GC.SetSalesPerson(SalesPurchPerson, SalesHeader."Salesperson Code", CurrSalesPersText);
        SalesPersonText := CopyStr(CurrSalesPersText, 1, maxstrlen(SalesPersonText));

        GetSalesPersonData(SalesPurchPerson);
        FormatDocument.SetPaymentTerms(PaymentTerms, SalesHeader."Payment Terms Code", SalesHeader."Language Code");
        FormatDocument.SetPaymentTerms(PrepmtPaymentTerms, SalesHeader."Prepmt. Payment Terms Code", SalesHeader."Language Code");
        FormatDocument.SetShipmentMethod(ShipmentMethod, SalesHeader."Shipment Method Code", SalesHeader."Language Code");

        FashionLayoutMgt_GC.GetDocumentFooterAsArrayOrPicture(CurrReportNo, SalesHeader."Language Code", SalesHeader."Sell-to Country/Region Code", FooterArray_G, TempTenantMediaFooter_GTT);

        VATNoText := FormatDocument.SetText(SalesHeader."VAT Registration No." <> '', VatRegistrationNoLbl);
        ReferenceText := FormatDocument.SetText(SalesHeader."Your Reference" <> '', YourReferenceLbl);
        ExternalDocumentNoCaption_G := CopyStr(FormatDocument.SetText(SalesHeader."External Document No." <> '', ExtDocNoLbl), 1, MaxStrLen(ExternalDocumentNoCaption_G));
        CopyText := CopyStr(FormatDocument.SetText(SalesHeader."No. Printed" <> 0, CopyLbl), 1, MaxStrLen(CopyText));

        if FashionLayoutMgt_GC.GetDocumentFooterSetup(CurrReportNo, SalesHeader."Language Code", SalesHeader."Sell-to Country/Region Code", BETFNDocumentFooterSetup) then
            UseFooterPicture := BETFNDocumentFooterSetup.Type = BETFNDocumentFooterSetup.Type::Picture;
    end;

    local procedure GetSalesPersonData(Salesperson: Record "Salesperson/Purchaser")
    begin
        SalesPurchPersonPhoneNo := '';
        SalesPurchPersonEMail := '';

        SalesPurchPersonPhoneNo := Salesperson."Phone No.";
        SalesPurchPersonEMail := Salesperson."E-Mail";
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

