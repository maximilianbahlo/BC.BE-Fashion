/// <summary>
/// [fn-reports]
/// Modules: 
/// </summary>
report 5079405 "BET FN Purchase Invoice FN"
{
    // <changelog>
    //   <add id="DACH0001" dev="MNOMMENS" date="2004-08-01" area="REGNO"  request="DACH-START-40"
    //     releaseversion="DACH4.00">Registration No. on S/P Docs; ""Purch. Inv. Header"."Registration No.""-control
    //     added; several other controls moved</add>
    //   <change id="DACH0002" dev="AUGMENTUM" date="2008-04-23" area="REGNO" feature="NAVCORS2447"
    //     baseversion="DACH4.00" releaseversion="DACH6.00">Localized - Report Transformation</change>
    // </changelog>
    // FN SF 17.04.15 Artikelnr2. schaltbar
    // FN DP 17.12.15 Layoutanpassungen

    ApplicationArea = All;
    UsageCategory = Lists;
    DefaultLayout = RDLC;
    RDLCLayout = 'layout/PurchaseInvoiceFN.rdlc';

    Caption = 'Purchase - Invoice';
    PreviewMode = PrintLayout;

    dataset
    {
        dataitem("Purch. Inv. Header"; "Purch. Inv. Header")
        {
            DataItemTableView = SORTING("No.");
            RequestFilterFields = "No.", "Buy-from Vendor No.", "No. Printed";
            RequestFilterHeading = 'Posted Purchase Invoice';
            column(Purch__Inv__Header_No_; "No.")
            {
            }
            dataitem(CopyLoop; "Integer")
            {
                DataItemTableView = SORTING(Number);
                dataitem(PageLoop; "Integer")
                {
                    DataItemTableView = SORTING(Number) WHERE(Number = CONST(1));
                    column(STRSUBSTNO_DocumentCaption_CopyText_; StrSubstNo(DocumentCaption(), CopyText_G))
                    {
                    }
                    column(VendAddr_1_; VendAddr_G[1])
                    {
                    }
                    column(CompanyAddr_1_; CompanyAddr_G[1])
                    {
                    }
                    column(VendAddr_2_; VendAddr_G[2])
                    {
                    }
                    column(CompanyAddr_2_; CompanyAddr_G[2])
                    {
                    }
                    column(VendAddr_3_; VendAddr_G[3])
                    {
                    }
                    column(CompanyAddr_3_; CompanyAddr_G[3])
                    {
                    }
                    column(VendAddr_4_; VendAddr_G[4])
                    {
                    }
                    column(CompanyAddr_4_; CompanyAddr_G[4])
                    {
                    }
                    column(VendAddr_5_; VendAddr_G[5])
                    {
                    }
                    column(CompanyInfo__Phone_No__; CompanyInfo_GT."Phone No.")
                    {
                    }
                    column(VendAddr_6_; VendAddr_G[6])
                    {
                    }
                    column(CompanyInfo__Fax_No__; CompanyInfo_GT."Fax No.")
                    {
                    }
                    column(CompanyInfo__VAT_Registration_No__; CompanyInfo_GT."VAT Registration No.")
                    {
                    }
                    column(CompanyInfo__Giro_No__; CompanyInfo_GT."Giro No.")
                    {
                    }
                    column(CompanyInfo__Bank_Name_; CompanyInfo_GT."Bank Name")
                    {
                    }
                    column(CompanyInfo__Bank_Account_No__; CompanyInfo_GT."Bank Account No.")
                    {
                    }
                    column(Purch__Inv__Header___Pay_to_Vendor_No__; "Purch. Inv. Header"."Pay-to Vendor No.")
                    {
                    }
                    column(FORMAT__Purch__Inv__Header___Document_Date__0_4_; Format("Purch. Inv. Header"."Document Date", 0, 4))
                    {
                    }
                    column(VATNoText; VATNoText_G)
                    {
                    }
                    column(Purch__Inv__Header___VAT_Registration_No__; "Purch. Inv. Header"."VAT Registration No.")
                    {
                    }
                    column(Purch__Inv__Header___Due_Date_; Format("Purch. Inv. Header"."Due Date"))
                    {
                    }
                    column(PurchaserText; PurchaserText_G)
                    {
                    }
                    column(SalesPurchPerson_Name; SalesPurchPerson_GT.Name)
                    {
                    }
                    column(Purch__Inv__Header___No__; "Purch. Inv. Header"."No.")
                    {
                    }
                    column(ReferenceText; ReferenceText_G)
                    {
                    }
                    column(Purch__Inv__Header___Your_Reference_; "Purch. Inv. Header"."Your Reference")
                    {
                    }
                    column(OrderNoText; OrderNoText_G)
                    {
                    }
                    column(Purch__Inv__Header___Order_No__; "Purch. Inv. Header"."Order No.")
                    {
                    }
                    column(VendAddr_7_; VendAddr_G[7])
                    {
                    }
                    column(VendAddr_8_; VendAddr_G[8])
                    {
                    }
                    column(CompanyAddr_5_; CompanyAddr_G[5])
                    {
                    }
                    column(CompanyAddr_6_; CompanyAddr_G[6])
                    {
                    }
                    column(Purch__Inv__Header___Posting_Date_; Format("Purch. Inv. Header"."Posting Date"))
                    {
                    }
                    column(Purch__Inv__Header___Prices_Including_VAT_; "Purch. Inv. Header"."Prices Including VAT")
                    {
                    }
                    column(OutputNo; OutputNo_G)
                    {
                    }
                    column(ShowInternalInfo; ShowInternalInfo_G)
                    {
                    }
                    column(Purch__Inv__Header___VAT_Base_Discount___; "Purch. Inv. Header"."VAT Base Discount %")
                    {
                    }
                    column(PricesInclVATtxt; PricesInclVATtxt_G)
                    {
                    }
                    column(RegNoText; RegNoText_G)
                    {
                    }
                    column(Purch__Inv__Header___Registration_No__; "Purch. Inv. Header"."Registration No.")
                    {
                    }
                    column(PageLoop_Number; Number)
                    {
                    }
                    column(CompanyInfo__Phone_No__Caption; PhoneNoLbl)
                    {
                    }
                    column(CompanyInfo__Fax_No__Caption; FaxNoLbl)
                    {
                    }
                    column(CompanyInfo__VAT_Registration_No__Caption; VatRegNoLbl)
                    {
                    }
                    column(CompanyInfo__Giro_No__Caption; GiroNoLbl)
                    {
                    }
                    column(CompanyInfo__Bank_Name_Caption; BankLbl)
                    {
                    }
                    column(CompanyInfo__Bank_Account_No__Caption; AccountNoLbl)
                    {
                    }
                    column(Purch__Inv__Header___Pay_to_Vendor_No__Caption; "Purch. Inv. Header".FieldCaption("Pay-to Vendor No."))
                    {
                    }
                    column(Purch__Inv__Header___Due_Date_Caption; DueDateLbl)
                    {
                    }
                    column(Invoice_No_Caption; InvoiceNoLbl)
                    {
                    }
                    column(Purch__Inv__Header___Posting_Date_Caption; PostingDateLbl)
                    {
                    }
                    column(Purch__Inv__Header___Prices_Including_VAT_Caption; "Purch. Inv. Header".FieldCaption("Prices Including VAT"))
                    {
                    }
                    column(PageCaption; PageLbl)
                    {
                    }
                    dataitem(DimensionLoop1; "Integer")
                    {
                        DataItemLinkReference = "Purch. Inv. Header";
                        DataItemTableView = SORTING(Number) WHERE(Number = FILTER(1 ..));
                        column(DimText; DimText_G)
                        {
                        }
                        column(DimText_Control77; DimText_G)
                        {
                        }
                        column(DimensionLoop1_Number; Number)
                        {
                        }
                        column(Header_DimensionsCaption; HeaderDimLbl)
                        {
                        }

                        trigger OnAfterGetRecord()
                        begin
                            if Number = 1 then begin
                                if not DimSetEntry1_GT.FindSet() then
                                    CurrReport.Break();
                            end else
                                if not Continue_G then
                                    CurrReport.Break();

                            Clear(DimText_G);
                            Continue_G := false;
                            repeat
                                OldDimText_G := DimText_G;
                                if DimText_G = '' then
                                    DimText_G := StrSubstNo('%1 %2', DimSetEntry1_GT."Dimension Code", DimSetEntry1_GT."Dimension Value Code")
                                else
                                    DimText_G :=
                                      StrSubstNo(
                                        '%1, %2 %3', DimText_G,
                                        DimSetEntry1_GT."Dimension Code", DimSetEntry1_GT."Dimension Value Code");
                                if StrLen(DimText_G) > MaxStrLen(OldDimText_G) then begin
                                    DimText_G := OldDimText_G;
                                    Continue_G := true;
                                    exit;
                                end;
                            until DimSetEntry1_GT.Next() = 0;
                        end;

                        trigger OnPreDataItem()
                        begin
                            if not ShowInternalInfo_G then
                                CurrReport.Break();
                        end;
                    }
                    dataitem("Purch. Inv. Line"; "Purch. Inv. Line")
                    {
                        DataItemLink = "Document No." = FIELD("No.");
                        DataItemLinkReference = "Purch. Inv. Header";
                        DataItemTableView = SORTING("Document No.", "Line No.");
                        column(Purch__Inv__Line__Line_Amount_; "Line Amount")
                        {
                            AutoFormatExpression = "Purch. Inv. Line".GetCurrencyCode();
                            AutoFormatType = 1;
                        }
                        column(Purch__Inv__Line_Description; Description)
                        {
                        }
                        column(Purch__Inv__Line__No__; "No.")
                        {
                        }
                        column(Purch__Inv__Line_Description_Control65; Description)
                        {
                        }
                        column(Purch__Inv__Line_Quantity; Quantity)
                        {
                        }
                        column(Purch__Inv__Line__Unit_of_Measure_; "Unit of Measure")
                        {
                        }
                        column(Purch__Inv__Line__Direct_Unit_Cost_; "Direct Unit Cost")
                        {
                            AutoFormatExpression = "Purch. Inv. Line".GetCurrencyCode();
                            AutoFormatType = 2;
                        }
                        column(Purch__Inv__Line__Line_Discount___; "Line Discount %")
                        {
                        }
                        column(Purch__Inv__Line__Line_Amount__Control70; "Line Amount")
                        {
                            AutoFormatExpression = "Purch. Inv. Line".GetCurrencyCode();
                            AutoFormatType = 1;
                        }
                        column(Purch__Inv__Line__Allow_Invoice_Disc__; "Allow Invoice Disc.")
                        {
                        }
                        column(Purch__Inv__Line__VAT_Identifier_; "VAT Identifier")
                        {
                        }
                        column(Purch__Inv__Line__Purch__Inv__Line___Line_No__; "Purch. Inv. Line"."Line No.")
                        {
                        }
                        column(AllowVATDisctxt; AllowVATDisctxt_G)
                        {
                        }
                        column(PurchInLineTypeNo; PurchInLineTypeNo_G)
                        {
                        }
                        column(VATAmountText; VATAmountText_G)
                        {
                        }
                        column(Purch__Inv__Line__Line_Amount__Control79; "Line Amount")
                        {
                            AutoFormatExpression = "Purch. Inv. Line".GetCurrencyCode();
                            AutoFormatType = 1;
                        }
                        column(Inv__Discount_Amount_; -"Inv. Discount Amount")
                        {
                            AutoFormatExpression = "Purch. Inv. Line".GetCurrencyCode();
                            AutoFormatType = 1;
                        }
                        column(Purch__Inv__Line__Line_Amount__Control63; "Line Amount")
                        {
                            AutoFormatExpression = "Purch. Inv. Header"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(TotalText; TotalText_G)
                        {
                        }
                        column(Purch__Inv__Line_Amount; Amount)
                        {
                            AutoFormatExpression = "Purch. Inv. Line".GetCurrencyCode();
                            AutoFormatType = 1;
                        }
                        column(TotalInclVATText; TotalInclVATText_G)
                        {
                        }
                        column(Purch__Inv__Line__Amount_Including_VAT_; "Amount Including VAT")
                        {
                            AutoFormatExpression = "Purch. Inv. Line".GetCurrencyCode();
                            AutoFormatType = 1;
                        }
                        column(Amount_Including_VAT____Amount; "Amount Including VAT" - Amount)
                        {
                            AutoFormatExpression = "Purch. Inv. Line".GetCurrencyCode();
                            AutoFormatType = 1;
                        }
                        column(VATAmountLine_VATAmountText; TempVATAmountLine_GTT.VATAmountText())
                        {
                        }
                        column(Purch__Inv__Line_Amount_Control139; Amount)
                        {
                            AutoFormatExpression = "Purch. Inv. Line".GetCurrencyCode();
                            AutoFormatType = 1;
                        }
                        column(TotalExclVATText; TotalExclVATText_G)
                        {
                        }
                        column(Line_Amount_____Inv__Discount_Amount_____Amount_Including_VAT__; -("Line Amount" - "Inv. Discount Amount" - "Amount Including VAT"))
                        {
                            AutoFormatExpression = "Purch. Inv. Header"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(Purch__Inv__Line_Amount_Control83; Amount)
                        {
                            AutoFormatExpression = "Purch. Inv. Line".GetCurrencyCode();
                            AutoFormatType = 1;
                        }
                        column(Amount_Including_VAT____Amount_Control85; "Amount Including VAT" - Amount)
                        {
                            AutoFormatExpression = "Purch. Inv. Line".GetCurrencyCode();
                            AutoFormatType = 1;
                        }
                        column(Purch__Inv__Line__Amount_Including_VAT__Control87; "Amount Including VAT")
                        {
                            AutoFormatExpression = "Purch. Inv. Line".GetCurrencyCode();
                            AutoFormatType = 1;
                        }
                        column(VATAmountLine_VATAmountText_Control72; TempVATAmountLine_GTT.VATAmountText())
                        {
                        }
                        column(TotalExclVATText_Control73; TotalExclVATText_G)
                        {
                        }
                        column(TotalInclVATText_Control74; TotalInclVATText_G)
                        {
                        }
                        column(Purch__Inv__Line_Document_No_; "Document No.")
                        {
                        }
                        column(TotalSubTotal; TotalSubTotal_G)
                        {
                            AutoFormatExpression = "Purch. Inv. Header"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(TotalInvoiceDiscountAmount; TotalInvoiceDiscountAmount_G)
                        {
                            AutoFormatExpression = "Purch. Inv. Header"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(TotalAmount; TotalAmount_G)
                        {
                            AutoFormatExpression = "Purch. Inv. Header"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(TotalAmountInclVAT; TotalAmountInclVAT_G)
                        {
                            AutoFormatExpression = "Purch. Inv. Header"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(TotalAmountVAT; TotalAmountVAT_G)
                        {
                            AutoFormatExpression = "Purch. Inv. Header"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(TotalPaymentDiscountOnVAT; TotalPaymentDiscountOnVAT_G)
                        {
                            AutoFormatType = 1;
                        }
                        column(Purch__Inv__Line__No__Caption; FieldCaption("No."))
                        {
                        }
                        column(Purch__Inv__Line_Description_Control65Caption; FieldCaption(Description))
                        {
                        }
                        column(Purch__Inv__Line_QuantityCaption; FieldCaption(Quantity))
                        {
                        }
                        column(Purch__Inv__Line__Unit_of_Measure_Caption; FieldCaption("Unit of Measure"))
                        {
                        }
                        column(Direct_Unit_CostCaption; DirectUnitCostLbl)
                        {
                        }
                        column(Purch__Inv__Line__Line_Discount___Caption; DiscLbl)
                        {
                        }
                        column(AmountCaption; AmountLbl)
                        {
                        }
                        column(Purch__Inv__Line__Allow_Invoice_Disc__Caption; FieldCaption("Allow Invoice Disc."))
                        {
                        }
                        column(Purch__Inv__Line__VAT_Identifier_Caption; FieldCaption("VAT Identifier"))
                        {
                        }
                        column(ContinuedCaption; ContinuedLbl)
                        {
                        }
                        column(ContinuedCaption_Control78; ContinuedLbl)
                        {
                        }
                        column(Inv__Discount_Amount_Caption; InvDiscAmountLbl)
                        {
                        }
                        column(SubtotalCaption; SubtotalLbl)
                        {
                        }
                        column(Line_Amount_____Inv__Discount_Amount_____Amount_Including_VAT__Caption; PaymentDiscOnVatLbl)
                        {
                        }
                        dataitem(DimensionLoop2; "Integer")
                        {
                            DataItemTableView = SORTING(Number) WHERE(Number = FILTER(1 ..));
                            column(DimText_Control82; DimText_G)
                            {
                            }
                            column(DimensionLoop2_Number; Number)
                            {
                            }
                            column(Line_DimensionsCaption; LineDimLbl)
                            {
                            }

                            trigger OnAfterGetRecord()
                            begin
                                if Number = 1 then begin
                                    if not DimSetEntry2_GT.FindSet() then
                                        CurrReport.Break();
                                end else
                                    if not Continue_G then
                                        CurrReport.Break();

                                Clear(DimText_G);
                                Continue_G := false;
                                repeat
                                    OldDimText_G := DimText_G;
                                    if DimText_G = '' then
                                        DimText_G := StrSubstNo('%1 %2', DimSetEntry2_GT."Dimension Code", DimSetEntry2_GT."Dimension Value Code")
                                    else
                                        DimText_G :=
                                          StrSubstNo(
                                            '%1, %2 %3', DimText_G,
                                            DimSetEntry2_GT."Dimension Code", DimSetEntry2_GT."Dimension Value Code");
                                    if StrLen(DimText_G) > MaxStrLen(OldDimText_G) then begin
                                        DimText_G := OldDimText_G;
                                        Continue_G := true;
                                        exit;
                                    end;
                                until DimSetEntry2_GT.Next() = 0;
                            end;

                            trigger OnPreDataItem()
                            begin
                                if not ShowInternalInfo_G then
                                    CurrReport.Break();

                                DimSetEntry2_GT.SetRange("Dimension Set ID", "Purch. Inv. Line"."Dimension Set ID");
                            end;
                        }

                        trigger OnAfterGetRecord()
                        begin
                            if (Type = Type::"G/L Account") and (not ShowInternalInfo_G) then
                                "No." := '';

                            TempVATAmountLine_GTT.Init();
                            TempVATAmountLine_GTT."VAT Identifier" := "Purch. Inv. Line"."VAT Identifier";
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

                            AllowVATDisctxt_G := Format("Purch. Inv. Line"."Allow Invoice Disc.");
                            PurchInLineTypeNo_G := "Purch. Inv. Line".Type.AsInteger();

                            TotalSubTotal_G := TotalSubTotal_G + "Line Amount";
                            TotalInvoiceDiscountAmount_G := TotalInvoiceDiscountAmount_G - "Inv. Discount Amount";
                            TotalAmount_G := TotalAmount_G + Amount;
                            TotalAmountVAT_G := TotalAmountVAT_G + "Amount Including VAT" - Amount;
                            TotalAmountInclVAT_G := TotalAmountInclVAT_G + "Amount Including VAT";
                            TotalPaymentDiscountOnVAT_G := TotalPaymentDiscountOnVAT_G - ("Line Amount" - "Inv. Discount Amount" - "Amount Including VAT");

                            ReportItemNo_G := GetReportItemNo("Purch. Inv. Line"."No."); //BEDAV SF 17.04.15
                        end;

                        trigger OnPreDataItem()
                        var
                            PurchInvLine_LT: Record "Purch. Inv. Line";
                            VATIdentifier_L: Code[10];
                            VatTxt: Label '%1% VAT', Comment = '%1';
                            VatAmountTxt: Label 'VAT Amount';
                        begin
                            TempVATAmountLine_GTT.DeleteAll();
                            MoreLines_G := Find('+');
                            while MoreLines_G and (Description = '') and ("No." = '') and (Quantity = 0) and (Amount = 0) do
                                MoreLines_G := Next(-1) <> 0;
                            if not MoreLines_G then
                                CurrReport.Break();
                            SetRange("Line No.", 0, "Line No.");

                            // use rdlc instead
                            // CurrReport.CreateTotals("Line Amount", "Inv. Discount Amount", Amount, "Amount Including VAT");

                            PurchInvLine_LT.SetRange("Document No.", "Purch. Inv. Header"."No.");
                            PurchInvLine_LT.SetFilter(Type, '<>%1', 0);
                            VATAmountText_G := '';
                            if PurchInvLine_LT.Find('-') then begin
                                VATAmountText_G := StrSubstNo(VatTxt, PurchInvLine_LT."VAT %");
                                VATIdentifier_L := PurchInvLine_LT."VAT Identifier";
                                repeat
                                    if (PurchInvLine_LT."VAT Identifier" <> VATIdentifier_L) and (PurchInvLine_LT.Quantity <> 0) then
                                        VATAmountText_G := VatAmountTxt;
                                until PurchInvLine_LT.Next() = 0;
                            end;
                        end;
                    }
                    dataitem(VATCounter; "Integer")
                    {
                        DataItemTableView = SORTING(Number);
                        column(VATAmountLine__VAT_Base_; TempVATAmountLine_GTT."VAT Base")
                        {
                            AutoFormatExpression = "Purch. Inv. Header"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(VATAmountLine__VAT_Amount_; TempVATAmountLine_GTT."VAT Amount")
                        {
                            AutoFormatExpression = "Purch. Inv. Header"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(VATAmountLine__Line_Amount_; TempVATAmountLine_GTT."Line Amount")
                        {
                            AutoFormatExpression = "Purch. Inv. Header"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(VATAmountLine__Inv__Disc__Base_Amount_; TempVATAmountLine_GTT."Inv. Disc. Base Amount")
                        {
                            AutoFormatExpression = "Purch. Inv. Header"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(VATAmountLine__Invoice_Discount_Amount_; TempVATAmountLine_GTT."Invoice Discount Amount")
                        {
                            AutoFormatExpression = "Purch. Inv. Header"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(VATAmountLine__VAT___; TempVATAmountLine_GTT."VAT %")
                        {
                            DecimalPlaces = 0 : 5;
                        }
                        column(VATAmountLine__VAT_Base__Control101; TempVATAmountLine_GTT."VAT Base")
                        {
                            AutoFormatExpression = "Purch. Inv. Header"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(VATAmountLine__VAT_Amount__Control102; TempVATAmountLine_GTT."VAT Amount")
                        {
                            AutoFormatExpression = "Purch. Inv. Header"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(VATAmountLine__VAT_Identifier_; TempVATAmountLine_GTT."VAT Identifier")
                        {
                        }
                        column(VATAmountLine__Line_Amount__Control92; TempVATAmountLine_GTT."Line Amount")
                        {
                            AutoFormatExpression = "Purch. Inv. Header"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(VATAmountLine__Inv__Disc__Base_Amount__Control93; TempVATAmountLine_GTT."Inv. Disc. Base Amount")
                        {
                            AutoFormatExpression = "Purch. Inv. Header"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(VATAmountLine__Invoice_Discount_Amount__Control94; TempVATAmountLine_GTT."Invoice Discount Amount")
                        {
                            AutoFormatExpression = "Purch. Inv. Header"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(VATAmountLine__VAT_Base__Control105; TempVATAmountLine_GTT."VAT Base")
                        {
                            AutoFormatExpression = "Purch. Inv. Header"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(VATAmountLine__VAT_Amount__Control106; TempVATAmountLine_GTT."VAT Amount")
                        {
                            AutoFormatExpression = "Purch. Inv. Header"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(VATAmountLine__Line_Amount__Control133; TempVATAmountLine_GTT."Line Amount")
                        {
                            AutoFormatExpression = "Purch. Inv. Header"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(VATAmountLine__Inv__Disc__Base_Amount__Control134; TempVATAmountLine_GTT."Inv. Disc. Base Amount")
                        {
                            AutoFormatExpression = "Purch. Inv. Header"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(VATAmountLine__Invoice_Discount_Amount__Control135; TempVATAmountLine_GTT."Invoice Discount Amount")
                        {
                            AutoFormatExpression = "Purch. Inv. Header"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(VATAmountLine__VAT_Base__Control109; TempVATAmountLine_GTT."VAT Base")
                        {
                            AutoFormatExpression = "Purch. Inv. Header"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(VATAmountLine__VAT_Amount__Control110; TempVATAmountLine_GTT."VAT Amount")
                        {
                            AutoFormatExpression = "Purch. Inv. Header"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(VATAmountLine__Line_Amount__Control111; TempVATAmountLine_GTT."Line Amount")
                        {
                            AutoFormatExpression = "Purch. Inv. Header"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(VATAmountLine__Inv__Disc__Base_Amount__Control125; TempVATAmountLine_GTT."Inv. Disc. Base Amount")
                        {
                            AutoFormatExpression = "Purch. Inv. Header"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(VATAmountLine__Invoice_Discount_Amount__Control126; TempVATAmountLine_GTT."Invoice Discount Amount")
                        {
                            AutoFormatExpression = "Purch. Inv. Header"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(VATCounter_Number; Number)
                        {
                        }
                        column(VATAmountLine__VAT___Caption; VatLbl)
                        {
                        }
                        column(VATAmountLine__VAT_Base__Control101Caption; VatBaseLbl)
                        {
                        }
                        column(VATAmountLine__VAT_Amount__Control102Caption; VatAmountLbl)
                        {
                        }
                        column(VAT_Amount_SpecificationCaption; VatAmountSpecLbl)
                        {
                        }
                        column(VATAmountLine__Invoice_Discount_Amount__Control94Caption; InvDiscAmountLbl)
                        {
                        }
                        column(VATAmountLine__Inv__Disc__Base_Amount__Control93Caption; InvDiscBaseAmountLbl)
                        {
                        }
                        column(VATAmountLine__Line_Amount__Control92Caption; LineAmountLbl)
                        {
                        }
                        column(VATAmountLine__VAT_Identifier_Caption; VatIdentifierLbl)
                        {
                        }
                        column(VATAmountLine__VAT_Base_Caption; ContinuedLbl)
                        {
                        }
                        column(VATAmountLine__VAT_Base__Control105Caption; ContinuedLbl)
                        {
                        }
                        column(VATAmountLine__VAT_Base__Control109Caption; TotalLbl)
                        {
                        }

                        trigger OnAfterGetRecord()
                        begin
                            TempVATAmountLine_GTT.GetLine(Number);
                        end;

                        trigger OnPreDataItem()
                        begin
                            SetRange(Number, 1, TempVATAmountLine_GTT.Count());
                            // use rdlc instead
                            // CurrReport.CreateTotals(
                            //   VATAmountLine_GTT."Line Amount", VATAmountLine_GTT."Inv. Disc. Base Amount",
                            //   VATAmountLine_GTT."Invoice Discount Amount", VATAmountLine_GTT."VAT Base", VATAmountLine_GTT."VAT Amount");
                        end;
                    }
                    dataitem(VATCounterLCY; "Integer")
                    {
                        DataItemTableView = SORTING(Number);
                        column(VALExchRate; VALExchRate_G)
                        {
                        }
                        column(VALSpecLCYHeader; VALSpecLCYHeader_G)
                        {
                        }
                        column(VALVATAmountLCY; VALVATAmountLCY_G)
                        {
                            AutoFormatType = 1;
                        }
                        column(VALVATBaseLCY; VALVATBaseLCY_G)
                        {
                            AutoFormatType = 1;
                        }
                        column(VALVATAmountLCY_Control153; VALVATAmountLCY_G)
                        {
                            AutoFormatType = 1;
                        }
                        column(VALVATBaseLCY_Control154; VALVATBaseLCY_G)
                        {
                            AutoFormatType = 1;
                        }
                        column(VATAmountLine__VAT____Control155; TempVATAmountLine_GTT."VAT %")
                        {
                            DecimalPlaces = 0 : 5;
                        }
                        column(VATAmountLine__VAT_Identifier__Control156; TempVATAmountLine_GTT."VAT Identifier")
                        {
                        }
                        column(VALVATBaseLCY_Control157; VALVATBaseLCY_G)
                        {
                            AutoFormatType = 1;
                        }
                        column(VALVATAmountLCY_Control158; VALVATAmountLCY_G)
                        {
                            AutoFormatType = 1;
                        }
                        column(VALVATAmountLCY_Control160; VALVATAmountLCY_G)
                        {
                            AutoFormatType = 1;
                        }
                        column(VALVATBaseLCY_Control161; VALVATBaseLCY_G)
                        {
                            AutoFormatType = 1;
                        }
                        column(VATCounterLCY_Number; Number)
                        {
                        }
                        column(VALVATAmountLCY_Control153Caption; VatAmountLbl)
                        {
                        }
                        column(VALVATBaseLCY_Control154Caption; VatBaseLbl)
                        {
                        }
                        column(VATAmountLine__VAT____Control155Caption; VatLbl)
                        {
                        }
                        column(VATAmountLine__VAT_Identifier__Control156Caption; VatIdentifierLbl)
                        {
                        }
                        column(VALVATBaseLCYCaption; ContinuedLbl)
                        {
                        }
                        column(VALVATBaseLCY_Control157Caption; ContinuedLbl)
                        {
                        }
                        column(VALVATBaseLCY_Control161Caption; TotalLbl)
                        {
                        }

                        trigger OnAfterGetRecord()
                        begin
                            TempVATAmountLine_GTT.GetLine(Number);

                            VALVATBaseLCY_G := Round(TempVATAmountLine_GTT."VAT Base" / "Purch. Inv. Header"."Currency Factor");
                            VALVATAmountLCY_G := Round(TempVATAmountLine_GTT."VAT Amount" / "Purch. Inv. Header"."Currency Factor");
                        end;

                        trigger OnPreDataItem()
                        var
                            VatAmountSpecTxt: Label 'VAT Amount Specification in ';
                            LocalCurrencyTxt: Label 'Local Currency';
                            ExchangeRateTxt: Label 'Exchange rate: %1/%2', Comment = '%1 %2';
                        begin
                            if (not GLSetup_GT."Print VAT specification in LCY") or
                               ("Purch. Inv. Header"."Currency Code" = '')
                            then
                                CurrReport.Break();

                            SetRange(Number, 1, TempVATAmountLine_GTT.Count());
                            //  use rdlc instead
                            // CurrReport.CreateTotals(VALVATBaseLCY_G, VALVATAmountLCY_G);

                            if GLSetup_GT."LCY Code" = '' then
                                VALSpecLCYHeader_G := VatAmountSpecTxt + LocalCurrencyTxt
                            else
                                VALSpecLCYHeader_G := VatAmountSpecTxt + Format(GLSetup_GT."LCY Code");

                            CurrExchRate_GT.FindCurrency("Purch. Inv. Header"."Posting Date", "Purch. Inv. Header"."Currency Code", 1);
                            CalculatedExchRate_G := Round(1 / "Purch. Inv. Header"."Currency Factor" * CurrExchRate_GT."Exchange Rate Amount", 0.000001);
                            VALExchRate_G := StrSubstNo(ExchangeRateTxt, CalculatedExchRate_G, CurrExchRate_GT."Exchange Rate Amount");
                        end;
                    }
                    dataitem(Total; "Integer")
                    {
                        DataItemTableView = SORTING(Number) WHERE(Number = CONST(1));
                        column(PaymentTerms_Description; PaymentTerms_GT.Description)
                        {
                        }
                        column(ShipmentMethod_Description; ShipmentMethod_GT.Description)
                        {
                        }
                        column(Total_Number; Number)
                        {
                        }
                        column(PaymentTerms_DescriptionCaption; PaymentTermsLbl)
                        {
                        }
                        column(ShipmentMethod_DescriptionCaption; ShipmentMethodLbl)
                        {
                        }
                    }
                    dataitem(Total2; "Integer")
                    {
                        DataItemTableView = SORTING(Number) WHERE(Number = CONST(1));
                        column(Purch__Inv__Header___Buy_from_Vendor_No__; "Purch. Inv. Header"."Buy-from Vendor No.")
                        {
                        }
                        column(Total2_Number; Number)
                        {
                        }
                        column(Purch__Inv__Header___Buy_from_Vendor_No__Caption; "Purch. Inv. Header".FieldCaption("Buy-from Vendor No."))
                        {
                        }

                        trigger OnPreDataItem()
                        begin
                            if "Purch. Inv. Header"."Buy-from Vendor No." = "Purch. Inv. Header"."Pay-to Vendor No." then
                                CurrReport.Break();
                        end;
                    }
                    dataitem(Total3; "Integer")
                    {
                        DataItemTableView = SORTING(Number) WHERE(Number = CONST(1));
                        column(ShipToAddr_1_; ShipToAddr_G[1])
                        {
                        }
                        column(ShipToAddr_2_; ShipToAddr_G[2])
                        {
                        }
                        column(ShipToAddr_3_; ShipToAddr_G[3])
                        {
                        }
                        column(ShipToAddr_4_; ShipToAddr_G[4])
                        {
                        }
                        column(ShipToAddr_5_; ShipToAddr_G[5])
                        {
                        }
                        column(ShipToAddr_6_; ShipToAddr_G[6])
                        {
                        }
                        column(ShipToAddr_7_; ShipToAddr_G[7])
                        {
                        }
                        column(ShipToAddr_8_; ShipToAddr_G[8])
                        {
                        }
                        column(Total3_Number; Number)
                        {
                        }
                        column(Ship_to_AddressCaption; ShipToAddressLbl)
                        {
                        }

                        trigger OnPreDataItem()
                        begin
                            if ShipToAddr_G[1] = '' then
                                CurrReport.Break();
                        end;
                    }
                }

                trigger OnAfterGetRecord()
                var
                    CopyLbl: Label 'COPY';
                begin
                    if Number > 1 then begin
                        OutputNo_G := OutputNo_G + 1;
                        CopyText_G := CopyLbl;
                    end;

                    TotalSubTotal_G := 0;
                    TotalInvoiceDiscountAmount_G := 0;
                    TotalAmount_G := 0;
                    TotalAmountVAT_G := 0;
                    TotalAmountInclVAT_G := 0;
                    TotalPaymentDiscountOnVAT_G := 0;
                end;

                trigger OnPostDataItem()
                begin
                    if not CurrReport.Preview() then
                        PurchInvCountPrinted_GC.Run("Purch. Inv. Header");
                end;

                trigger OnPreDataItem()
                begin
                    OutputNo_G := 1;
                    NoOfLoops_G := Abs(NoOfCopies_G) + 1;
                    CopyText_G := '';
                    SetRange(Number, 1, NoOfLoops_G);
                end;
            }

            trigger OnAfterGetRecord()
            var
                Language_LC: Codeunit Language;
                PurchaserTxt: Label 'Purchaser';
                TotalInclVatTxt: Label 'Total %1 Incl. VAT', Comment = '%1';
                TotalExclVatTxt: Label 'Total %1 Excl. VAT', Comment = '%1';
                TotalTxt: Label 'Total %1', Comment = '%1';
            begin
                CurrReport.Language := Language_LC.GetLanguageIdOrDefault("Language Code");

                CompanyInfo_GT.Get();

                if RespCenter_GT.Get("Responsibility Center") then begin
                    FormatAddr_GC.RespCenter(CompanyAddr_G, RespCenter_GT);
                    CompanyInfo_GT."Phone No." := RespCenter_GT."Phone No.";
                    CompanyInfo_GT."Fax No." := RespCenter_GT."Fax No.";
                end else
                    FormatAddr_GC.Company(CompanyAddr_G, CompanyInfo_GT);

                DimSetEntry1_GT.SetRange("Dimension Set ID", "Dimension Set ID");

                if "Order No." = '' then
                    OrderNoText_G := ''
                else
                    OrderNoText_G := FieldCaption("Order No.");
                if "Purchaser Code" = '' then begin
                    Clear(SalesPurchPerson_GT);
                    PurchaserText_G := '';
                end else begin
                    SalesPurchPerson_GT.Get("Purchaser Code");
                    PurchaserText_G := PurchaserTxt
                end;
                if "Your Reference" = '' then
                    ReferenceText_G := ''
                else
                    ReferenceText_G := FieldCaption("Your Reference");
                if "VAT Registration No." = '' then
                    VATNoText_G := ''
                else
                    VATNoText_G := FieldCaption("VAT Registration No.");
                // dach0001.begin
                if "Registration No." = '' then
                    RegNoText_G := ''
                else
                    RegNoText_G := FieldCaption("Registration No.");
                // dach0001.end
                if "Currency Code" = '' then begin
                    GLSetup_GT.TestField("LCY Code");
                    TotalText_G := StrSubstNo(TotalTxt, GLSetup_GT."LCY Code");
                    TotalInclVATText_G := StrSubstNo(TotalInclVatTxt, GLSetup_GT."LCY Code");
                    TotalExclVATText_G := StrSubstNo(TotalExclVatTxt, GLSetup_GT."LCY Code");
                end else begin
                    TotalText_G := StrSubstNo(TotalTxt, "Currency Code");
                    TotalInclVATText_G := StrSubstNo(TotalInclVatTxt, "Currency Code");
                    TotalExclVATText_G := StrSubstNo(TotalExclVatTxt, "Currency Code");
                end;
                FormatAddr_GC.PurchInvPayTo(VendAddr_G, "Purch. Inv. Header");
                if "Payment Terms Code" = '' then
                    PaymentTerms_GT.Init()
                else begin
                    PaymentTerms_GT.Get("Payment Terms Code");
                    PaymentTerms_GT.TranslateDescription(PaymentTerms_GT, "Language Code");
                end;
                if "Shipment Method Code" = '' then
                    ShipmentMethod_GT.Init()
                else begin
                    ShipmentMethod_GT.Get("Shipment Method Code");
                    ShipmentMethod_GT.TranslateDescription(ShipmentMethod_GT, "Language Code");
                end;

                FormatAddr_GC.PurchInvShipTo(ShipToAddr_G, "Purch. Inv. Header");

                if LogInteraction_G then
                    if not CurrReport.Preview() then
                        SegManagement_GC.LogDocument(
                          14, "No.", 0, 0, Database::Vendor, "Buy-from Vendor No.", "Purchaser Code", '', "Posting Description", '');
                PricesInclVATtxt_G := Format("Prices Including VAT");
            end;
        }
    }

    requestpage
    {
        SaveValues = true;

        layout
        {
            area(content)
            {
                group(Options)
                {
                    Caption = 'Options';
                    field("No. Of Copies"; NoOfCopies_G)
                    {
                        ApplicationArea = All;
                        Caption = 'No. of Copies';
                        ToolTip = 'Specifies the number of copies.';
                    }
                    field("Show Internal Info"; ShowInternalInfo_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Show Internal Information';
                        ToolTip = 'Specifies whether to show internal information.';
                    }
                    field(LogInteraction; LogInteraction_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Log Interaction';
                        Enabled = LogInteractionEnable_G;
                        ToolTip = 'Specifies whether to log interaction.';
                    }
                    field(PrintReferenceSize; PrintReferenceSize_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Print Reference Size';
                        ToolTip = 'Specifies whether to print the reference size.';
                    }
                }
            }
        }

        actions
        {
        }

        trigger OnInit()
        begin
            LogInteractionEnable_G := true;
        end;

        trigger OnOpenPage()
        begin
            LogInteraction_G := SegManagement_GC.FindInteractTmplCode(14) <> '';
            LogInteractionEnable_G := LogInteraction_G;
            PrintReferenceSize_G := true;//FN ROP 29.06.18
        end;
    }

    labels
    {
    }

    trigger OnInitReport()
    begin
        GLSetup_GT.Get();
    end;

    var
        GLSetup_GT: Record "General Ledger Setup";
        CompanyInfo_GT: Record "Company Information";
        ShipmentMethod_GT: Record "Shipment Method";
        PaymentTerms_GT: Record "Payment Terms";
        SalesPurchPerson_GT: Record "Salesperson/Purchaser";
        TempVATAmountLine_GTT: Record "VAT Amount Line" temporary;
        DimSetEntry1_GT: Record "Dimension Set Entry";
        DimSetEntry2_GT: Record "Dimension Set Entry";
        RespCenter_GT: Record "Responsibility Center";
        CurrExchRate_GT: Record "Currency Exchange Rate";
        PurchInvCountPrinted_GC: Codeunit "Purch. Inv.-Printed";
        FormatAddr_GC: Codeunit "Format Address";
        SegManagement_GC: Codeunit SegManagement;
        VendAddr_G: array[8] of Text[50];
        ShipToAddr_G: array[8] of Text[50];
        CompanyAddr_G: array[8] of Text[50];
        PurchaserText_G: Text[30];
        VATNoText_G: Text[80];
        ReferenceText_G: Text[80];
        OrderNoText_G: Text[80];
        TotalText_G: Text[50];
        TotalInclVATText_G: Text[50];
        TotalExclVATText_G: Text[50];
        MoreLines_G: Boolean;
        NoOfCopies_G: Integer;
        NoOfLoops_G: Integer;
        CopyText_G: Text[10];
        DimText_G: Text[120];
        OldDimText_G: Text[75];
        ShowInternalInfo_G: Boolean;
        Continue_G: Boolean;
        LogInteraction_G: Boolean;
        VALVATBaseLCY_G: Decimal;
        VALVATAmountLCY_G: Decimal;
        VALSpecLCYHeader_G: Text[80];
        VALExchRate_G: Text[50];
        CalculatedExchRate_G: Decimal;
        OutputNo_G: Integer;
        PricesInclVATtxt_G: Text[30];
        AllowVATDisctxt_G: Text[30];
        VATAmountText_G: Text[30];
        PurchInLineTypeNo_G: Integer;
        RegNoText_G: Text[20];
        [InDataSet]
        LogInteractionEnable_G: Boolean;
        TotalSubTotal_G: Decimal;
        TotalAmount_G: Decimal;
        TotalAmountInclVAT_G: Decimal;
        TotalAmountVAT_G: Decimal;
        TotalInvoiceDiscountAmount_G: Decimal;
        TotalPaymentDiscountOnVAT_G: Decimal;
        PhoneNoLbl: Label 'Phone No.';
        FaxNoLbl: Label 'Fax No.';
        VatRegNoLbl: Label 'VAT Reg. No.';
        GiroNoLbl: Label 'Giro No.';
        BankLbl: Label 'Bank';
        AccountNoLbl: Label 'Account No.';
        DueDateLbl: Label 'Due Date';
        InvoiceNoLbl: Label 'Invoice No.';
        PostingDateLbl: Label 'Posting Date';
        PageLbl: Label 'Page';
        HeaderDimLbl: Label 'Header Dimensions';
        DirectUnitCostLbl: Label 'Direct Unit Cost';
        DiscLbl: Label 'Disc. %';
        AmountLbl: Label 'Amount';
        ContinuedLbl: Label 'Continued';
        TotalLbl: Label 'Total';
        InvDiscAmountLbl: Label 'Inv. Discount Amount';
        SubtotalLbl: Label 'Subtotal';
        PaymentDiscOnVatLbl: Label 'Payment Discount on VAT';
        LineDimLbl: Label 'Line Dimensions';
        VatLbl: Label 'VAT %';
        VatBaseLbl: Label 'VAT Base';
        VatAmountLbl: Label 'VAT Amount';
        VatAmountSpecLbl: Label 'VAT Amount Specification';
        VatIdentifierLbl: Label 'VAT Identifier';
        InvDiscBaseAmountLbl: Label 'Inv. Disc. Base Amount';
        LineAmountLbl: Label 'Line Amount';
        PaymentTermsLbl: Label 'Payment Terms';
        ShipmentMethodLbl: Label 'Shipment Method';
        ShipToAddressLbl: Label 'Ship-to Address';
        ReportItemNo_G: Code[20];
        PrintReferenceSize_G: Boolean;

    local procedure DocumentCaption(): Text[250]
    var
        PurchInvoiceTxt: Label 'Purchase - Invoice %1', Comment = '%1';
        PurchPrepInvTxt: Label 'Purchase - Prepayment Invoice %1', Comment = '%1';
    begin
        if "Purch. Inv. Header"."Prepayment Invoice" then
            exit(PurchPrepInvTxt);
        exit(PurchInvoiceTxt);
    end;

    [Scope('OnPrem')]
    procedure InitializeRequest(NewNoOfCopies_P: Integer; NewShowInternalInfo_P: Boolean; NewLogInteraction_P: Boolean)
    begin
        NoOfCopies_G := NewNoOfCopies_P;
        ShowInternalInfo_G := NewShowInternalInfo_P;
        LogInteraction_G := NewLogInteraction_P;
    end;

    [Scope('OnPrem')]
    procedure GetReportItemNo(ItemNo_P: Code[20]): Code[20]
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
        Item_LT: Record Item;
    begin
        //BEDAV SF 17.04.15...
        if not FashionSetup_LT.Get() then
            exit(ItemNo_P);

        if not Item_LT.Get(ItemNo_P) then
            exit(ItemNo_P);

        if FashionSetup_LT."Use Item No. 2 in Reports" then
            exit(Item_LT."No. 2");

        exit(ItemNo_P);
        //...BEDAV SF 17.04.15
    end;
}

