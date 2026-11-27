/// <summary>
/// [helper]
/// Modules: 
/// </summary>
table 5079412 "BET FN Print Matrix Cntr Hdr"
{
    Caption = 'Print Matrix Container Header';
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
#pragma warning disable AL0432
    Permissions = tabledata "BET FN Agent" = r,
#pragma warning restore AL0432
        tabledata "Company Information" = r,
        tabledata "Shipping Agent" = r;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
        }
        field(2; "Document Type"; Option)
        {
            Caption = 'Document Type';
            OptionCaption = 'Quote,Order,Invoice,Credit Memo,Blanket Order,Return Order,Shipment';
            OptionMembers = Quote,"Order",Invoice,"Credit Memo","Blanket Order","Return Order",Shipment;
        }
        field(3; "Document No."; Code[20])
        {
            Caption = 'Document No.';
        }
        field(4; DocInfoPageCaption; Text[20])
        {
            Caption = 'Page';
        }
        field(5; DocInfoDocument_Caption; Text[50])
        {
            Caption = 'Caption of Document';
        }
        field(6; DocInfoNo_Caption; Text[50])
        {
            Caption = 'Caption of Document No.';
        }
        field(9; DocInfoCurrency; Text[10])
        {
            Caption = 'Currency';
        }
        field(10; DocInfoPaymentTerms_Caption; Text[50])
        {
        }
        field(11; DocInfoPaymentTerms; Text[50])
        {
        }
        field(12; DocInfoShipmentMethod_Caption; Text[50])
        {
        }
        field(13; DocInfoShipmentMethod; Text[50])
        {
        }
        field(14; DocInfoDocumentDate; Text[20])
        {
        }
        field(15; DocInfoVAT_Caption; Text[30])
        {
            Caption = 'Caption for UST ID No. Receiver';
        }
        field(16; DocInfoVAT; Code[20])
        {
            Caption = 'UST ID No. Receiver';
        }
        field(17; DocInfoShipAgentName_Caption; Text[30])
        {
        }
        field(18; DocInfoShipAgentName; Text[50])
        {
        }
        field(19; DocInfoDocumentDate_Caption; Text[20])
        {
        }
        field(20; DocInfoSalesAgentName_Caption; Text[30])
        {
        }
        field(21; DocInfoSalesAgentName; Text[50])
        {
        }
        field(22; DocInfoYourReference_Caption; Text[30])
        {
        }
        field(23; DocInfoYourReference; Text[50])
        {
        }
        field(101; BuyFromSellToAdr_1; Text[50])
        {
        }
        field(102; BuyFromSellToAdr_2; Text[50])
        {
        }
        field(103; BuyFromSellToAdr_3; Text[50])
        {
        }
        field(104; BuyFromSellToAdr_4; Text[50])
        {
        }
        field(105; BuyFromSellToAdr_5; Text[50])
        {
        }
        field(106; BuyFromSellToAdr_6; Text[50])
        {
        }
        field(107; BuyFromSellToAdr_7; Text[50])
        {
        }
        field(108; BuyFromSellToAdr_8; Text[50])
        {
        }
        field(109; BuyFromSellToNo; Code[20])
        {
        }
        field(110; BuyFromSellToNo_Caption; Text[30])
        {
        }
        field(111; PayToBillToAdr_1; Text[50])
        {
        }
        field(112; PayToBillToAdr_2; Text[50])
        {
        }
        field(113; PayToBillToAdr_3; Text[50])
        {
        }
        field(114; PayToBillToAdr_4; Text[50])
        {
        }
        field(115; PayToBillToAdr_5; Text[50])
        {
        }
        field(116; PayToBillToAdr_6; Text[50])
        {
        }
        field(117; PayToBillToAdr_7; Text[50])
        {
        }
        field(118; PayToBillToAdr_8; Text[50])
        {
        }
        field(119; PayToBillToNo; Code[20])
        {
        }
        field(120; PayToBillToNo_Caption; Text[30])
        {
        }
        field(121; ShipToAdr_1; Text[50])
        {
        }
        field(122; ShipToAdr_2; Text[50])
        {
        }
        field(123; ShipToAdr_3; Text[50])
        {
        }
        field(124; ShipToAdr_4; Text[50])
        {
        }
        field(125; ShipToAdr_5; Text[50])
        {
        }
        field(126; ShipToAdr_6; Text[50])
        {
        }
        field(127; ShipToAdr_7; Text[50])
        {
        }
        field(128; ShipToAdr_8; Text[50])
        {
        }
        field(129; ShipToNo; Code[20])
        {
        }
        field(130; ShipToNo_Caption; Text[30])
        {
        }
        field(201; CompanyAdr_1; Text[50])
        {
        }
        field(202; CompanyAdr_2; Text[50])
        {
        }
        field(203; CompanyAdr_3; Text[50])
        {
        }
        field(204; CompanyAdr_4; Text[50])
        {
        }
        field(205; CompanyAdr_5; Text[50])
        {
        }
        field(206; CompanyAdr_6; Text[50])
        {
        }
        field(207; CompanyAdr_7; Text[50])
        {
        }
        field(208; CompanyAdr_8; Text[50])
        {
        }
        field(209; CompanyPhone; Text[30])
        {
        }
        field(210; CompanyPhone_Caption; Text[50])
        {
        }
        field(211; CompanyFax; Text[30])
        {
        }
        field(212; CompanyFax_Caption; Text[50])
        {
        }
        field(213; CompanyVAT; Text[20])
        {
        }
        field(214; CompanyVAT_Caption; Text[50])
        {
        }
        field(215; CompanyBankName; Text[100])
        {
        }
        field(216; CompanyBankName_Caption; Text[50])
        {
        }
        field(217; CompanyBankAccNo; Text[30])
        {
        }
        field(218; CompanyBankAccNo_Caption; Text[50])
        {
        }
        field(219; CompanyBankBranchNo; Text[20])
        {
        }
        field(220; CompanyBankBranchNo_Caption; Text[50])
        {
        }
        field(221; CompanyCEO_1; Text[1])
        {
        }
        field(222; CompanyCEO_2; Text[1])
        {
        }
        field(223; CompanyCEO_3; Text[1])
        {
        }
        field(224; CompanyCEO_Caption; Text[30])
        {
        }
        field(225; CompanyPicture; Blob)
        {
        }
        field(226; CompanyHomePage; Text[80])
        {
        }
        field(227; CompanyHomePage_Caption; Text[30])
        {
        }
        field(228; "CompanyE-Mail"; Text[80])
        {
        }
        field(229; "CompanyE-Mail_Caption"; Text[30])
        {
        }
        field(301; AdditionalInformation_1; Text[30])
        {
        }
        field(302; AdditionalInformation_2; Text[30])
        {
        }
        field(303; AdditionalInformation_3; Text[30])
        {
        }
        field(304; AdditionalInformation_4; Text[30])
        {
        }
        field(305; AdditionalInformation_5; Text[30])
        {
        }
        field(306; AdditionalInformation_6; Text[30])
        {
        }
        field(307; AdditionalInformation_7; Text[30])
        {
        }
        field(308; AdditionalInformation_8; Text[30])
        {
        }
        field(309; AdditionalInformation_9; Text[30])
        {
        }
        field(310; AdditionalInformation_10; Text[30])
        {
        }
        field(311; AdditionalInformation_11; Text[30])
        {
        }
        field(312; AdditionalInformation_12; Text[30])
        {
        }
        field(313; AdditionalInformation_13; Text[30])
        {
        }
        field(314; AdditionalInformation_14; Text[30])
        {
        }
        field(315; AdditionalInformation_15; Text[30])
        {
        }
        field(316; AdditionalInformation_16; Text[30])
        {
        }
        field(317; AdditionalInformation_17; Text[30])
        {
        }
        field(318; AdditionalInformation_18; Text[30])
        {
        }
        field(319; AdditionalInformation_19; Text[30])
        {
        }
        field(320; AdditionalInformation_20; Text[30])
        {
        }
        field(321; AdditionalInformation_21; Text[30])
        {
        }
        field(322; AdditionalInformation_22; Text[30])
        {
        }
        field(323; AdditionalInformation_23; Text[30])
        {
        }
        field(324; AdditionalInformation_24; Text[30])
        {
        }
        field(351; AdditionalInformation_Date_1; Date)
        {
        }
        field(352; AdditionalInformation_Date_2; Date)
        {
        }
        field(353; AdditionalInformation_Date_3; Date)
        {
        }
        field(354; AdditionalInformation_Date_4; Date)
        {
        }
        field(355; AdditionalInformation_Date_5; Date)
        {
        }
    }

    keys
    {
        key(Key1; "Entry No.")
        {
            Clustered = true;
            MaintainSiftIndex = false;
        }
    }

    fieldgroups
    {
    }

    procedure InitiatePrintMatrixContainer(var PrintMatrixContainer_PTT: Record "BET FN Print Matrix Cntr Hdr" temporary; var PrintMatrixContainer_COPY_PTT: Record "BET FN Print Matrix Cntr Hdr" temporary; DocumentType_P: Integer; DocumentNo_P: Code[20])
    begin
        PrintMatrixContainer_PTT.Reset();
        PrintMatrixContainer_PTT.DeleteAll();
        PrintMatrixContainer_COPY_PTT.Reset();
        PrintMatrixContainer_COPY_PTT.DeleteAll();
        PrintMatrixContainer_PTT.Init();
        PrintMatrixContainer_PTT."Entry No." := 1;
        PrintMatrixContainer_PTT."Document Type" := DocumentType_P;
        PrintMatrixContainer_PTT."Document No." := DocumentNo_P;
    end;

    procedure SetDocumentInformation(var PrintMatrixContainer_PTT: Record "BET FN Print Matrix Cntr Hdr" temporary; CurrencyText_P: Text[10]; PaymentTermsCaption_P: Text[50]; PaymentTermsDescription_P: Text[50]; ShipmentMethodCaption_P: Text[50]; ShipmentMethodDescription_P: Text[50]; PageCaption_P: Text[20]; DocumentCaption_P: Text[50]; DocumentNoCaption_P: Text[50])
    begin
        PrintMatrixContainer_PTT.DocInfoCurrency := CurrencyText_P;
        PrintMatrixContainer_PTT.DocInfoPaymentTerms_Caption := PaymentTermsCaption_P;
        PrintMatrixContainer_PTT.DocInfoPaymentTerms := PaymentTermsDescription_P;
        PrintMatrixContainer_PTT.DocInfoShipmentMethod_Caption := ShipmentMethodCaption_P;
        PrintMatrixContainer_PTT.DocInfoShipmentMethod := ShipmentMethodDescription_P;
        PrintMatrixContainer_PTT.DocInfoPageCaption := PageCaption_P;
        PrintMatrixContainer_PTT.DocInfoDocument_Caption := DocumentCaption_P;
        PrintMatrixContainer_PTT.DocInfoNo_Caption := DocumentNoCaption_P;
    end;

    procedure SetBuyFromSellToAdr(var AdrArray_P: array[8] of Text; var PrintMatrixContainer_PTT: Record "BET FN Print Matrix Cntr Hdr" temporary)
    begin
        PrintMatrixContainer_PTT.BuyFromSellToAdr_1 := AdrArray_P[1];
        PrintMatrixContainer_PTT.BuyFromSellToAdr_2 := AdrArray_P[2];
        PrintMatrixContainer_PTT.BuyFromSellToAdr_3 := AdrArray_P[3];
        PrintMatrixContainer_PTT.BuyFromSellToAdr_4 := AdrArray_P[4];
        PrintMatrixContainer_PTT.BuyFromSellToAdr_5 := AdrArray_P[5];
        PrintMatrixContainer_PTT.BuyFromSellToAdr_6 := AdrArray_P[6];
        PrintMatrixContainer_PTT.BuyFromSellToAdr_7 := AdrArray_P[7];
        PrintMatrixContainer_PTT.BuyFromSellToAdr_8 := AdrArray_P[8];
    end;

    procedure SetPayToBillToAdr(var AdrArray_P: array[8] of Text; var PrintMatrixContainer_PTT: Record "BET FN Print Matrix Cntr Hdr" temporary)
    begin
        PrintMatrixContainer_PTT.PayToBillToAdr_1 := AdrArray_P[1];
        PrintMatrixContainer_PTT.PayToBillToAdr_2 := AdrArray_P[2];
        PrintMatrixContainer_PTT.PayToBillToAdr_3 := AdrArray_P[3];
        PrintMatrixContainer_PTT.PayToBillToAdr_4 := AdrArray_P[4];
        PrintMatrixContainer_PTT.PayToBillToAdr_5 := AdrArray_P[5];
        PrintMatrixContainer_PTT.PayToBillToAdr_6 := AdrArray_P[6];
        PrintMatrixContainer_PTT.PayToBillToAdr_7 := AdrArray_P[7];
        PrintMatrixContainer_PTT.PayToBillToAdr_8 := AdrArray_P[8];
    end;

    procedure SetShipToAdr(var AdrArray_P: array[8] of Text; var PrintMatrixContainer_PTT: Record "BET FN Print Matrix Cntr Hdr" temporary)
    begin
        PrintMatrixContainer_PTT.ShipToAdr_1 := AdrArray_P[1];
        PrintMatrixContainer_PTT.ShipToAdr_2 := AdrArray_P[2];
        PrintMatrixContainer_PTT.ShipToAdr_3 := AdrArray_P[3];
        PrintMatrixContainer_PTT.ShipToAdr_4 := AdrArray_P[4];
        PrintMatrixContainer_PTT.ShipToAdr_5 := AdrArray_P[5];
        PrintMatrixContainer_PTT.ShipToAdr_6 := AdrArray_P[6];
        PrintMatrixContainer_PTT.ShipToAdr_7 := AdrArray_P[7];
        PrintMatrixContainer_PTT.ShipToAdr_8 := AdrArray_P[8];
    end;

    procedure SetCompanyInformation(var PrintMatrixContainer_PTT: Record "BET FN Print Matrix Cntr Hdr" temporary)
    var
        CompanyInformation_LT: Record "Company Information";
        FormatAddress_LC: Codeunit "Format Address";
        BankAccountNoTxt: Label 'Bank Account No.', MaxLength = 50;
        BankBranchNoTxt: Label 'Bank Branch No.', MaxLength = 50;
        BankNameTxt: Label 'Bank Name', MaxLength = 50;
        EmailTxt: Label 'E-Mail:', MaxLength = 30;
        FaxNoTxt: Label 'Fax No.', MaxLength = 50;
        ManagingDirectorTxt: Label 'Managing Director', MaxLength = 30;
        TelTxt: Label 'Tel.:', MaxLength = 50;
        VATNoTxt: Label 'Ust ID number:', MaxLength = 50;
        WebTxt: Label 'Web:', MaxLength = 30;
        Company_L: array[8] of Text[80];
    begin
        CompanyInformation_LT.Get();
        FormatAddress_LC.Company(Company_L, CompanyInformation_LT);
        PrintMatrixContainer_PTT.CompanyAdr_1 := Company_L[1];
        PrintMatrixContainer_PTT.CompanyAdr_2 := Company_L[2];
        PrintMatrixContainer_PTT.CompanyAdr_3 := Company_L[3];
        PrintMatrixContainer_PTT.CompanyAdr_4 := Company_L[4];
        PrintMatrixContainer_PTT.CompanyAdr_5 := Company_L[5];
        PrintMatrixContainer_PTT.CompanyAdr_6 := Company_L[6];
        PrintMatrixContainer_PTT.CompanyAdr_7 := Company_L[7];
        PrintMatrixContainer_PTT.CompanyAdr_8 := Company_L[8];
        PrintMatrixContainer_PTT.CompanyPhone := CompanyInformation_LT."Phone No.";
        PrintMatrixContainer_PTT.CompanyPhone_Caption := TelTxt;
        PrintMatrixContainer_PTT."CompanyE-Mail" := CompanyInformation_LT."E-Mail";
        PrintMatrixContainer_PTT."CompanyE-Mail_Caption" := EmailTxt;
#if not CLEAN24
#pragma warning disable AL0432
#endif
        PrintMatrixContainer_PTT.CompanyHomePage := CopyStr(CompanyInformation_LT."Home Page", 1, MaxStrLen(PrintMatrixContainer_PTT.CompanyHomePage));
#if not CLEAN24
#pragma warning restore AL0432
#endif
        PrintMatrixContainer_PTT.CompanyHomePage_Caption := WebTxt;
        PrintMatrixContainer_PTT.CompanyFax := CompanyInformation_LT."Fax No.";
        PrintMatrixContainer_PTT.CompanyFax_Caption := FaxNoTxt;
        PrintMatrixContainer_PTT.CompanyVAT := CompanyInformation_LT."VAT Registration No.";
        PrintMatrixContainer_PTT.CompanyVAT_Caption := VATNoTxt;
        PrintMatrixContainer_PTT.CompanyBankName := CompanyInformation_LT."Bank Name";
        PrintMatrixContainer_PTT.CompanyBankName_Caption := BankNameTxt;
        PrintMatrixContainer_PTT.CompanyBankAccNo := CompanyInformation_LT."Bank Account No.";
        PrintMatrixContainer_PTT.CompanyBankAccNo_Caption := BankAccountNoTxt;
        PrintMatrixContainer_PTT.CompanyBankBranchNo := CompanyInformation_LT."Bank Branch No.";
        PrintMatrixContainer_PTT.CompanyBankBranchNo_Caption := BankBranchNoTxt;
        PrintMatrixContainer_PTT.CompanyCEO_Caption := ManagingDirectorTxt;
        CompanyInformation_LT.CalcFields(Picture);
        PrintMatrixContainer_PTT.CompanyPicture := CompanyInformation_LT.Picture;
    end;

    procedure CopyPrintMatrixContainer(var PrintMatrixContainer_PTT: Record "BET FN Print Matrix Cntr Hdr" temporary; var PrintMatrixContainer_COPY_PTT: Record "BET FN Print Matrix Cntr Hdr" temporary)
    begin
        PrintMatrixContainer_COPY_PTT.Reset();
        PrintMatrixContainer_COPY_PTT.Init();
        PrintMatrixContainer_COPY_PTT.TransferFields(PrintMatrixContainer_PTT);
        PrintMatrixContainer_COPY_PTT.Insert();
    end;

    procedure ClearPrintMatrixContainer(var PrintMatrixContainer_PTT: Record "BET FN Print Matrix Cntr Hdr" temporary; var PrintMatrixContainer_COPY_PTT: Record "BET FN Print Matrix Cntr Hdr" temporary)
    begin
        PrintMatrixContainer_PTT.Reset();
        PrintMatrixContainer_PTT.DeleteAll();
        PrintMatrixContainer_PTT.Reset();
        PrintMatrixContainer_PTT.Init();
        PrintMatrixContainer_PTT."Entry No." := PrintMatrixContainer_COPY_PTT."Entry No.";
        PrintMatrixContainer_PTT."Document Type" := PrintMatrixContainer_COPY_PTT."Document Type";
        PrintMatrixContainer_PTT."Document No." := PrintMatrixContainer_COPY_PTT."Document No.";
        PrintMatrixContainer_PTT.DocInfoCurrency := PrintMatrixContainer_COPY_PTT.DocInfoCurrency;  // muss Zeilenweise da sonst nicht im Druck
        PrintMatrixContainer_PTT.BuyFromSellToAdr_1 := 'X';
        PrintMatrixContainer_PTT.PayToBillToAdr_1 := 'X';
        PrintMatrixContainer_PTT.ShipToAdr_1 := 'X';
        PrintMatrixContainer_PTT.CompanyAdr_1 := 'X';
        PrintMatrixContainer_PTT.AdditionalInformation_1 := 'X';
        PrintMatrixContainer_PTT.Insert();
    end;

    procedure ClearCompanyPicture(var PrintMatrixContainer_PTT: Record "BET FN Print Matrix Cntr Hdr" temporary; var PrintMatrixContainer_COPY_PTT: Record "BET FN Print Matrix Cntr Hdr" temporary)
    begin
        Clear(PrintMatrixContainer_PTT.CompanyPicture);
        Clear(PrintMatrixContainer_COPY_PTT.CompanyPicture);
    end;

    procedure PageLoopPrintMatrixContainer(var PrintMatrixContainer_PTT: Record "BET FN Print Matrix Cntr Hdr" temporary; var PrintMatrixContainer_COPY_PTT: Record "BET FN Print Matrix Cntr Hdr" temporary)
    begin
        PrintMatrixContainer_PTT.Reset();
        PrintMatrixContainer_PTT.DeleteAll();
        PrintMatrixContainer_COPY_PTT.Get(1);
        PrintMatrixContainer_COPY_PTT.CalcFields(CompanyPicture);
        PrintMatrixContainer_PTT.Reset();
        PrintMatrixContainer_PTT.Init();
        PrintMatrixContainer_PTT.TransferFields(PrintMatrixContainer_COPY_PTT);
        PrintMatrixContainer_PTT.Insert();
    end;

    procedure SetAdditionalPurchaseInformation(var PrintMatrixContainer_PTT: Record "BET FN Print Matrix Cntr Hdr" temporary; PurchaseHeader_PT: Record "Purchase Header")
    var
        ShippingAgent_LT: Record "Shipping Agent";
        ShippingAgentTxt: Label 'Shipping Agent', MaxLength = 30;
        VATNoTxt: Label 'VAT No.', MaxLength = 30;
    begin
        PrintMatrixContainer_PTT.BuyFromSellToNo := PurchaseHeader_PT."Buy-from Vendor No.";
        PrintMatrixContainer_PTT.BuyFromSellToNo_Caption := CopyStr(PurchaseHeader_PT.FieldCaption("Buy-from Vendor No."), 1, MaxStrLen(PrintMatrixContainer_PTT.BuyFromSellToNo_Caption));
        PrintMatrixContainer_PTT.PayToBillToNo := PurchaseHeader_PT."Pay-to Vendor No.";
        PrintMatrixContainer_PTT.PayToBillToNo_Caption := CopyStr(PurchaseHeader_PT.FieldCaption("Pay-to Vendor No."), 1, MaxStrLen(PrintMatrixContainer_PTT.PayToBillToNo_Caption));
        PrintMatrixContainer_PTT.DocInfoDocumentDate := Format(PurchaseHeader_PT."Order Date", 0, 4);
        PrintMatrixContainer_PTT.DocInfoDocumentDate_Caption := CopyStr(PurchaseHeader_PT.FieldCaption("Order Date"), 1, MaxStrLen(PrintMatrixContainer_PTT.DocInfoDocumentDate_Caption));

        PrintMatrixContainer_PTT.DocInfoVAT_Caption := VATNoTxt;
        PrintMatrixContainer_PTT.DocInfoVAT := PurchaseHeader_PT."VAT Registration No.";
        if ShippingAgent_LT.Get(PurchaseHeader_PT."BET FN Shipping Agent Code") then;
        PrintMatrixContainer_PTT.DocInfoShipAgentName_Caption := ShippingAgentTxt;
        PrintMatrixContainer_PTT.DocInfoShipAgentName := ShippingAgent_LT.Name;
    end;

    procedure SetAdditionalPurchaseInvoiceInformation(var PrintMatrixContainer_PTT: Record "BET FN Print Matrix Cntr Hdr" temporary; PurchInvHeader_PT: Record "Purch. Inv. Header")
    var
        VatNoTxt: Label 'VAT No.', MaxLength = 30;
    begin
        PrintMatrixContainer_PTT.BuyFromSellToNo := PurchInvHeader_PT."Buy-from Vendor No.";
        PrintMatrixContainer_PTT.BuyFromSellToNo_Caption := CopyStr(PurchInvHeader_PT.FieldCaption("Buy-from Vendor No."), 1, MaxStrLen(PrintMatrixContainer_PTT.BuyFromSellToNo_Caption));
        PrintMatrixContainer_PTT.PayToBillToNo := PurchInvHeader_PT."Pay-to Vendor No.";
        PrintMatrixContainer_PTT.PayToBillToNo_Caption := CopyStr(PurchInvHeader_PT.FieldCaption("Pay-to Vendor No."), 1, MaxStrLen(PrintMatrixContainer_PTT.PayToBillToNo_Caption));
        PrintMatrixContainer_PTT.DocInfoDocumentDate := Format(PurchInvHeader_PT."Posting Date", 0, 4);
        PrintMatrixContainer_PTT.DocInfoDocumentDate_Caption := CopyStr(PurchInvHeader_PT.FieldCaption("Posting Date"), 1, MaxStrLen(PrintMatrixContainer_PTT.DocInfoDocumentDate_Caption));

        PrintMatrixContainer_PTT.DocInfoVAT_Caption := VatNoTxt;
        PrintMatrixContainer_PTT.DocInfoVAT := PurchInvHeader_PT."VAT Registration No.";
    end;

    procedure SetAdditionalPurchaseCrMemoInformation(var PrintMatrixContainer_PTT: Record "BET FN Print Matrix Cntr Hdr" temporary; PurchCrMemoHdr_PT: Record "Purch. Cr. Memo Hdr.")
    var
        VATNoTxt: Label 'VAT No.', MaxLength = 30;
    begin
        PrintMatrixContainer_PTT.BuyFromSellToNo := PurchCrMemoHdr_PT."Buy-from Vendor No.";
        PrintMatrixContainer_PTT.BuyFromSellToNo_Caption := CopyStr(PurchCrMemoHdr_PT.FieldCaption("Buy-from Vendor No."), 1, MaxStrLen(PrintMatrixContainer_PTT.BuyFromSellToNo_Caption));
        PrintMatrixContainer_PTT.PayToBillToNo := PurchCrMemoHdr_PT."Pay-to Vendor No.";
        PrintMatrixContainer_PTT.PayToBillToNo_Caption := CopyStr(PurchCrMemoHdr_PT.FieldCaption("Pay-to Vendor No."), 1, MaxStrLen(PrintMatrixContainer_PTT.PayToBillToNo_Caption));
        PrintMatrixContainer_PTT.DocInfoDocumentDate := Format(PurchCrMemoHdr_PT."Posting Date", 0, 4);
        PrintMatrixContainer_PTT.DocInfoDocumentDate_Caption := CopyStr(PurchCrMemoHdr_PT.FieldCaption("Posting Date"), 1, MaxStrLen(PrintMatrixContainer_PTT.DocInfoDocumentDate_Caption));

        PrintMatrixContainer_PTT.DocInfoVAT_Caption := VATNoTxt;
        PrintMatrixContainer_PTT.DocInfoVAT := PurchCrMemoHdr_PT."VAT Registration No.";
    end;

    [Obsolete('#36047 Pending removal - Removed as not used. If used please contact dev team. Has to be moved to commission app. (will be removed in 31.0)', '29.0')]
    procedure SetAdditionalSalesInformation(var PrintMatrixContainer_PTT: Record "BET FN Print Matrix Cntr Hdr" temporary; SalesHeader_PT: Record "Sales Header")
    var
#pragma warning disable AL0432
        Agent_LT: Record "BET FN Agent";
#pragma warning restore AL0432
        ShippingAgent_LT: Record "Shipping Agent";
        AgentTxt: Label 'Agent', MaxLength = 30;
        ReferenceTxt: Label 'Your reference', MaxLength = 30;
        ShippingAgentTxt: Label 'Shipping Agent', MaxLength = 30;
        VATNoTxt: Label 'VAT No.', MaxLength = 30;
    begin
        PrintMatrixContainer_PTT.BuyFromSellToNo := SalesHeader_PT."Sell-to Customer No.";
        PrintMatrixContainer_PTT.BuyFromSellToNo_Caption := CopyStr(SalesHeader_PT.FieldCaption("Sell-to Customer No."), 1, MaxStrLen(PrintMatrixContainer_PTT.BuyFromSellToNo_Caption));
        PrintMatrixContainer_PTT.PayToBillToNo := SalesHeader_PT."Bill-to Customer No.";
        PrintMatrixContainer_PTT.PayToBillToNo_Caption := CopyStr(SalesHeader_PT.FieldCaption("Bill-to Customer No."), 1, MaxStrLen(PrintMatrixContainer_PTT.PayToBillToNo_Caption));
        PrintMatrixContainer_PTT.DocInfoDocumentDate := Format(SalesHeader_PT."Order Date", 0, 4);
        PrintMatrixContainer_PTT.DocInfoDocumentDate_Caption := CopyStr(SalesHeader_PT.FieldCaption("Order Date"), 1, MaxStrLen(PrintMatrixContainer_PTT.DocInfoDocumentDate_Caption));

        PrintMatrixContainer_PTT.DocInfoVAT_Caption := VATNoTxt;
        PrintMatrixContainer_PTT.DocInfoVAT := SalesHeader_PT."VAT Registration No.";
        if ShippingAgent_LT.Get(SalesHeader_PT."Shipping Agent Code") then;
        PrintMatrixContainer_PTT.DocInfoShipAgentName_Caption := ShippingAgentTxt;
        PrintMatrixContainer_PTT.DocInfoShipAgentName := ShippingAgent_LT.Name;
        if SalesHeader_PT."BET FN Agent No" <> '' then begin
            Agent_LT.Get(SalesHeader_PT."BET FN Agent No");
            PrintMatrixContainer_PTT.DocInfoSalesAgentName := Agent_LT.Description;
            PrintMatrixContainer_PTT.DocInfoSalesAgentName_Caption := AgentTxt;
        end else begin
            PrintMatrixContainer_PTT.DocInfoSalesAgentName := '';
            PrintMatrixContainer_PTT.DocInfoSalesAgentName_Caption := '';
        end;
        if SalesHeader_PT."Your Reference" <> '' then begin
            PrintMatrixContainer_PTT.DocInfoYourReference_Caption := ReferenceTxt;
            PrintMatrixContainer_PTT.DocInfoYourReference := SalesHeader_PT."Your Reference";
        end else begin
            PrintMatrixContainer_PTT.DocInfoYourReference_Caption := '';
            PrintMatrixContainer_PTT.DocInfoYourReference := '';
        end;
    end;

    [Obsolete('#36047 Pending removal - Removed as not used. If used please contact dev team. Has to be moved to commission app. (will be removed in 31.0)', '29.0')]
    procedure SetAdditionalSalesInvoiceInformation(var PrintMatrixContainer_PTT: Record "BET FN Print Matrix Cntr Hdr" temporary; SalesInvoiceHeader_PT: Record "Sales Invoice Header")
    var
#pragma warning disable AL0432
        Agent_LT: Record "BET FN Agent";
#pragma warning restore AL0432
        ShippingAgent_LT: Record "Shipping Agent";
        AgentTxt: Label 'Agent', MaxLength = 30;
        ReferenceTxt: Label 'Your reference', MaxLength = 30;
        ShippingAgentTxt: Label 'Shipping Agent', MaxLength = 30;
        VATNoTxt: Label 'VAT No.', MaxLength = 30;
    begin
        PrintMatrixContainer_PTT.BuyFromSellToNo := SalesInvoiceHeader_PT."Sell-to Customer No.";
        PrintMatrixContainer_PTT.BuyFromSellToNo_Caption := CopyStr(SalesInvoiceHeader_PT.FieldCaption("Sell-to Customer No."), 1, MaxStrLen(PrintMatrixContainer_PTT.BuyFromSellToNo_Caption));
        PrintMatrixContainer_PTT.PayToBillToNo := SalesInvoiceHeader_PT."Bill-to Customer No.";
        PrintMatrixContainer_PTT.PayToBillToNo_Caption := CopyStr(SalesInvoiceHeader_PT.FieldCaption("Bill-to Customer No."), 1, MaxStrLen(PrintMatrixContainer_PTT.PayToBillToNo_Caption));
        PrintMatrixContainer_PTT.DocInfoDocumentDate := Format(SalesInvoiceHeader_PT."Posting Date", 0, 4);
        PrintMatrixContainer_PTT.DocInfoDocumentDate_Caption := CopyStr(SalesInvoiceHeader_PT.FieldCaption("Posting Date"), 1, MaxStrLen(PrintMatrixContainer_PTT.DocInfoDocumentDate_Caption));

        PrintMatrixContainer_PTT.DocInfoVAT_Caption := VATNoTxt;
        PrintMatrixContainer_PTT.DocInfoVAT := SalesInvoiceHeader_PT."VAT Registration No.";
        if ShippingAgent_LT.Get(SalesInvoiceHeader_PT."Shipping Agent Code") then;
        PrintMatrixContainer_PTT.DocInfoShipAgentName_Caption := ShippingAgentTxt;
        PrintMatrixContainer_PTT.DocInfoShipAgentName := ShippingAgent_LT.Name;
        if SalesInvoiceHeader_PT."BET FN Agent No" <> '' then begin
            Agent_LT.Get(SalesInvoiceHeader_PT."BET FN Agent No");
            PrintMatrixContainer_PTT.DocInfoSalesAgentName := Agent_LT.Description;
            PrintMatrixContainer_PTT.DocInfoSalesAgentName_Caption := AgentTxt;
        end else begin
            PrintMatrixContainer_PTT.DocInfoSalesAgentName := '';
            PrintMatrixContainer_PTT.DocInfoSalesAgentName_Caption := '';
        end;
        if SalesInvoiceHeader_PT."Your Reference" <> '' then begin
            PrintMatrixContainer_PTT.DocInfoYourReference_Caption := ReferenceTxt;
            PrintMatrixContainer_PTT.DocInfoYourReference := SalesInvoiceHeader_PT."Your Reference";
        end else begin
            PrintMatrixContainer_PTT.DocInfoYourReference_Caption := '';
            PrintMatrixContainer_PTT.DocInfoYourReference := '';
        end;
    end;

    [Obsolete('#36047 Pending removal - Removed as not used. If used please contact dev team. Has to be moved to commission app. (will be removed in 31.0)', '29.0')]
    procedure SetAdditionalSalesCrMemoInformation(var PrintMatrixContainer_PTT: Record "BET FN Print Matrix Cntr Hdr" temporary; SalesCrMemoHeader_PT: Record "Sales Cr.Memo Header")
    var
#pragma warning disable AL0432
        Agent_LT: Record "BET FN Agent";
#pragma warning restore AL0432
        AgentTxt: Label 'Agent', MaxLength = 30;
        ReferenceTxt: Label 'Your reference', MaxLength = 30;
        VATNoTxt: Label 'VAT No.', MaxLength = 30;
    begin
        PrintMatrixContainer_PTT.BuyFromSellToNo := SalesCrMemoHeader_PT."Sell-to Customer No.";
        PrintMatrixContainer_PTT.BuyFromSellToNo_Caption := CopyStr(SalesCrMemoHeader_PT.FieldCaption("Sell-to Customer No."), 1, MaxStrLen(PrintMatrixContainer_PTT.BuyFromSellToNo_Caption));
        PrintMatrixContainer_PTT.PayToBillToNo := SalesCrMemoHeader_PT."Bill-to Customer No.";
        PrintMatrixContainer_PTT.PayToBillToNo_Caption := CopyStr(SalesCrMemoHeader_PT.FieldCaption("Bill-to Customer No."), 1, MaxStrLen(PrintMatrixContainer_PTT.PayToBillToNo_Caption));
        PrintMatrixContainer_PTT.DocInfoDocumentDate := Format(SalesCrMemoHeader_PT."Posting Date", 0, 4);
        PrintMatrixContainer_PTT.DocInfoDocumentDate_Caption := CopyStr(SalesCrMemoHeader_PT.FieldCaption("Posting Date"), 1, MaxStrLen(PrintMatrixContainer_PTT.DocInfoDocumentDate_Caption));

        PrintMatrixContainer_PTT.DocInfoVAT_Caption := VATNoTxt;
        PrintMatrixContainer_PTT.DocInfoVAT := SalesCrMemoHeader_PT."VAT Registration No.";
        if SalesCrMemoHeader_PT."BET FN Agent No" <> '' then begin
            Agent_LT.Get(SalesCrMemoHeader_PT."BET FN Agent No");
            PrintMatrixContainer_PTT.DocInfoSalesAgentName := Agent_LT.Description;
            PrintMatrixContainer_PTT.DocInfoSalesAgentName_Caption := AgentTxt;
        end else begin
            PrintMatrixContainer_PTT.DocInfoSalesAgentName := '';
            PrintMatrixContainer_PTT.DocInfoSalesAgentName_Caption := '';
        end;
        if SalesCrMemoHeader_PT."Your Reference" <> '' then begin
            PrintMatrixContainer_PTT.DocInfoYourReference_Caption := ReferenceTxt;
            PrintMatrixContainer_PTT.DocInfoYourReference := SalesCrMemoHeader_PT."Your Reference";
        end else begin
            PrintMatrixContainer_PTT.DocInfoYourReference_Caption := '';
            PrintMatrixContainer_PTT.DocInfoYourReference := '';
        end;
    end;

    [Obsolete('#36047 Pending removal - Removed as not used. If used please contact dev team. Has to be moved to commission app. (will be removed in 31.0)', '29.0')]
    procedure SetAdditionalSalesShipmentInformation(var PrintMatrixContainer_PTT: Record "BET FN Print Matrix Cntr Hdr" temporary; SalesShipmentHeader_PT: Record "Sales Shipment Header")
    var
#pragma warning disable AL0432
        Agent_LT: Record "BET FN Agent";
#pragma warning restore AL0432
        ShippingAgent_LT: Record "Shipping Agent";
        AgentTxt: Label 'Agent', MaxLength = 30;
        ReferenceTxt: Label 'Your reference', MaxLength = 30;
        ShippingAgentTxt: Label 'Shipping Agent', MaxLength = 30;
        VATNoTxt: Label 'VAT No.', MaxLength = 30;
    begin
        PrintMatrixContainer_PTT.BuyFromSellToNo := SalesShipmentHeader_PT."Sell-to Customer No.";
        PrintMatrixContainer_PTT.BuyFromSellToNo_Caption := CopyStr(SalesShipmentHeader_PT.FieldCaption("Sell-to Customer No."), 1, MaxStrLen(PrintMatrixContainer_PTT.BuyFromSellToNo_Caption));
        PrintMatrixContainer_PTT.PayToBillToNo := SalesShipmentHeader_PT."Bill-to Customer No.";
        PrintMatrixContainer_PTT.PayToBillToNo_Caption := CopyStr(SalesShipmentHeader_PT.FieldCaption("Bill-to Customer No."), 1, MaxStrLen(PrintMatrixContainer_PTT.PayToBillToNo_Caption));
        PrintMatrixContainer_PTT.DocInfoDocumentDate := Format(SalesShipmentHeader_PT."Posting Date", 0, 4);
        PrintMatrixContainer_PTT.DocInfoDocumentDate_Caption := CopyStr(SalesShipmentHeader_PT.FieldCaption("Posting Date"), 1, MaxStrLen(PrintMatrixContainer_PTT.DocInfoDocumentDate_Caption));

        PrintMatrixContainer_PTT.DocInfoVAT_Caption := VATNoTxt;
        PrintMatrixContainer_PTT.DocInfoVAT := SalesShipmentHeader_PT."VAT Registration No.";
        if ShippingAgent_LT.Get(SalesShipmentHeader_PT."Shipping Agent Code") then;
        PrintMatrixContainer_PTT.DocInfoShipAgentName_Caption := ShippingAgentTxt;
        PrintMatrixContainer_PTT.DocInfoShipAgentName := ShippingAgent_LT.Name;
        if SalesShipmentHeader_PT."BET FN Agent No" <> '' then begin
            Agent_LT.Get(SalesShipmentHeader_PT."BET FN Agent No");
            PrintMatrixContainer_PTT.DocInfoSalesAgentName := Agent_LT.Description;
            PrintMatrixContainer_PTT.DocInfoSalesAgentName_Caption := AgentTxt;
        end else begin
            PrintMatrixContainer_PTT.DocInfoSalesAgentName := '';
            PrintMatrixContainer_PTT.DocInfoSalesAgentName_Caption := '';
        end;
        if SalesShipmentHeader_PT."Your Reference" <> '' then begin
            PrintMatrixContainer_PTT.DocInfoYourReference_Caption := ReferenceTxt;
            PrintMatrixContainer_PTT.DocInfoYourReference := SalesShipmentHeader_PT."Your Reference";
        end else begin
            PrintMatrixContainer_PTT.DocInfoYourReference_Caption := '';
            PrintMatrixContainer_PTT.DocInfoYourReference := '';
        end;
    end;
}

