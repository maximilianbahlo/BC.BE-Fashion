#pragma warning disable LC0015 // Obsolete codeunit
#pragma warning disable LC0011
#pragma warning disable AA0247
codeunit 5594490 "BET FD Create IN ORDRSP"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#37634 Replaced by new demo data creation framework. (I did it better)';
    ObsoleteTag = '27.0';
    trigger OnRun()
    begin
        CreateINORDRSPs();
    end;

    /// <summary>
    /// Creates EDI document IN ORDRSP
    /// </summary>
    local procedure CreateINORDRSPs()
    begin
        CreateINORDRSP('70001', '07890797', '1234', 'Dark gray', '203-0048');
        CreateINORDRSP('K00100', '17179', '5678', 'Blue', '141508');
    end;

    /// <summary>
    /// Creates IN ORDRSP
    /// </summary>
    /// <param name="VendorNo"></param>
    /// <param name="VendorItemNo"></param>
    /// <param name="VendorColourCode"></param>
    /// <param name="VendorColourText"></param>
    /// <param name="InternalItemNo"></param>
    local procedure CreateINORDRSP(VendorNo: Code[20]; VendorItemNo: Text[20]; VendorColourCode: Text[35]; VendorColourText: Text[35]; InternalItemNo: Code[20])
    var
        Vendor: Record Vendor;
        ItemReference: Record "Item Reference";
        BETFNEDIPartner: Record "BET FN EDI Partner";
        BETFNGLNSender: Record "BET FN GLN";
        BETFNGLNReceiver: Record "BET FN GLN";
        BETFNGLNBranch: Record "BET FN GLN";
        BETFNGLNParticipants: Record "BET FN GLN Participants";
        BETFNOUTORDERSHeader: Record "BET FN OUT ORDERS Header";
        BETFNINORDRSPHeader: Record "BET FN IN ORDRSP Header";
        BETFNINORDRSPLine: Record "BET FN IN ORDRSP Line";
        GeneralLedgerSetup: Record "General Ledger Setup";
        PurchaseHeader: Record "Purchase Header";
        BETFNLibRandom: Codeunit "BET FD Lib. Random";
        CurrencyCode: Text[3];
        SalesPrice: Text[17];
    begin
        Vendor.Get(VendorNo);

        ItemReference.Reset();
        ItemReference.BETFNSetGTINReferenceTypeFilter();
        ItemReference.SetRange("Item No.", InternalItemNo);
        ItemReference.FindFirst();

        BETFNEDIPartner.Get(Vendor."BET FN EDI Partner Code");
        BETFNEDIPartner."IN ORDRSP Create Purch. Order" := true;
        BETFNEDIPartner.Modify();

        BETFNGLNParticipants.SetRange(SourceType, BETFNGLNParticipants.SourceType::Vendor);
        BETFNGLNParticipants.SetRange("Source No.", VendorNo);
        if BETFNGLNParticipants.FindFirst() then
            BETFNGLNSender.Get(BETFNGLNParticipants.GLN);

        BETFNGLNParticipants.Reset();
        BETFNGLNParticipants.SetRange(SourceType, BETFNGLNParticipants.SourceType::"Own ILN");
        BETFNGLNParticipants.SetRange("Source No.", '');
        BETFNGLNParticipants.SetRange("Attached to Company", CompanyName());
        if BETFNGLNParticipants.FindFirst() then
            BETFNGLNReceiver.Get(BETFNGLNParticipants.GLN);

        BETFNGLNParticipants.Reset();
        BETFNGLNParticipants.SetRange(SourceType, BETFNGLNParticipants.SourceType::Location);
        BETFNGLNParticipants.SetRange("Source No.", '01');
        if BETFNGLNParticipants.FindFirst() then
            BETFNGLNBranch.Get(BETFNGLNParticipants.GLN);

        Vendor."BET FN Use Vendor Colours" := true;
        Vendor.Modify(true);

        BETFNOUTORDERSHeader.Reset();
        BETFNOUTORDERSHeader.SetRange("GLN Vendor", BETFNGLNSender.GLN);
        BETFNOUTORDERSHeader.FindLast();
        PurchaseHeader.Get(PurchaseHeader."Document Type"::Order, BETFNOUTORDERSHeader."Source No.");

        CreateINORDRSPHeader(BETFNINORDRSPHeader, BETFNGLNSender.GLN, BETFNGLNReceiver.GLN, PurchaseHeader."No.");

        GeneralLedgerSetup.Get();
        CurrencyCode := CopyStr(GeneralLedgerSetup."LCY Code", 1, 3);
        SalesPrice := '2000';

        BETFNINORDRSPLine.Init();
        BETFNINORDRSPLine."Document No." := BETFNINORDRSPHeader."No.";
        BETFNINORDRSPLine."Line No." := 10000;
        BETFNINORDRSPLine."Record Key" := 'ORDRSP';
        BETFNINORDRSPLine."EDI Partner Code" := BETFNEDIPartner.Code;
        BETFNINORDRSPLine."GLN Vendor" := BETFNGLNSender.GLN;
        BETFNINORDRSPLine."GLN Customer" := BETFNGLNReceiver.GLN;
        BETFNINORDRSPLine."Purchase Order No." := PurchaseHeader."No.";
        BETFNINORDRSPLine."Purchase Order Line No." := 10000;
        BETFNINORDRSPLine.EAN := Format(ItemReference."Reference No.");
        BETFNINORDRSPLine."Vendor Item No." := VendorItemNo;
        BETFNINORDRSPLine."Colour Description" := VendorColourText;
        BETFNINORDRSPLine."Suggested Retail Price" := SalesPrice;
        BETFNINORDRSPLine.Colour := VendorColourCode;
        BETFNINORDRSPLine."Order Response Date" := Format(WorkDate(), 0, '<Year4><Month,2><Day,2>');
        BETFNINORDRSPLine."Vendor Order No." := Format(BETFNLibRandom.RandInt(10));
        BETFNINORDRSPLine."Customer Order No." := PurchaseHeader."No.";
        BETFNINORDRSPLine."Shipment Date from" := Format(CalcDate('<+CW>', WorkDate()), 0, '<Year4><Month,2><Day,2>');
        BETFNINORDRSPLine."Shipment Date to" := Format(CalcDate('<CW+1W>', WorkDate()), 0, '<Year4><Month,2><Day,2>');
        BETFNINORDRSPLine."Currency Code" := CurrencyCode;
        BETFNINORDRSPLine."Order Quantity" := '5';
        BETFNINORDRSPLine."Quantity Difference" := '0';
        BETFNINORDRSPLine."GLN Branch" := BETFNGLNBranch.GLN;
        BETFNINORDRSPLine.Insert();
    end;

    /// <summary>
    /// Creates IN ORDRSP Header
    /// </summary>
    /// <param name="BETFNINORDRSPHeader"></param>
    /// <param name="IDSender"></param>
    /// <param name="IDReceiver"></param>
    /// <param name="PurchaseOrderNo"></param>
    local procedure CreateINORDRSPHeader(var BETFNINORDRSPHeader: Record "BET FN IN ORDRSP Header"; IDSender: Text[35]; IDReceiver: Text[35]; PurchaseOrderNo: Code[20])
    begin
        BETFNINORDRSPHeader.Init();
        BETFNINORDRSPHeader."No." := '';
        BETFNINORDRSPHeader.Insert(true);
        BETFNINORDRSPHeader.Description := 'Demo Data INORDRSP';
        BETFNINORDRSPHeader."Import Date" := WorkDate();
        BETFNINORDRSPHeader."Import Time" := System.Time();
        BETFNINORDRSPHeader."ID Sender" := IDSender;
        BETFNINORDRSPHeader."ID Receiver" := IDReceiver;
        BETFNINORDRSPHeader."Customer Order No. (internal)" := PurchaseOrderNo;
        BETFNINORDRSPHeader."Create Purch. Order" := true;
        BETFNINORDRSPHeader.Modify();
    end;
}