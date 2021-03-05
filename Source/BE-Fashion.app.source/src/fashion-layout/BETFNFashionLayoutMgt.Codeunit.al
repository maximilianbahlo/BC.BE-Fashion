/// <summary>
/// [fashion-layout]
/// Modules: 
/// </summary>
codeunit 5407727 "BET FN Fashion Layout Mgt"
{
    // beterna LS 05.06.2018 : Erstellt (für Fußzeilen im Belegdruck)
    // beterna LS 15.06.2018 : Erweitert und umbenannt (Belegdruck allgemein)
    // beterna LS 19.06.2018 : Fkt. SetTotalLabels übernommen und angepasst
    // beterna LS 25.06.2018 : Fkt. GetItemNo aus Reports ausgelagert


    trigger OnRun()
    begin
    end;

    var
        PurchaserTxt: Label 'Purchaser';
        SalespersonTxt: Label 'Salesperson';
        TotalTxt: Label 'Total %1', Comment = '%1 = Currency Code';
        TotalInclVATTxt: Label 'Total %1 Incl. VAT', Comment = '%1 = Currency Code';
        TotalExclVATTxt: Label 'Total %1 Excl. VAT', Comment = '%1 = Currency Code';

    procedure SetLogoPosition(LogoPosition: Option "No Logo",Left,Center,Right; var CompanyInfoLeft: Record "Company Information"; var CompanyInfoCenter: Record "Company Information"; var CompanyInfoRight: Record "Company Information")
    begin
        case LogoPosition of
            LogoPosition::Left:
                begin
                    CompanyInfoLeft.Get();
                    CompanyInfoLeft.CalcFields(Picture);
                end;
            LogoPosition::Center:
                begin
                    CompanyInfoCenter.Get();
                    CompanyInfoCenter.CalcFields(Picture);
                end;
            LogoPosition::Right:
                begin
                    CompanyInfoRight.Get();
                    CompanyInfoRight.CalcFields(Picture);
                end;
        end;
    end;

    procedure SetTotalLabels(CurrencyCode: Code[10]; var TotalText: Text[50]; var TotalInclVATText: Text[50]; var TotalExclVATText: Text[50]; var NewCurrencyCode_P: Code[10])
    var
        GLSetup: Record "General Ledger Setup";
    begin
        if CurrencyCode = '' then begin
            GLSetup.Get();
            GLSetup.TestField("LCY Code");
            TotalText := StrSubstNo(TotalTxt, GLSetup."LCY Code");
            TotalInclVATText := StrSubstNo(TotalInclVATTxt, GLSetup."LCY Code");
            TotalExclVATText := StrSubstNo(TotalExclVATTxt, GLSetup."LCY Code");
            NewCurrencyCode_P := GLSetup."LCY Code";  //beterna LS 19.06.2018
        end else begin
            TotalText := StrSubstNo(TotalTxt, CurrencyCode);
            TotalInclVATText := StrSubstNo(TotalInclVATTxt, CurrencyCode);
            TotalExclVATText := StrSubstNo(TotalExclVATTxt, CurrencyCode);
            NewCurrencyCode_P := CurrencyCode;  //beterna LS 19.06.2018
        end;
    end;

    procedure SetPurchaser(var SalespersonPurchaser: Record "Salesperson/Purchaser"; "Code": Code[20]; var PurchaserText: Text[50])
    begin
        if (Code <> '') and SalespersonPurchaser.Get(Code) then begin
            PurchaserText := PurchaserTxt;
        end else begin
            SalespersonPurchaser.Init();
            PurchaserText := '';
        end;
    end;

    procedure SetSalesPerson(var SalespersonPurchaser: Record "Salesperson/Purchaser"; "Code": Code[20]; var SalesPersonText: Text[50])
    begin
        if (Code <> '') and SalespersonPurchaser.Get(Code) then begin
            SalesPersonText := SalespersonTxt;
        end else begin
            SalespersonPurchaser.Init();
            SalesPersonText := '';
        end;
    end;

    procedure GetItemNo(ItemNo_P: Code[20]): Code[20]
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
        Item_LT: Record Item;
    begin
        //beterna LS 25.06.2018
        if not FashionSetup_LT.Get() then
            exit(ItemNo_P);

        if not Item_LT.Get(ItemNo_P) then
            exit(ItemNo_P);

        if FashionSetup_LT."Use Item No. 2 in Reports" then
            exit(Item_LT."No. 2");

        exit(ItemNo_P);
    end;

    local procedure GetDocumentFooter(ReportID_P: Integer; Language_P: Code[10]; Country_P: Code[10]; var TextArray_P: array[4, 4] of Text[50])
    var
        DocumentFooterSetup_LT: Record "BET FN Document Footer Setup";
    begin
        Clear(TextArray_P);

        DocumentFooterSetup_LT.Reset();
        DocumentFooterSetup_LT.SetFilter("Report ID", '%1|%2', ReportID_P, 0);
        DocumentFooterSetup_LT.SetFilter("Language Code", '%1|%2', Language_P, '');
        DocumentFooterSetup_LT.SetFilter("Country/Region Code", '%1|%2', Country_P, '');

        if DocumentFooterSetup_LT.FindLast() then begin
            TextArray_P[1] [1] := DocumentFooterSetup_LT."Footer Column 1 Row 1";
            TextArray_P[1] [2] := DocumentFooterSetup_LT."Footer Column 1 Row 2";
            TextArray_P[1] [3] := DocumentFooterSetup_LT."Footer Column 1 Row 3";
            TextArray_P[1] [4] := DocumentFooterSetup_LT."Footer Column 1 Row 4";
            TextArray_P[2] [1] := DocumentFooterSetup_LT."Footer Column 2 Row 1";
            TextArray_P[2] [2] := DocumentFooterSetup_LT."Footer Column 2 Row 2";
            TextArray_P[2] [3] := DocumentFooterSetup_LT."Footer Column 2 Row 3";
            TextArray_P[2] [4] := DocumentFooterSetup_LT."Footer Column 2 Row 4";
            TextArray_P[3] [1] := DocumentFooterSetup_LT."Footer Column 3 Row 1";
            TextArray_P[3] [2] := DocumentFooterSetup_LT."Footer Column 3 Row 2";
            TextArray_P[3] [3] := DocumentFooterSetup_LT."Footer Column 3 Row 3";
            TextArray_P[3] [4] := DocumentFooterSetup_LT."Footer Column 3 Row 4";
            TextArray_P[4] [1] := DocumentFooterSetup_LT."Footer Column 4 Row 1";
            TextArray_P[4] [2] := DocumentFooterSetup_LT."Footer Column 4 Row 2";
            TextArray_P[4] [3] := DocumentFooterSetup_LT."Footer Column 4 Row 3";
            TextArray_P[4] [4] := DocumentFooterSetup_LT."Footer Column 4 Row 4";
        end;
    end;

    [Scope('OnPrem')]
    procedure GetFooterFromPurchHeader(ReportID_P: Integer; PurchaseHeader_PT: Record "Purchase Header"; var TextArray_P: array[4, 4] of Text[50])
    begin
        GetDocumentFooter(ReportID_P, PurchaseHeader_PT."Language Code", PurchaseHeader_PT."Buy-from Country/Region Code", TextArray_P);
    end;

    [Scope('OnPrem')]
    procedure GetFooterFromPurchCrMemo(ReportID_P: Integer; PurchCrMemoHdr_PT: Record "Purch. Cr. Memo Hdr."; var TextArray_P: array[4, 4] of Text[50])
    begin
        GetDocumentFooter(ReportID_P, PurchCrMemoHdr_PT."Language Code", PurchCrMemoHdr_PT."Pay-to Country/Region Code", TextArray_P);
    end;

    [Scope('OnPrem')]
    procedure GetFooterFromSalesHeader(ReportID_P: Integer; SalesHeader_PT: Record "Sales Header"; var TextArray_P: array[4, 4] of Text[50])
    begin
        GetDocumentFooter(ReportID_P, SalesHeader_PT."Language Code", SalesHeader_PT."Sell-to Country/Region Code", TextArray_P);
    end;

    [Scope('OnPrem')]
    procedure GetFooterFromSalesCrMemo(ReportID_P: Integer; SalesCrMemoHeader_PT: Record "Sales Cr.Memo Header"; var TextArray_P: array[4, 4] of Text[50])
    begin
        GetDocumentFooter(ReportID_P, SalesCrMemoHeader_PT."Language Code", SalesCrMemoHeader_PT."Bill-to Country/Region Code", TextArray_P);
    end;

    [Scope('OnPrem')]
    procedure GetFooterFromSalesInvoice(ReportID_P: Integer; SalesInvoiceHeader_PT: Record "Sales Invoice Header"; var TextArray_P: array[4, 4] of Text[50])
    begin
        GetDocumentFooter(ReportID_P, SalesInvoiceHeader_PT."Language Code", SalesInvoiceHeader_PT."Bill-to Country/Region Code", TextArray_P);
    end;

    [Scope('OnPrem')]
    procedure GetFooterFromPostedWhseShipment(ReportID_P: Integer; PostedWhseShipmentHeader_PT: Record "Posted Whse. Shipment Header"; var TextArray_P: array[4, 4] of Text[50])
    var
        Customer_LT: Record Customer;
        Vendor_LT: Record Vendor;
        LanguageCode_L: Code[10];
    begin
        Clear(LanguageCode_L);

        case PostedWhseShipmentHeader_PT."BET FN Destination Type" of
            PostedWhseShipmentHeader_PT."BET FN Destination Type"::Customer:
                begin
                    if Customer_LT.Get(PostedWhseShipmentHeader_PT."BET FN Destination No") then
                        LanguageCode_L := Customer_LT."Language Code";
                end;
            PostedWhseShipmentHeader_PT."BET FN Destination Type"::Vendor:
                begin
                    if Vendor_LT.Get(PostedWhseShipmentHeader_PT."BET FN Destination No") then
                        LanguageCode_L := Vendor_LT."Language Code";
                end;
        end;

        GetDocumentFooter(ReportID_P, LanguageCode_L, PostedWhseShipmentHeader_PT."BET FN Ship To Cntry Rgn Code", TextArray_P);
    end;

    [Scope('OnPrem')]
    procedure GetFooterFromSalesShipment(ReportID_P: Integer; SalesShipmentHeader_PT: Record "Sales Shipment Header"; var TextArray_P: array[4, 4] of Text[50])
    begin
        GetDocumentFooter(ReportID_P, SalesShipmentHeader_PT."Language Code", SalesShipmentHeader_PT."Ship-to Country/Region Code", TextArray_P);
    end;
}

