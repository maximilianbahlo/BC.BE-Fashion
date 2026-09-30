#pragma warning disable LC0015 // Obsolete codeunit
#pragma warning disable LC0011
#pragma warning disable AA0247
#pragma warning disable FC0002
codeunit 5594495 "BET FD Create IN ORDER"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#37634 Replaced by new demo data creation framework. (I did it better)';
    ObsoleteTag = '27.0';
    trigger OnRun()
    begin
        CreateINORDERs();
    end;

    /// <summary>
    /// Creates EDI document IN ORDER
    /// </summary>
    local procedure CreateINORDERs()
    begin
        CreateINORDER('10200', '203-0048');
        CreateINORDER('11000', '141508');
    end;

    /// <summary>
    /// Creates IN ORDER
    /// </summary>
    /// <param name="CustomerNo"></param>
    /// <param name="InternalItemNo"></param>
    local procedure CreateINORDER(CustomerNo: Code[20]; InternalItemNo: Code[20])
    var
        Customer: Record Customer;
        ItemReference: Record "Item Reference";
        BETFNEDIPartner: Record "BET FN EDI Partner";
        BETFNEDIPartnerINOrdTyp: Record "BET FN EDI Partner IN Ord Typ";
        BETFNGLNSender: Record "BET FN GLN";
        BETFNGLNReceiver: Record "BET FN GLN";
        BETFNGLNBranch: Record "BET FN GLN";
        BETFNGLNConsignee: Record "BET FN GLN";
        BETFNGLNParticipants: Record "BET FN GLN Participants";
        BETFNINORDERSHeader: Record "BET FN IN ORDERs Header";
        BETFNINORDERSLine: Record "BET FN IN ORDERs Line";
        GeneralLedgerSetup: Record "General Ledger Setup";
        BETFNLibRandom: Codeunit "BET FD Lib. Random";
        PreorderDateFormula: DateFormula;
        CurrencyCode: Text[3];
        SalesPrice: Text[17];
    begin
        Customer.Get(CustomerNo);

        ItemReference.Reset();
        ItemReference.BETFNSetGTINReferenceTypeFilter();
        ItemReference.SetRange("Item No.", InternalItemNo);
        ItemReference.FindFirst();

        BETFNEDIPartner.Get(Customer."BET FN EDI Partner Code");
        BETFNEDIPartner."Process Type Enum IN ORDERS" := BETFNEDIPartner."Process Type Enum IN ORDERS"::Manual;
        BETFNEDIPartner."Check Availability IN ORDERS" := false;
        BETFNEDIPartner."Use IN ORDERS Prices" := true;
        BETFNEDIPartner.Modify();

        BETFNGLNParticipants.SetRange(SourceType, BETFNGLNParticipants.SourceType::Customer);
        BETFNGLNParticipants.SetRange("Source No.", CustomerNo);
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
            BETFNGLNConsignee.Get(BETFNGLNParticipants.GLN);

        BETFNGLNParticipants.Reset();
        BETFNGLNParticipants.SetRange(SourceType, BETFNGLNParticipants.SourceType::"Ship-to Address");
        BETFNGLNParticipants.SetRange("Source No.", CustomerNo);
        if BETFNGLNParticipants.FindFirst() then
            BETFNGLNConsignee.Get(BETFNGLNParticipants.GLN);

        if not BETFNEDIPartnerINOrdTyp.Get(BETFNEDIPartner.Code, '210') then begin
            BETFNEDIPartnerINOrdTyp.Init();
            BETFNEDIPartnerINOrdTyp."EDI Partner Code" := BETFNEDIPartner.Code;
            // BETFNEDIPartnerINOrdTyp."Order Type IN Orders" := '210';
            BETFNEDIPartnerINOrdTyp."Order Type (variable)" := 'PREORDER';
            BETFNEDIPartnerINOrdTyp."Preorder Order Type (variable)" := 'VORORDER';
            Evaluate(PreorderDateFormula, '<30D>');
            BETFNEDIPartnerINOrdTyp."Preorder Date Calculation" := PreorderDateFormula;
            BETFNEDIPartnerINOrdTyp."No Sales Order Relase" := false;
            BETFNEDIPartnerINOrdTyp.Insert();
        end;

        BETFNINORDERSHeader.Init();
        BETFNINORDERSHeader."No." := '';
        BETFNINORDERSHeader.Insert(true);
        BETFNINORDERSHeader.Description := 'Demo Data INORDER';
        BETFNINORDERSHeader."Order No." := Format(BETFNLibRandom.RandInt(10));
        BETFNINORDERSHeader."Order Type Code" := Format(BETFNEDIPartnerINOrdTyp."Order Type IN ORDERS");
        BETFNINORDERSHeader."Order Date" := Format(WorkDate(), 0, '<Year4><Month,2><Day,2>');
        BETFNINORDERSHeader."First Delivery Date" := Format(CalcDate('<+CW>', WorkDate()), 0, '<Year4><Month,2><Day,2>');
        BETFNINORDERSHeader."Import Date" := WorkDate();
        BETFNINORDERSHeader."Import Time" := System.Time();
        BETFNINORDERSHeader."ID Sender" := BETFNGLNSender.GLN;
        BETFNINORDERSHeader."GLN Customer" := BETFNGLNSender.GLN;
        BETFNINORDERSHeader."GLN Consignee" := BETFNGLNConsignee.GLN;
        BETFNINORDERSHeader."ID Receiver" := BETFNGLNReceiver.GLN;
        BETFNINORDERSHeader."EDI Partner Code" := BETFNEDIPartner.Code;
        BETFNINORDERSHeader."Sell-to Customer No." := Customer."No.";
        BETFNINORDERSHeader."No Sales Order Relase" := false;
        BETFNINORDERSHeader.Modify();

        GeneralLedgerSetup.Get();
        CurrencyCode := CopyStr(GeneralLedgerSetup."LCY Code", 1, 3);
        SalesPrice := '2000';

        BETFNINORDERSLine.Init();
        BETFNINORDERSLine."Document No." := BETFNINORDERSHeader."No.";
        BETFNINORDERSLine."Line No." := 10000;
        BETFNINORDERSLine."Record Key" := 'ORDER';
        BETFNINORDERSLine.EAN := Format(ItemReference."Reference No.");
        BETFNINORDERSLine."Vendor Item No." := Format(BETFNLibRandom.RandInt(10));
        BETFNINORDERSLine."Customer Item No." := Format(BETFNLibRandom.RandInt(10));
        BETFNINORDERSLine."Colour Description" := 'White';
        BETFNINORDERSLine."Suggested Retail Price" := SalesPrice;
        BETFNINORDERSLine.Colour := 'WHITE';
        BETFNINORDERSLine."Order Quantity" := '5';
        BETFNINORDERSLine."Net Price" := SalesPrice;
        BETFNINORDERSLine."GLN Branch" := BETFNGLNBranch.GLN;
        BETFNINORDERSLine."Origin EAN" := Format(ItemReference."Reference No.");
        BETFNINORDERSLine.Insert();
    end;
}