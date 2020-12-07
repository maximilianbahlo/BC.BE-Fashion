/// <summary>
/// [helper]
/// Modules: 
/// </summary>
table 5079412 "BET FN Print Matrix Cntr Hdr"
{
    Caption = 'Print Matrix Container Header';

    fields
    {
        field(1; "Entry No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Entry No.';
        }
        field(2; "Document Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Document Type';
            OptionCaption = 'Quote,Order,Invoice,Credit Memo,Blanket Order,Return Order,Shipment';
            OptionMembers = Quote,"Order",Invoice,"Credit Memo","Blanket Order","Return Order",Shipment;
        }
        field(3; "Document No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Document No.';
        }
        field(4; DocInfoPageCaption; Text[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Page';
        }
        field(5; DocInfoDocument_Caption; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Caption of Document';
        }
        field(6; DocInfoNo_Caption; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Caption of Document No.';
        }
        field(9; DocInfoCurrency; Text[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Currency';
        }
        field(10; DocInfoPaymentTerms_Caption; Text[50])
        {
            DataClassification = CustomerContent;
        }
        field(11; DocInfoPaymentTerms; Text[50])
        {
            DataClassification = CustomerContent;
        }
        field(12; DocInfoShipmentMethod_Caption; Text[50])
        {
            DataClassification = CustomerContent;
        }
        field(13; DocInfoShipmentMethod; Text[50])
        {
            DataClassification = CustomerContent;
        }
        field(14; DocInfoDocumentDate; Text[20])
        {
            DataClassification = CustomerContent;
        }
        field(15; DocInfoVAT_Caption; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Caption for UST ID No. Receiver';
        }
        field(16; DocInfoVAT; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'UST ID No. Receiver';
        }
        field(17; DocInfoShipAgentName_Caption; Text[30])
        {
            DataClassification = CustomerContent;
        }
        field(18; DocInfoShipAgentName; Text[50])
        {
            DataClassification = CustomerContent;
        }
        field(19; DocInfoDocumentDate_Caption; Text[20])
        {
            DataClassification = CustomerContent;
        }
        field(20; DocInfoSalesAgentName_Caption; Text[30])
        {
            DataClassification = CustomerContent;
        }
        field(21; DocInfoSalesAgentName; Text[50])
        {
            DataClassification = CustomerContent;
        }
        field(22; DocInfoYourReference_Caption; Text[30])
        {
            DataClassification = CustomerContent;
        }
        field(23; DocInfoYourReference; Text[50])
        {
            DataClassification = CustomerContent;
        }
        field(101; BuyFromSellToAdr_1; Text[50])
        {
            DataClassification = CustomerContent;
        }
        field(102; BuyFromSellToAdr_2; Text[50])
        {
            DataClassification = CustomerContent;
        }
        field(103; BuyFromSellToAdr_3; Text[50])
        {
            DataClassification = CustomerContent;
        }
        field(104; BuyFromSellToAdr_4; Text[50])
        {
            DataClassification = CustomerContent;
        }
        field(105; BuyFromSellToAdr_5; Text[50])
        {
            DataClassification = CustomerContent;
        }
        field(106; BuyFromSellToAdr_6; Text[50])
        {
            DataClassification = CustomerContent;
        }
        field(107; BuyFromSellToAdr_7; Text[50])
        {
            DataClassification = CustomerContent;
        }
        field(108; BuyFromSellToAdr_8; Text[50])
        {
            DataClassification = CustomerContent;
        }
        field(109; BuyFromSellToNo; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(110; BuyFromSellToNo_Caption; Text[30])
        {
            DataClassification = CustomerContent;
        }
        field(111; PayToBillToAdr_1; Text[50])
        {
            DataClassification = CustomerContent;
        }
        field(112; PayToBillToAdr_2; Text[50])
        {
            DataClassification = CustomerContent;
        }
        field(113; PayToBillToAdr_3; Text[50])
        {
            DataClassification = CustomerContent;
        }
        field(114; PayToBillToAdr_4; Text[50])
        {
            DataClassification = CustomerContent;
        }
        field(115; PayToBillToAdr_5; Text[50])
        {
            DataClassification = CustomerContent;
        }
        field(116; PayToBillToAdr_6; Text[50])
        {
            DataClassification = CustomerContent;
        }
        field(117; PayToBillToAdr_7; Text[50])
        {
            DataClassification = CustomerContent;
        }
        field(118; PayToBillToAdr_8; Text[50])
        {
            DataClassification = CustomerContent;
        }
        field(119; PayToBillToNo; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(120; PayToBillToNo_Caption; Text[30])
        {
            DataClassification = CustomerContent;
        }
        field(121; ShipToAdr_1; Text[50])
        {
            DataClassification = CustomerContent;
        }
        field(122; ShipToAdr_2; Text[50])
        {
            DataClassification = CustomerContent;
        }
        field(123; ShipToAdr_3; Text[50])
        {
            DataClassification = CustomerContent;
        }
        field(124; ShipToAdr_4; Text[50])
        {
            DataClassification = CustomerContent;
        }
        field(125; ShipToAdr_5; Text[50])
        {
            DataClassification = CustomerContent;
        }
        field(126; ShipToAdr_6; Text[50])
        {
            DataClassification = CustomerContent;
        }
        field(127; ShipToAdr_7; Text[50])
        {
            DataClassification = CustomerContent;
        }
        field(128; ShipToAdr_8; Text[50])
        {
            DataClassification = CustomerContent;
        }
        field(129; ShipToNo; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(130; ShipToNo_Caption; Text[30])
        {
            DataClassification = CustomerContent;
        }
        field(201; CompanyAdr_1; Text[50])
        {
            DataClassification = CustomerContent;
        }
        field(202; CompanyAdr_2; Text[50])
        {
            DataClassification = CustomerContent;
        }
        field(203; CompanyAdr_3; Text[50])
        {
            DataClassification = CustomerContent;
        }
        field(204; CompanyAdr_4; Text[50])
        {
            DataClassification = CustomerContent;
        }
        field(205; CompanyAdr_5; Text[50])
        {
            DataClassification = CustomerContent;
        }
        field(206; CompanyAdr_6; Text[50])
        {
            DataClassification = CustomerContent;
        }
        field(207; CompanyAdr_7; Text[50])
        {
            DataClassification = CustomerContent;
        }
        field(208; CompanyAdr_8; Text[50])
        {
            DataClassification = CustomerContent;
        }
        field(209; CompanyPhone; Text[30])
        {
            DataClassification = CustomerContent;
        }
        field(210; CompanyPhone_Caption; Text[50])
        {
            DataClassification = CustomerContent;
        }
        field(211; CompanyFax; Text[30])
        {
            DataClassification = CustomerContent;
        }
        field(212; CompanyFax_Caption; Text[50])
        {
            DataClassification = CustomerContent;
        }
        field(213; CompanyVAT; Text[20])
        {
            DataClassification = CustomerContent;
        }
        field(214; CompanyVAT_Caption; Text[50])
        {
            DataClassification = CustomerContent;
        }
        field(215; CompanyBankName; Text[100])
        {
            DataClassification = CustomerContent;
        }
        field(216; CompanyBankName_Caption; Text[50])
        {
            DataClassification = CustomerContent;
        }
        field(217; CompanyBankAccNo; Text[30])
        {
            DataClassification = CustomerContent;
        }
        field(218; CompanyBankAccNo_Caption; Text[50])
        {
            DataClassification = CustomerContent;
        }
        field(219; CompanyBankBranchNo; Text[20])
        {
            DataClassification = CustomerContent;
        }
        field(220; CompanyBankBranchNo_Caption; Text[50])
        {
            DataClassification = CustomerContent;
        }
        field(221; CompanyCEO_1; Text[1])
        {
            DataClassification = CustomerContent;
        }
        field(222; CompanyCEO_2; Text[1])
        {
            DataClassification = CustomerContent;
        }
        field(223; CompanyCEO_3; Text[1])
        {
            DataClassification = CustomerContent;
        }
        field(224; CompanyCEO_Caption; Text[30])
        {
            DataClassification = CustomerContent;
        }
        field(225; CompanyPicture; BLOB)
        {
            DataClassification = CustomerContent;
        }
        field(226; CompanyHomePage; Text[80])
        {
            DataClassification = CustomerContent;
        }
        field(227; CompanyHomePage_Caption; Text[30])
        {
            DataClassification = CustomerContent;
        }
        field(228; "CompanyE-Mail"; Text[80])
        {
            DataClassification = CustomerContent;
        }
        field(229; "CompanyE-Mail_Caption"; Text[30])
        {
            DataClassification = CustomerContent;
        }
        field(301; AdditionalInformation_1; Text[30])
        {
            DataClassification = CustomerContent;
        }
        field(302; AdditionalInformation_2; Text[30])
        {
            DataClassification = CustomerContent;
        }
        field(303; AdditionalInformation_3; Text[30])
        {
            DataClassification = CustomerContent;
        }
        field(304; AdditionalInformation_4; Text[30])
        {
            DataClassification = CustomerContent;
        }
        field(305; AdditionalInformation_5; Text[30])
        {
            DataClassification = CustomerContent;
        }
        field(306; AdditionalInformation_6; Text[30])
        {
            DataClassification = CustomerContent;
        }
        field(307; AdditionalInformation_7; Text[30])
        {
            DataClassification = CustomerContent;
        }
        field(308; AdditionalInformation_8; Text[30])
        {
            DataClassification = CustomerContent;
        }
        field(309; AdditionalInformation_9; Text[30])
        {
            DataClassification = CustomerContent;
        }
        field(310; AdditionalInformation_10; Text[30])
        {
            DataClassification = CustomerContent;
        }
        field(311; AdditionalInformation_11; Text[30])
        {
            DataClassification = CustomerContent;
        }
        field(312; AdditionalInformation_12; Text[30])
        {
            DataClassification = CustomerContent;
        }
        field(313; AdditionalInformation_13; Text[30])
        {
            DataClassification = CustomerContent;
        }
        field(314; AdditionalInformation_14; Text[30])
        {
            DataClassification = CustomerContent;
        }
        field(315; AdditionalInformation_15; Text[30])
        {
            DataClassification = CustomerContent;
        }
        field(316; AdditionalInformation_16; Text[30])
        {
            DataClassification = CustomerContent;
        }
        field(317; AdditionalInformation_17; Text[30])
        {
            DataClassification = CustomerContent;
        }
        field(318; AdditionalInformation_18; Text[30])
        {
            DataClassification = CustomerContent;
        }
        field(319; AdditionalInformation_19; Text[30])
        {
            DataClassification = CustomerContent;
        }
        field(320; AdditionalInformation_20; Text[30])
        {
            DataClassification = CustomerContent;
        }
        field(321; AdditionalInformation_21; Text[30])
        {
            DataClassification = CustomerContent;
        }
        field(322; AdditionalInformation_22; Text[30])
        {
            DataClassification = CustomerContent;
        }
        field(323; AdditionalInformation_23; Text[30])
        {
            DataClassification = CustomerContent;
        }
        field(324; AdditionalInformation_24; Text[30])
        {
            DataClassification = CustomerContent;
        }
        field(351; AdditionalInformation_Date_1; Date)
        {
            DataClassification = CustomerContent;
        }
        field(352; AdditionalInformation_Date_2; Date)
        {
            DataClassification = CustomerContent;
        }
        field(353; AdditionalInformation_Date_3; Date)
        {
            DataClassification = CustomerContent;
        }
        field(354; AdditionalInformation_Date_4; Date)
        {
            DataClassification = CustomerContent;
        }
        field(355; AdditionalInformation_Date_5; Date)
        {
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; "Entry No.")
        {
            Clustered = true;
            MaintainSIFTIndex = false;
        }
    }

    fieldgroups
    {
    }

    [Scope('OnPrem')]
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

    [Scope('OnPrem')]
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

    [Scope('OnPrem')]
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

    [Scope('OnPrem')]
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

    [Scope('OnPrem')]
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

    [Scope('OnPrem')]
    procedure SetCompanyInformation(var PrintMatrixContainer_PTT: Record "BET FN Print Matrix Cntr Hdr" temporary)
    var
        CompanyInformation_LT: Record "Company Information";
        FormatAddress_LC: Codeunit "Format Address";
        Company_L: array[8] of Text[80];
        TelTxt: Label 'Tel.:';
        FaxNoTxt: Label 'Fax No.';
        VATNoTxt: Label 'Ust ID number:';
        BankNameTxt: Label 'Bank Name';
        BankBranchNoTxt: Label 'Bank Branch No.';
        BankAccountNoTxt: Label 'Bank Account No.';
        ManagingDirectorTxt: Label 'Managing Director';
        WebTxt: Label 'Web:';
        EmailTxt: Label 'E-Mail:';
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
        PrintMatrixContainer_PTT.CompanyHomePage := CompanyInformation_LT."Home Page";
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

    [Scope('OnPrem')]
    procedure CopyPrintMatrixContainer(var PrintMatrixContainer_PTT: Record "BET FN Print Matrix Cntr Hdr" temporary; var PrintMatrixContainer_COPY_PTT: Record "BET FN Print Matrix Cntr Hdr" temporary)
    begin
        PrintMatrixContainer_COPY_PTT.Reset();
        PrintMatrixContainer_COPY_PTT.Init();
        PrintMatrixContainer_COPY_PTT.TransferFields(PrintMatrixContainer_PTT);
        PrintMatrixContainer_COPY_PTT.Insert();
    end;

    [Scope('OnPrem')]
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

    [Scope('OnPrem')]
    procedure ClearCompanyPicture(var PrintMatrixContainer_PTT: Record "BET FN Print Matrix Cntr Hdr" temporary; var PrintMatrixContainer_COPY_PTT: Record "BET FN Print Matrix Cntr Hdr" temporary)
    begin
        Clear(PrintMatrixContainer_PTT.CompanyPicture);
        Clear(PrintMatrixContainer_COPY_PTT.CompanyPicture);
    end;

    [Scope('OnPrem')]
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

    [Scope('OnPrem')]
    procedure SetAdditionalPurchaseInformation(var PrintMatrixContainer_PTT: Record "BET FN Print Matrix Cntr Hdr" temporary; PurchaseHeader_PT: Record "Purchase Header")
    var
        ShippingAgent_LT: Record "Shipping Agent";
        VATNoTxt: Label 'VAT No.';
        ShippingAgentTxt: Label 'Shipping Agent';
    begin
        PrintMatrixContainer_PTT.BuyFromSellToNo := PurchaseHeader_PT."Buy-from Vendor No.";
        PrintMatrixContainer_PTT.BuyFromSellToNo_Caption := PurchaseHeader_PT.FieldCaption("Buy-from Vendor No.");
        PrintMatrixContainer_PTT.PayToBillToNo := PurchaseHeader_PT."Pay-to Vendor No.";
        PrintMatrixContainer_PTT.PayToBillToNo_Caption := PurchaseHeader_PT.FieldCaption("Pay-to Vendor No.");
        PrintMatrixContainer_PTT.DocInfoDocumentDate := Format(PurchaseHeader_PT."Order Date", 0, 4);
        PrintMatrixContainer_PTT.DocInfoDocumentDate_Caption := PurchaseHeader_PT.FieldCaption("Order Date");

        PrintMatrixContainer_PTT.DocInfoVAT_Caption := VATNoTxt;
        PrintMatrixContainer_PTT.DocInfoVAT := PurchaseHeader_PT."VAT Registration No.";
        if ShippingAgent_LT.Get(PurchaseHeader_PT."BET FN Shipping Agent Code") then;
        PrintMatrixContainer_PTT.DocInfoShipAgentName_Caption := ShippingAgentTxt;
        PrintMatrixContainer_PTT.DocInfoShipAgentName := ShippingAgent_LT.Name;
    end;

    [Scope('OnPrem')]
    procedure SetAdditionalPurchaseInvoiceInformation(var PrintMatrixContainer_PTT: Record "BET FN Print Matrix Cntr Hdr" temporary; PurchInvHeader_PT: Record "Purch. Inv. Header")
    var
        VatNoTxt: Label 'VAT No.';
    begin
        PrintMatrixContainer_PTT.BuyFromSellToNo := PurchInvHeader_PT."Buy-from Vendor No.";
        PrintMatrixContainer_PTT.BuyFromSellToNo_Caption := PurchInvHeader_PT.FieldCaption("Buy-from Vendor No.");
        PrintMatrixContainer_PTT.PayToBillToNo := PurchInvHeader_PT."Pay-to Vendor No.";
        PrintMatrixContainer_PTT.PayToBillToNo_Caption := PurchInvHeader_PT.FieldCaption("Pay-to Vendor No.");
        PrintMatrixContainer_PTT.DocInfoDocumentDate := Format(PurchInvHeader_PT."Posting Date", 0, 4);
        PrintMatrixContainer_PTT.DocInfoDocumentDate_Caption := PurchInvHeader_PT.FieldCaption("Posting Date");

        PrintMatrixContainer_PTT.DocInfoVAT_Caption := VatNoTxt;
        PrintMatrixContainer_PTT.DocInfoVAT := PurchInvHeader_PT."VAT Registration No.";
    end;

    [Scope('OnPrem')]
    procedure SetAdditionalPurchaseCrMemoInformation(var PrintMatrixContainer_PTT: Record "BET FN Print Matrix Cntr Hdr" temporary; PurchCrMemoHdr_PT: Record "Purch. Cr. Memo Hdr.")
    var
        VATNoTxt: Label 'VAT No.';
    begin
        PrintMatrixContainer_PTT.BuyFromSellToNo := PurchCrMemoHdr_PT."Buy-from Vendor No.";
        PrintMatrixContainer_PTT.BuyFromSellToNo_Caption := PurchCrMemoHdr_PT.FieldCaption("Buy-from Vendor No.");
        PrintMatrixContainer_PTT.PayToBillToNo := PurchCrMemoHdr_PT."Pay-to Vendor No.";
        PrintMatrixContainer_PTT.PayToBillToNo_Caption := PurchCrMemoHdr_PT.FieldCaption("Pay-to Vendor No.");
        PrintMatrixContainer_PTT.DocInfoDocumentDate := Format(PurchCrMemoHdr_PT."Posting Date", 0, 4);
        PrintMatrixContainer_PTT.DocInfoDocumentDate_Caption := PurchCrMemoHdr_PT.FieldCaption("Posting Date");

        PrintMatrixContainer_PTT.DocInfoVAT_Caption := VATNoTxt;
        PrintMatrixContainer_PTT.DocInfoVAT := PurchCrMemoHdr_PT."VAT Registration No.";
    end;

    [Scope('OnPrem')]
    procedure SetAdditionalSalesInformation(var PrintMatrixContainer_PTT: Record "BET FN Print Matrix Cntr Hdr" temporary; SalesHeader_PT: Record "Sales Header")
    var
        ShippingAgent_LT: Record "Shipping Agent";
        Agent_LT: Record "BET FN Agent";
        AgentTxt: Label 'Agent';
        ReferenceTxt: Label 'Your reference';
        VATNoTxt: Label 'VAT No.';
        ShippingAgentTxt: Label 'Shipping Agent';
    begin
        PrintMatrixContainer_PTT.BuyFromSellToNo := SalesHeader_PT."Sell-to Customer No.";
        PrintMatrixContainer_PTT.BuyFromSellToNo_Caption := SalesHeader_PT.FieldCaption("Sell-to Customer No.");
        PrintMatrixContainer_PTT.PayToBillToNo := SalesHeader_PT."Bill-to Customer No.";
        PrintMatrixContainer_PTT.PayToBillToNo_Caption := SalesHeader_PT.FieldCaption("Bill-to Customer No.");
        PrintMatrixContainer_PTT.DocInfoDocumentDate := Format(SalesHeader_PT."Order Date", 0, 4);
        PrintMatrixContainer_PTT.DocInfoDocumentDate_Caption := SalesHeader_PT.FieldCaption("Order Date");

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

    [Scope('OnPrem')]
    procedure SetAdditionalSalesInvoiceInformation(var PrintMatrixContainer_PTT: Record "BET FN Print Matrix Cntr Hdr" temporary; SalesInvoiceHeader_PT: Record "Sales Invoice Header")
    var
        ShippingAgent_LT: Record "Shipping Agent";
        Agent_LT: Record "BET FN Agent";
        AgentTxt: Label 'Agent';
        ReferenceTxt: Label 'Your reference';
        VATNoTxt: Label 'VAT No.';
        ShippingAgentTxt: Label 'Shipping Agent';
    begin
        PrintMatrixContainer_PTT.BuyFromSellToNo := SalesInvoiceHeader_PT."Sell-to Customer No.";
        PrintMatrixContainer_PTT.BuyFromSellToNo_Caption := SalesInvoiceHeader_PT.FieldCaption("Sell-to Customer No.");
        PrintMatrixContainer_PTT.PayToBillToNo := SalesInvoiceHeader_PT."Bill-to Customer No.";
        PrintMatrixContainer_PTT.PayToBillToNo_Caption := SalesInvoiceHeader_PT.FieldCaption("Bill-to Customer No.");
        PrintMatrixContainer_PTT.DocInfoDocumentDate := Format(SalesInvoiceHeader_PT."Posting Date", 0, 4);
        PrintMatrixContainer_PTT.DocInfoDocumentDate_Caption := SalesInvoiceHeader_PT.FieldCaption("Posting Date");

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

    [Scope('OnPrem')]
    procedure SetAdditionalSalesCrMemoInformation(var PrintMatrixContainer_PTT: Record "BET FN Print Matrix Cntr Hdr" temporary; SalesCrMemoHeader_PT: Record "Sales Cr.Memo Header")
    var
        Agent_LT: Record "BET FN Agent";
        AgentTxt: Label 'Agent';
        ReferenceTxt: Label 'Your reference';
        VATNoTxt: Label 'VAT No.';
    begin
        PrintMatrixContainer_PTT.BuyFromSellToNo := SalesCrMemoHeader_PT."Sell-to Customer No.";
        PrintMatrixContainer_PTT.BuyFromSellToNo_Caption := SalesCrMemoHeader_PT.FieldCaption("Sell-to Customer No.");
        PrintMatrixContainer_PTT.PayToBillToNo := SalesCrMemoHeader_PT."Bill-to Customer No.";
        PrintMatrixContainer_PTT.PayToBillToNo_Caption := SalesCrMemoHeader_PT.FieldCaption("Bill-to Customer No.");
        PrintMatrixContainer_PTT.DocInfoDocumentDate := Format(SalesCrMemoHeader_PT."Posting Date", 0, 4);
        PrintMatrixContainer_PTT.DocInfoDocumentDate_Caption := SalesCrMemoHeader_PT.FieldCaption("Posting Date");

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

    [Scope('OnPrem')]
    procedure SetAdditionalSalesShipmentInformation(var PrintMatrixContainer_PTT: Record "BET FN Print Matrix Cntr Hdr" temporary; SalesShipmentHeader_PT: Record "Sales Shipment Header")
    var
        ShippingAgent_LT: Record "Shipping Agent";
        Agent_LT: Record "BET FN Agent";
        AgentTxt: Label 'Agent';
        ReferenceTxt: Label 'Your reference';
        VATNoTxt: Label 'VAT No.';
        ShippingAgentTxt: Label 'Shipping Agent';
    begin
        PrintMatrixContainer_PTT.BuyFromSellToNo := SalesShipmentHeader_PT."Sell-to Customer No.";
        PrintMatrixContainer_PTT.BuyFromSellToNo_Caption := SalesShipmentHeader_PT.FieldCaption("Sell-to Customer No.");
        PrintMatrixContainer_PTT.PayToBillToNo := SalesShipmentHeader_PT."Bill-to Customer No.";
        PrintMatrixContainer_PTT.PayToBillToNo_Caption := SalesShipmentHeader_PT.FieldCaption("Bill-to Customer No.");
        PrintMatrixContainer_PTT.DocInfoDocumentDate := Format(SalesShipmentHeader_PT."Posting Date", 0, 4);
        PrintMatrixContainer_PTT.DocInfoDocumentDate_Caption := SalesShipmentHeader_PT.FieldCaption("Posting Date");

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

