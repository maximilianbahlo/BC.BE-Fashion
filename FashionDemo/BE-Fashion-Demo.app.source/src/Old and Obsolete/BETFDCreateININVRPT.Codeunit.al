#pragma warning disable LC0015 // Obsolete codeunit
#pragma warning disable LC0011
#pragma warning disable AA0247
codeunit 5594403 "BET FD Create IN INVRPT"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#37634 Replaced by new demo data creation framework. (I did it better)';
    ObsoleteTag = '27.0';
    trigger OnRun()
    begin
        CreateININVRPTs();
    end;

    /// <summary>
    /// Creates EDI document IN INVRPT
    /// </summary>
    local procedure CreateININVRPTs()
    begin
        CreateININVRPT('10200', '203-0048');
        CreateININVRPT('11000', '141508');
    end;

    /// <summary>
    /// Creates IN INVRPT
    /// </summary>
    /// <param name="CustomerNo"></param>
    /// <param name="InternalItemNo"></param>
    local procedure CreateININVRPT(CustomerNo: Code[20]; InternalItemNo: Code[20])
    var
        Customer: Record Customer;
        ItemReference: Record "Item Reference";
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        BETFNEDIPartner: Record "BET FN EDI Partner";
        BETFNGLNSender: Record "BET FN GLN";
        BETFNGLNReceiver: Record "BET FN GLN";
        BETFNGLNParticipants: Record "BET FN GLN Participants";
        BETFNEDIPtnrINVRPTDocTyp: Record "BET FN EDI Ptnr INVRPT Doc Typ";
        BETFNININVRPTHeader: Record "BET FN IN INVRPT Header";
        BETFNININVRPTLine: Record "BET FN IN INVRPT Line";
        BETFNLibRandom: Codeunit "BET FD Lib. Random";
    begin
        Customer.Get(CustomerNo);

        ItemReference.Reset();
        ItemReference.BETFNSetGTINReferenceTypeFilter();
        ItemReference.SetRange("Item No.", InternalItemNo);
        ItemReference.FindFirst();

        BETFNEDIPartner.Get(Customer."BET FN EDI Partner Code");
        BETFNEDIPartner."Process Type Enum IN INVRPT" := BETFNEDIPartner."Process Type Enum IN INVRPT"::Manual;
        BETFNEDIPartner.Modify();

        if not BETFNEDIPtnrINVRPTDocTyp.Get(BETFNEDIPartner.Code, '35') then begin
            BETFNEDIPtnrINVRPTDocTyp.Init();
            BETFNEDIPtnrINVRPTDocTyp."EDI Partner Code" := BETFNEDIPartner.Code;
            BETFNEDIPtnrINVRPTDocTyp."INVRPT Document Type" := '35';
            BETFNEDIPtnrINVRPTDocTyp."Process Inventory" := true;
            BETFNEDIPtnrINVRPTDocTyp.Insert();
        end;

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

        BETFNFashionSetup.Get();
        BETFNFashionSetup."Pos.Adj.Shadow Posting Group" := 'FN DEMO';
        BETFNFashionSetup.Modify();

        BETFNININVRPTHeader.Init();
        BETFNININVRPTHeader."No." := '';
        BETFNININVRPTHeader.Insert(true);
        BETFNININVRPTHeader.Description := 'Demo Data ININVRPT';
        BETFNININVRPTHeader."Import Date" := WorkDate();
        BETFNININVRPTHeader."Import Time" := System.Time();
        BETFNININVRPTHeader."GLN Reporter" := BETFNGLNSender.GLN;
        BETFNININVRPTHeader."GLN Location" := BETFNGLNSender.GLN;
        BETFNININVRPTHeader."ID Sender" := BETFNGLNSender.GLN;
        BETFNININVRPTHeader."ID Receiver" := BETFNGLNReceiver.GLN;
        BETFNININVRPTHeader."EDI Partner Code" := BETFNEDIPartner.Code;
        BETFNININVRPTHeader."Report Document Type" := '35';
        BETFNININVRPTHeader."Record Key" := 'INVRPT';
        BETFNININVRPTHeader."Document Date" := Format(WorkDate(), 0, '<Year4><Month,2><Day,2>');
        BETFNININVRPTHeader."Purchasing Department" := 'DD123';
        BETFNININVRPTHeader.Modify();

        BETFNININVRPTLine.Init();
        BETFNININVRPTLine."Document No." := BETFNININVRPTHeader."No.";
        BETFNININVRPTLine."Line No." := 10000;
        BETFNININVRPTLine."Record Key" := 'INVRPT';
        BETFNININVRPTLine."Current Inventory" := '100';
        BETFNININVRPTLine.EAN := Format(ItemReference."Reference No.");
        BETFNININVRPTLine."Vendor Item No." := Format(BETFNLibRandom.RandInt(10));
        BETFNININVRPTLine."Customer Item No." := Format(BETFNLibRandom.RandInt(10));
        BETFNININVRPTLine."Colour Description" := 'White';
        BETFNININVRPTLine.Colour := 'WHITE';
        BETFNININVRPTLine.Size := '38';
        BETFNININVRPTLine."Origin EAN" := Format(ItemReference."Reference No.");
        BETFNININVRPTLine.Insert();
    end;
}