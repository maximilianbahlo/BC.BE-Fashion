#pragma warning disable LC0015 // Obsolete codeunit
#pragma warning disable LC0011
#pragma warning disable AA0247
codeunit 5594493 "BET FD Create IN DESADV"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#37634 Replaced by new demo data creation framework. (I did it better)';
    ObsoleteTag = '27.0';
    trigger OnRun()
    begin
        CreateINDESADVs();
    end;

    /// <summary>
    /// Creates EDI document IN DESADV
    /// </summary>
    local procedure CreateINDESADVs()
    begin
        CreateINDESADV('70001', '07890797', '1234', 'Dark gray', '38', '203-0048');
        CreateINDESADV('K00100', '17179', '5678', 'Blue', '36', '141508');
    end;

    /// <summary>
    /// Creates IN DESADV
    /// </summary>
    /// <param name="VendorNo"></param>
    /// <param name="VendorItemNo"></param>
    /// <param name="VendorColourCode"></param>
    /// <param name="VendorColourText"></param>
    /// <param name="InternalItemNo"></param>
    local procedure CreateINDESADV(VendorNo: Code[20]; VendorItemNo: Text[20]; VendorColourCode: Text[35]; VendorColourText: Text[35]; VendorSize: Text[35]; InternalItemNo: Code[20])
    var
        Vendor: Record Vendor;
        ItemReference: Record "Item Reference";
        BETFNEDIPartner: Record "BET FN EDI Partner";
        BETFNGLNSender: Record "BET FN GLN";
        BETFNGLNReceiver: Record "BET FN GLN";
        BETFNGLNBranch: Record "BET FN GLN";
        BETFNGLNParticipants: Record "BET FN GLN Participants";
        BETFNOUTORDERSHeader: Record "BET FN OUT ORDERS Header";
        BETFNINDESADVHeader: Record "BET FN IN DESADV Header";
        BETFNINDESADVLine: Record "BET FN IN DESADV Line";
        PurchaseHeader: Record "Purchase Header";
        BETFNLibRandom: Codeunit "BET FD Lib. Random";
    begin
        Vendor.Get(VendorNo);

        ItemReference.Reset();
        ItemReference.BETFNSetGTINReferenceTypeFilter();
        ItemReference.SetRange("Item No.", InternalItemNo);
        ItemReference.FindFirst();

        BETFNEDIPartner.Get(Vendor."BET FN EDI Partner Code");
        BETFNEDIPartner."Process Type Enum IN DESADV" := BETFNEDIPartner."Process Type Enum IN DESADV"::Manual;
        BETFNEDIPartner."IN DESADV Cr. Purch. Order" := true;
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

        CreateINDESADVHeader(BETFNINDESADVHeader, BETFNGLNSender.GLN, BETFNGLNReceiver.GLN);

        BETFNINDESADVLine.Init();
        BETFNINDESADVLine."Document No." := BETFNINDESADVHeader."No.";
        BETFNINDESADVLine."Line No." := 10000;
        BETFNINDESADVLine."Record Key" := 'DESADV';
        BETFNINDESADVLine."EDI Partner Code" := BETFNEDIPartner.Code;
        BETFNINDESADVLine."GLN Vendor" := BETFNGLNSender.GLN;
        BETFNINDESADVLine."GLN Customer" := BETFNGLNReceiver.GLN;
        BETFNINDESADVLine."GLN Consignee" := BETFNGLNBranch.GLN;
        BETFNINDESADVLine."Size" := VendorSize;
        BETFNINDESADVLine.EAN := Format(ItemReference."Reference No.");
        BETFNINDESADVLine."Vendor Order No." := Format(BETFNLibRandom.RandInt(10));
        BETFNINDESADVLine."Delivery Receipt No." := Format(BETFNLibRandom.RandInt(10));
        BETFNINDESADVLine."Delivery Receipt Date" := Format(CalcDate('<+CW>', WorkDate()), 0, '<Year4><Month,2><Day,2>');
        BETFNINDESADVLine."Customer Order No." := PurchaseHeader."No.";
        BETFNINDESADVLine."Vendor Item No." := VendorItemNo;
        BETFNINDESADVLine."Customer Item No." := InternalItemNo;
        BETFNINDESADVLine."Colour Description" := VendorColourText;
        BETFNINDESADVLine.Colour := VendorColourCode;
        BETFNINDESADVLine."Delivery Qty" := '5';
        BETFNINDESADVLine."GLN Branch" := BETFNGLNBranch.GLN;
        BETFNINDESADVLine.Insert();
    end;

    /// <summary>
    /// Creates IN DESADV Header
    /// </summary>
    /// <param name="BETFNINDESADVHeader"></param>
    /// <param name="IDSender"></param>
    /// <param name="IDReceiver"></param>
    local procedure CreateINDESADVHeader(var BETFNINDESADVHeader: Record "BET FN IN DESADV Header"; IDSender: Text[13]; IDReceiver: Text[13])
    begin
        BETFNINDESADVHeader.Init();
        BETFNINDESADVHeader."No." := '';
        BETFNINDESADVHeader.Insert(true);
        BETFNINDESADVHeader.Description := 'Demo Data INDESADV';
        BETFNINDESADVHeader."Import Date" := WorkDate();
        BETFNINDESADVHeader."Import Time" := System.Time();
        BETFNINDESADVHeader."ID Sender" := IDSender;
        BETFNINDESADVHeader."ID Receiver" := IDReceiver;
        BETFNINDESADVHeader."GLN Vendor (internal)" := IDSender;
        BETFNINDESADVHeader.Modify();
    end;
}