#pragma warning disable LC0015 // Obsolete codeunit
#pragma warning disable LC0011
#pragma warning disable AA0247
codeunit 5594402 "BET FD Create IN SLSRPT"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#37634 Replaced by new demo data creation framework. (I did it better)';
    ObsoleteTag = '27.0';
    trigger OnRun()
    begin
        CreateINSLSRPTs();
    end;

    /// <summary>
    /// Creates EDI document IN SLSRPT
    /// </summary>
    local procedure CreateINSLSRPTs()
    begin
        CreateINSLSRPT('10200', '203-0048');
        CreateINSLSRPT('11000', '141508');
    end;

    /// <summary>
    /// Creates IN SLSRPT
    /// </summary>
    /// <param name="CustomerNo"></param>
    /// <param name="InternalItemNo"></param>
    local procedure CreateINSLSRPT(CustomerNo: Code[20]; InternalItemNo: Code[20])
    var
        Customer: Record Customer;
        ItemReference: Record "Item Reference";
        BETFNEDIPartner: Record "BET FN EDI Partner";
        BETFNGLNSender: Record "BET FN GLN";
        BETFNGLNReceiver: Record "BET FN GLN";
        BETFNGLNParticipants: Record "BET FN GLN Participants";
        BETFNINSLSRPTHeader: Record "BET FN IN SLSRPT Header";
        BETFNINSLSRPTLine: Record "BET FN IN SLSRPT Line";
        ReturnReason: Record "Return Reason";
        BETFNEDISetup: Record "BET FN EDI Setup";
        BETFNLibRandom: Codeunit "BET FD Lib. Random";
    begin
        Customer.Get(CustomerNo);
        Customer."Customer Price Group" := 'RETAIL_DE';
        if CustomerNo = '10200' then
            Customer."BET FN Transfer Cust Loc Code" := '01A'
        else
            Customer."BET FN Transfer Cust Loc Code" := '03A';
        Customer.Modify(true);

        ReturnReason.Reset();
        ReturnReason.FindFirst();
        BETFNEDISetup.Get();
        BETFNEDISetup."Return Reason Consignation" := ReturnReason.Code;
        BETFNEDISetup.Modify();

        ItemReference.Reset();
        ItemReference.BETFNSetGTINReferenceTypeFilter();
        ItemReference.SetRange("Item No.", InternalItemNo);
        ItemReference.FindFirst();

        BETFNEDIPartner.Get(Customer."BET FN EDI Partner Code");
        BETFNEDIPartner."Process Type Enum IN SLSRPT" := BETFNEDIPartner."Process Type Enum IN SLSRPT"::Manual;
        BETFNEDIPartner."IN SLSRPT Proccesing Type" := BETFNEDIPartner."IN SLSRPT Proccesing Type"::"Statistic only";
        BETFNEDIPartner."SLSRPT Price Type" := BETFNEDIPartner."SLSRPT Price Type"::"Customer Price Group";
        BETFNEDIPartner."Realized Sales Price incl. VAT" := true;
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

        BETFNINSLSRPTHeader.Init();
        BETFNINSLSRPTHeader."No." := '';
        BETFNINSLSRPTHeader.Insert(true);
        BETFNINSLSRPTHeader.Description := 'Demo Data INSLSRPT';
        BETFNINSLSRPTHeader."Import Date" := WorkDate();
        BETFNINSLSRPTHeader."Import Time" := System.Time();
        BETFNINSLSRPTHeader."ID Sender" := BETFNGLNSender.GLN;
        BETFNINSLSRPTHeader."ID Receiver" := BETFNGLNReceiver.GLN;
        BETFNINSLSRPTHeader."EDI Partner Code" := BETFNEDIPartner.Code;
        BETFNINSLSRPTHeader."SLSRPT Proccesing Type" := BETFNINSLSRPTHeader."SLSRPT Proccesing Type"::"Statistic only";
        BETFNINSLSRPTHeader."Record Key" := 'SLSRPT';
        BETFNINSLSRPTHeader."Salesreport No." := Format(BETFNLibRandom.RandInt(10));
        BETFNINSLSRPTHeader."Document Date" := Format(WorkDate(), 0, '<Year4><Month,2><Day,2>');
        BETFNINSLSRPTHeader."Sales Period Beginning" := Format(CalcDate('<-CM>', WorkDate()), 0, '<Year4><Month,2><Day,2>');
        BETFNINSLSRPTHeader."Sales Period End" := Format(CalcDate('<CM>', WorkDate()), 0, '<Year4><Month,2><Day,2>');
        BETFNINSLSRPTHeader."GLN Sender/Seller" := Format(BETFNGLNSender.GLN);
        BETFNINSLSRPTHeader."GLN Receiver/Supplier" := Format(BETFNGLNReceiver.GLN);
        BETFNINSLSRPTHeader."Purchasing Department" := 'DD123';
        BETFNINSLSRPTHeader.Modify();

        BETFNINSLSRPTLine.Init();
        BETFNINSLSRPTLine."Document No." := BETFNINSLSRPTHeader."No.";
        BETFNINSLSRPTLine."Line No." := 10000;
        BETFNINSLSRPTLine."Record Key" := 'SLSRPT';
        BETFNINSLSRPTLine."Sell-to Customer No." := CustomerNo;
        BETFNINSLSRPTLine."Bill-to Customer No." := CustomerNo;
        BETFNINSLSRPTLine."GLN Point of Sale" := Format(BETFNGLNSender.GLN);
        BETFNINSLSRPTLine."Sales Period Beginning" := Format(CalcDate('<-CM>', WorkDate()), 0, '<Year4><Month,2><Day,2>');
        BETFNINSLSRPTLine."Sales Period End" := Format(CalcDate('<CM>', WorkDate()), 0, '<Year4><Month,2><Day,2>');
        BETFNINSLSRPTLine.EAN := Format(ItemReference."Reference No.");
        BETFNINSLSRPTLine."Vendor Item No." := Format(BETFNLibRandom.RandInt(10));
        BETFNINSLSRPTLine."Customer Item No." := Format(BETFNLibRandom.RandInt(10));
        BETFNINSLSRPTLine."Colour Description" := 'White';
        BETFNINSLSRPTLine.Colour := 'WHITE';
        BETFNINSLSRPTLine."Origin EAN" := Format(ItemReference."Reference No.");
        BETFNINSLSRPTLine."Sales Quantity" := '10';
        BETFNINSLSRPTLine."Realized Sales Price" := '123';
        BETFNINSLSRPTLine."Original Sales Price" := '100';
        BETFNINSLSRPTLine.Insert();
    end;
}