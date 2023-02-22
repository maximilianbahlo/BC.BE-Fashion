/// <summary>
/// [fn-reports]
/// Modules: 
/// </summary>
report 5079408 "BET FN Whse Shpt Dlvy Info FN"
{
    // BEDAV HW 12.09.16 Anp. "Warehouse Shipment Header" - OnAfterGetRecord

    ApplicationArea = All;
    UsageCategory = ReportsAndAnalysis;
    DefaultLayout = RDLC;
    RDLCLayout = 'layout/WhsShipDeliveryInfFN.rdlc';

    Caption = 'Whs.Ship. Delivery Information';

    dataset
    {
        dataitem(HeaderData; "Integer")
        {
            DataItemTableView = SORTING(Number) WHERE(Number = CONST(1));
            column(Logo_CompanyInfo; CompanyInfo.Picture)
            {
            }

            trigger OnAfterGetRecord()
            begin
                CompanyInfo.Get();
                CompanyInfo.CalcFields(Picture);
            end;
        }
        dataitem("Warehouse Shipment Header"; "Warehouse Shipment Header")
        {
            RequestFilterFields = "No.";
            column(Warehouse_Shipment_Header_No_; "No.")
            {
            }
            dataitem(CopyLoop; "Integer")
            {
                DataItemTableView = SORTING(Number);
                dataitem(PageLoop; "Integer")
                {
                    DataItemTableView = SORTING(Number) WHERE(Number = CONST(1));
                    column(UserName_G; UserName_G)
                    {
                    }
                    column(CompanyAddr_2_; CompanyAddr[2])
                    {
                    }
                    column(CompanyAddr_3_; CompanyAddr[3])
                    {
                    }
                    column(CustAddr_1_; CustAddr[1])
                    {
                    }
                    column(CustAddr_2_; CustAddr[2])
                    {
                    }
                    column(CustAddr_3_; CustAddr[3])
                    {
                    }
                    column(CustAddr_4_; CustAddr[4])
                    {
                    }
                    column(CustAddr_5_; CustAddr[5])
                    {
                    }
                    column(CustAddr_6_; CustAddr[6])
                    {
                    }
                    column(CustAddr_7_; CustAddr[7])
                    {
                    }
                    column(CustAddr_8_; CustAddr[8])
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
                    column(SalesHeader_GT__VAT_Registration_No__; SalesHeader_GT."VAT Registration No.")
                    {
                    }
                    column(Warehouse_Shipment_Header___No__; "Warehouse Shipment Header"."No.")
                    {
                    }
                    column(SalesHeader_GT__Sell_to_Customer_No__; SalesHeader_GT."Sell-to Customer No.")
                    {
                    }
                    column(SalesHeader_GT__Ship_to_Code_; SalesHeader_GT."Ship-to Code")
                    {
                    }
                    column(Agent_GT_Description; Agent_GT.Description)
                    {
                    }
                    column(CurrencyText_G; CurrencyText_G)
                    {
                    }
                    column(Warehouse_Shipment_Header___Shipment_Date_; "Warehouse Shipment Header"."Shipment Date")
                    {
                    }
                    column(Del__Address_Caption; Del__Address_CaptionLbl)
                    {
                    }
                    column(PageCaption; PageCaptionLbl)
                    {
                    }
                    column(Cust__No_tCaption; Cust__No_tCaptionLbl)
                    {
                    }
                    column(VAT_No_Caption; VAT_No_CaptionLbl)
                    {
                    }
                    column(Ship_to_CodeCaption; Ship_to_CodeCaptionLbl)
                    {
                    }
                    column(AgentCaption; AgentCaptionLbl)
                    {
                    }
                    column(Whs__ShipmentCaption; Whs__ShipmentCaptionLbl)
                    {
                    }
                    column(Order_No_Caption; Order_No_CaptionLbl)
                    {
                    }
                    column(Article_No_Caption; Article_No_CaptionLbl)
                    {
                    }
                    column(DescriptionCaption; DescriptionCaptionLbl)
                    {
                    }
                    column(QuantityCaption; QuantityCaptionLbl)
                    {
                    }
                    column(PriceCaption; PriceCaptionLbl)
                    {
                    }
                    column(TotalCaption; TotalCaptionLbl)
                    {
                    }
                    column(ColourCaption; ColourCaptionLbl)
                    {
                    }
                    column(Size_RunCaption; Size_RunCaptionLbl)
                    {
                    }
                    column(Delivery_InformationCaption; Delivery_InformationCaptionLbl)
                    {
                    }
                    column(Shipment_DateCaption; Shipment_DateCaptionLbl)
                    {
                    }
                    column(PageLoop_Number; Number)
                    {
                    }
                    dataitem(PrintMatrix; "Integer")
                    {
                        DataItemTableView = SORTING(Number);
                        column(PrintMatrixContainerTmp_GT__Orderno__; TempPrintMatrixContainer_GTT."Order No.")
                        {
                        }
                        column(No2_G; No2_G)
                        {
                        }
                        column(PrintMatrixContainerTmp_GT_Description; TempPrintMatrixContainer_GTT.Description)
                        {
                        }
                        column(PrintMatrixContainerTmp_GT_Sum; TempPrintMatrixContainer_GTT.Sum)
                        {
                            DecimalPlaces = 0 : 5;
                        }
                        column(PrintMatrixContainerTmp_GT_Price; TempPrintMatrixContainer_GTT.Price)
                        {
                        }
                        column(LineAmount_G; LineAmount_G)
                        {
                        }
                        column(LineDiscount_G; LineDiscount_G)
                        {
                        }
                        column(PrintMatrixContainerTmp_GT_Colour; TempPrintMatrixContainer_GTT.Colour)
                        {
                        }
                        column(SizeRun_G; SizeRun_G)
                        {
                        }
                        column(Tariffno_G; Tariffno_G)
                        {
                        }
                        column(ItemDescription_G; ItemDescription_G)
                        {
                        }
                        column(CustOrderNo_G; CustOrderNo_G)
                        {
                        }
                        column(TotalQtyItemDocument_G; TotalQtyItemDocument_G)
                        {
                            DecimalPlaces = 0 : 2;
                        }
                        column(TotalAmountDocument_G; TotalAmountDocument_G)
                        {
                        }
                        column(CurrencyText_G_Control1140140; CurrencyText_G)
                        {
                        }
                        column(TotalAmountIncVatDocument_G; TotalAmountIncVatDocument_G)
                        {
                        }
                        column(CurrencyText_G_Control1140141; CurrencyText_G)
                        {
                        }
                        column(Total_QuantityCaption; Total_QuantityCaptionLbl)
                        {
                        }
                        column(TotalCaption_Control1140069; TotalCaption_Control1140069Lbl)
                        {
                        }
                        column(Amount_incl__VATCaption; Amount_incl__VATCaptionLbl)
                        {
                        }
                        column(PrintMatrix_Number; Number)
                        {
                        }

                        trigger OnAfterGetRecord()
                        var
                            Item_LT: Record Item;
                            ColAss_LT: Record "BET FN Colours Assigned";
                            SalesHeader_LT: Record "Sales Header";
                            SalesHeaderArchive_LT: Record "Sales Header Archive";
                            PrintMatrixContainer_LT: Record "BET FN Print Matrix Container";
                            SizeRun_LT: Record "BET FN Size Runs Total";
                            TotalDiscount_L: Decimal;
                        begin
                            if FirstLine_G then
                                TempPrintMatrixContainer_GTT.Find('-')
                            else
                                TempPrintMatrixContainer_GTT.Next(1);

                            FirstLine_G := false;

                            Tariffno_G := '';
                            ItemDescription_G := '';
                            LineDiscount_G := '';
                            TotalDiscount_L := 0;
                            CustOrderNo_G := '';
                            No2_G := '';

                            if (TempPrintMatrixContainer_GTT.Type = TempPrintMatrixContainer_GTT.Type::Item) and
                               (TempPrintMatrixContainer_GTT."No." <> '')
                            then begin
                                Item_LT.Get(TempPrintMatrixContainer_GTT."No.");

                                No2_G := PrintMatrixContainer_LT.GetNo2ColourSizeRunText(Item_LT."No.");

                                Tariffno_G := IntraLbl + Item_LT."Tariff No.";

                                if TempPrintMatrixContainer_GTT.Colour <> '' then
                                    ColAss_LT.Get(TempPrintMatrixContainer_GTT."No.", TempPrintMatrixContainer_GTT.Colour);

                                ItemDescription_G := Item_LT.Description + ' ' + ColAss_LT."Colour Description";

                                TotalDiscount_L := TempPrintMatrixContainer_GTT."Line Discount %";

                                if TotalDiscount_L <> 0 then
                                    LineDiscount_G := Format(TotalDiscount_L, 6, '<Precision,2:><Standard Format,0>') + ' %';

                                LineAmount_G := 0;
                                LineAmount_G := Round((TempPrintMatrixContainer_GTT.Price * TempPrintMatrixContainer_GTT.Sum) -
                                      ((TempPrintMatrixContainer_GTT.Price * TempPrintMatrixContainer_GTT.Sum) * TempPrintMatrixContainer_GTT."Line Discount %" / 100));

                                TotalQtyItemDocument_G := TotalQtyItemDocument_G + TempPrintMatrixContainer_GTT.Sum;
                                TotalAmountDocument_G := TotalAmountDocument_G + LineAmount_G;
                                TotalAmountIncVatDocument_G := TotalAmountIncVatDocument_G + (TempPrintMatrixContainer_GTT."Amount incl. VAT" *
                                                               TempPrintMatrixContainer_GTT.Sum);

                                if TempPrintMatrixContainer_GTT."Order No." <> '' then
                                    if SalesHeader_LT.Get(SalesHeader_LT."Document Type"::Order, TempPrintMatrixContainer_GTT."Order No.") then
                                        CustOrderNo_G := SalesHeader_LT."External Document No."
                                    else begin
                                        SalesHeaderArchive_LT.Reset();
                                        SalesHeaderArchive_LT.SetRange("Document Type", SalesHeaderArchive_LT."Document Type"::Order);
                                        SalesHeaderArchive_LT.SetRange("No.", TempPrintMatrixContainer_GTT."Order No.");
                                        if SalesHeaderArchive_LT.FindFirst() then
                                            CustOrderNo_G := SalesHeaderArchive_LT."External Document No.";
                                    end;

                                SizeRun_G := '';
                                SizeRun_LT.Reset();
                                if SizeRun_LT.Get(TempPrintMatrixContainer_GTT."Size Run") then
                                    SizeRun_G := TempPrintMatrixContainer_GTT."Size Run";

                            end;
                        end;

                        trigger OnPreDataItem()
                        begin
                            TempPrintMatrixContainer_GTT.Reset();
                            SetRange(Number, 1, TempPrintMatrixContainer_GTT.Count());
                            FirstLine_G := true;
                        end;
                    }
                }

                trigger OnAfterGetRecord()
                begin
                    if Number > 1 then
                        CopyText := CopyLbl;

                    TotalQtyItemDocument_G := 0;
                    TotalAmountDocument_G := 0;
                    TotalAmountIncVatDocument_G := 0;
                end;

                trigger OnPreDataItem()
                begin
                    NoOfLoops := Abs(NoOfCopies) + Cust."Invoice Copies" + 1;
                    if NoOfLoops <= 0 then
                        NoOfLoops := 1;
                    CopyText := '';
                    SetRange(Number, 1, NoOfLoops);
                end;
            }

            trigger OnAfterGetRecord()
            var
                WhsShipLine_LT: Record "Warehouse Shipment Line";
                GLSetup_LT: Record "General Ledger Setup";
                Agent_LT: Record "BET FN Agent";
                Language_LC: Codeunit Language;
            begin
                WhsShipLine_LT.Reset();
                WhsShipLine_LT.SetRange("No.", "No.");
                WhsShipLine_LT.SetRange("Source Type", 37);
                WhsShipLine_LT.SetRange("Source Subtype", 1);
                WhsShipLine_LT.SetFilter("Source No.", '<>%1', '');
                WhsShipLine_LT.FindFirst();

                SalesHeader_GT.Reset();
                SalesHeader_GT.Get(SalesHeader_GT."Document Type"::Order, WhsShipLine_LT."Source No.");

                Cust_GT.Get("BET FN Destination No");
                CurrReport.Language := Language_LC.GetLanguageIdOrDefault(Cust_GT."Language Code");

                FormatAddr.Company(CompanyAddr, CompanyInfo);

                FormatAddr.SalesHeaderBillTo(CustAddr, SalesHeader_GT);

                if not Cust.Get(SalesHeader_GT."Bill-to Customer No.") then
                    Clear(Cust);

                FormatAddr.SalesHeaderShipTo(ShipToAddr, CustAddr, SalesHeader_GT); //BEDAV HW 12.09.16 +CustAddr
                ShowShippingAddr := SalesHeader_GT."Sell-to Customer No." <> SalesHeader_GT."Bill-to Customer No.";
                for i := 1 to ArrayLen(ShipToAddr) do
                    if ShipToAddr[i] <> CustAddr[i] then
                        ShowShippingAddr := true;

                TempPrintMatrixContainer_GTT.Reset();
                TempPrintMatrixContainer_GTT.DeleteAll();
                TempPrintMatrixContainerEntr_GTT.Reset();
                TempPrintMatrixContainerEntr_GTT.DeleteAll();
                TempPrintMatrixContainer_GTT.FillPrintContainerDeliveryInfo("Warehouse Shipment Header",
                                                                      TempPrintMatrixContainer_GTT,
                                                                      TempPrintMatrixContainerEntr_GTT);
                if "BET FN Currency Code" = '' then begin
                    GLSetup_LT.Get();
                    GLSetup_LT.TestField("LCY Code");
                    CurrencyText_G := GLSetup_LT."LCY Code";
                end else
                    CurrencyText_G := "BET FN Currency Code";

                UserName_G := '';

                UserSetup_GT.Reset();
                Agent_LT.Reset();

                DueDate_G := 0D;
                PmtDiscountDate_G := 0D;
                PmtDicountAmount_G := 0;
                AmountInclVat_G := 0;
                DueDate_G := SalesHeader_GT."Due Date";
                PmtDiscountDate_G := SalesHeader_GT."Pmt. Discount Date";

                Country_GT.Reset();
                if Country_GT.Get(SalesHeader_GT."Bill-to Country/Region Code") then;

                VatBusPostGrp_GT.Reset();
                VatBusPostGrp_GT.Get(SalesHeader_GT."VAT Bus. Posting Group");

                TotalQtyItemDocument_G := 0;

                Agent_GT.Reset();
                if SalesHeader_GT."BET FN Agent No" <> '' then
                    Agent_GT.Get(SalesHeader_GT."BET FN Agent No");

                FashionSetup_GT.Get();

                BankText_G := '';
                if BankAccount_GT.Name <> '' then begin
                    BankText_G := BankLbl;
                    BankText := BankLbl;
                end;

                KtoText_G := '';
                if BankAccount_GT."Bank Account No." <> '' then begin
                    KtoText_G := AccNoLbl;
                    KtoNrText := AccNoLbl;
                end;

                BLZText_G := '';
                if BankAccount_GT."Bank Branch No." <> '' then begin
                    BLZText_G := CodeLbl;
                    BLZText := CodeLbl;
                end;

                AdrText_G := '';
                if BankAccount_GT.Address <> '' then begin
                    AdrText_G := Code2Lbl;
                    FilialnrText := Code2Lbl;
                end;

                IbanText_G := '';
                if BankAccount_GT.IBAN <> '' then
                    IbanText_G := IbanLbl;

                AusliefAdr := DistributionCenterLbl;

                swifttext := '';
                if BankAccount_GT."SWIFT Code" <> '' then
                    swifttext := SwiftLbl;
            end;
        }
    }

    requestpage
    {

        layout
        {
            area(content)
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
                }
            }
        }

        actions
        {
        }
    }

    labels
    {
    }

    trigger OnInitReport()
    begin
        GLSetup.Get();
        CompanyInfo.Get();
        SalesSetup.Get();

        case SalesSetup."Logo Position on Documents" of
            SalesSetup."Logo Position on Documents"::"No Logo":
                ;
            SalesSetup."Logo Position on Documents"::Left:
                begin
                    CompanyInfo.CalcFields(Picture);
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


        CompanyInfo.CalcFields(Picture);
    end;

    var
        GLSetup: Record "General Ledger Setup";
        CompanyInfo: Record "Company Information";
        CompanyInfo1: Record "Company Information";
        CompanyInfo2: Record "Company Information";
        Cust: Record Customer;
        TempPrintMatrixContainer_GTT: Record "BET FN Print Matrix Container" temporary;
        TempPrintMatrixContainerEntr_GTT: Record "BET FN Print Matrix Cntr Ent" temporary;
        UserSetup_GT: Record "User Setup";
        Country_GT: Record "Country/Region";
        VatBusPostGrp_GT: Record "VAT Business Posting Group";
        Cust_GT: Record Customer;
        BankAccount_GT: Record "Bank Account";
        SalesSetup: Record "Sales & Receivables Setup";
        Agent_GT: Record "BET FN Agent";
        FashionSetup_GT: Record "BET FN Fashion Setup";
        SalesHeader_GT: Record "Sales Header";
        FormatAddr: Codeunit "Format Address";
        NoOfCopies: Integer;
        NoOfLoops: Integer;
        CopyText: Text[30];
        i: Integer;
        ShowShippingAddr: Boolean;
        CustAddr: array[8] of Text[50];
        ShipToAddr: array[8] of Text[50];
        CompanyAddr: array[8] of Text[50];
        FirstLine_G: Boolean;
        CurrencyText_G: Code[10];
        Tariffno_G: Text[80];
        ItemDescription_G: Text[1024];
        TotalQtyItemDocument_G: Decimal;
        DueDate_G: Date;
        PmtDiscountDate_G: Date;
        PmtDicountAmount_G: Decimal;
        AmountInclVat_G: Decimal;
        LineDiscount_G: Text[30];
        CustOrderNo_G: Code[20];
        BankText_G: Text[30];
        KtoText_G: Text[30];
        BLZText_G: Text[30];
        AdrText_G: Text[30];
        IbanText_G: Text[30];
        FilialnrText: Text[30];
        BLZText: Text[10];
        BankText: Text[10];
        KtoNrText: Text[20];
        swifttext: Text[30];
        AusliefAdr: Text[30];
        No2_G: Text[100];
        SizeRun_G: Code[20];
        UserName_G: Text[30];
        TotalAmountDocument_G: Decimal;
        TotalAmountIncVatDocument_G: Decimal;
        LineAmount_G: Decimal;
        CopyLbl: Label 'COPY';
        IntraLbl: Label 'Intra.';
        BankLbl: Label 'Bank:';
        AccNoLbl: Label 'Acc. No: ';
        CodeLbl: Label 'Code:';
        Code2Lbl: Label 'Code: "';
        IbanLbl: Label 'IBAN:';
        DistributionCenterLbl: Label 'Distribution Centre:';
        SwiftLbl: Label 'Swift:';
        Del__Address_CaptionLbl: Label 'Del. Address:';
        PageCaptionLbl: Label 'Page';
        Cust__No_tCaptionLbl: Label 'Cust. No.t';
        VAT_No_CaptionLbl: Label 'VAT No.';
        Ship_to_CodeCaptionLbl: Label 'Ship to Code';
        AgentCaptionLbl: Label 'Agent';
        Whs__ShipmentCaptionLbl: Label 'Whs. Shipment';
        Order_No_CaptionLbl: Label 'Order No.';
        Article_No_CaptionLbl: Label 'Article No.';
        DescriptionCaptionLbl: Label 'Description';
        QuantityCaptionLbl: Label 'Quantity';
        PriceCaptionLbl: Label 'Price';
        TotalCaptionLbl: Label 'Total';
        ColourCaptionLbl: Label 'Colour';
        Size_RunCaptionLbl: Label 'Size Run';
        Delivery_InformationCaptionLbl: Label 'Delivery Information';
        Shipment_DateCaptionLbl: Label 'Shipment Date';
        Total_QuantityCaptionLbl: Label 'Total Quantity';
        TotalCaption_Control1140069Lbl: Label 'Total';
        Amount_incl__VATCaptionLbl: Label 'Amount incl. VAT';
}

