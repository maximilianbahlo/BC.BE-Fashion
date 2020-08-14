codeunit 5079424 "Document Mailing Functions"
{
    // beterna CLI 27.02.19 Objekt erstellt, Code-Isolierung: FN-Fkt. aus COD260 ausgelagert
    // beterna CLI 18.03.19 Code-Isolierung: FN-Fkt. aus COD400 ausgelagert
    // beterna CLI 17.05.19 keine Änderung


    trigger OnRun()
    begin
    end;

    var
        ReportAsPdfFileNameMsg: Label 'Sales %1 %2.pdf', Comment = '%1 = Document Type %2 = Invoice No.';
        EmailSubjectCapTxt: Label '%1 - %2 %3', Comment = '%1 = Customer Name. %2 = Document Type %3 = Invoice No.';
        MailSystemReturnedErrorErr: Label 'The mail system returned the following error: "%1".', Comment = '%1=an error message';

    [Scope('OnPrem')]
    procedure EmailFileFromPurchHeader_FN(PurchHeader_PT: Record "Purchase Header"; AttachmentFilePath_P: Text[250])
    begin
        // Fashion BEDAV USC 10.07.15
        EmailFilePurch_FN(AttachmentFilePath_P,
          PurchHeader_PT."No.",
          PurchHeader_PT."Buy-from Vendor No.",
          PurchHeader_PT."Buy-from Vendor Name",
          Format(PurchHeader_PT."Document Type"));
    end;

    local procedure EmailFilePurch_FN(AttachmentFilePath: Text[250]; PostedDocNo: Code[20]; SendEmaillToVendNo: Code[20]; SendEmaillToVendName: Text[50]; EmailDocName: Text[50])
    var
        TempEmailItem: Record "Email Item" temporary;
        AttachmentFileName: Text[250];
    begin
        // Fashion BEDAV USC 26.08.15
        AttachmentFileName := StrSubstNo(ReportAsPdfFileNameMsg, EmailDocName, PostedDocNo);

        TempEmailItem."Send to" := GetToAddressFromVendor_FN(SendEmaillToVendNo);
        TempEmailItem.Subject := CopyStr(
            StrSubstNo(
              EmailSubjectCapTxt, SendEmaillToVendName, EmailDocName, PostedDocNo), 1,
            MaxStrLen(TempEmailItem.Subject));
        TempEmailItem."Attachment File Path" := AttachmentFilePath;
        TempEmailItem."Attachment Name" := AttachmentFileName;
        TempEmailItem.Send(false);

    end;

    local procedure GetToAddressFromVendor_FN(BuyFromVendorNo: Code[20]): Text[250]
    var
        Vendor: Record Vendor;
        ToAddress: Text;
    begin
        // Fashion BEDAV USC 26.08.15
        if Vendor.Get(BuyFromVendorNo) then
            ToAddress := Vendor."E-Mail";

        exit(ToAddress);
    end;

    [Scope('OnPrem')]
    procedure SendAttachmentWithBodyWithExtendedText_FN(DocumentNo_P: Code[20]; EmailDocType_P: Text[50]; SendTo_P: Text; SendToName_P: Text; ParmAttachmentFilePath: Text; var ExtendedTextLine_PT: Record "Extended Text Line")
    var
        TempEmailItem: Record "Email Item" temporary;
        AttachmentFileName: Text;
        LR_L: Char;
        FF_L: Char;
        TextendedText_L: Text;
        ReportAsPdfFileNameTxt: Label '%1 %2.pdf';
    begin
        // Fashion BEDAV SF 23.03.16 Automatisches Senden von E-Mails (aktuell geb. Rechnung / geb. Gutschrift
        AttachmentFileName := StrSubstNo(ReportAsPdfFileNameTxt, EmailDocType_P, DocumentNo_P);

        Clear(TempEmailItem);
        TempEmailItem.Init();
        TempEmailItem."Send to" := SendTo_P;
        TempEmailItem.Subject := CopyStr(StrSubstNo(EmailSubjectCapTxt, SendToName_P, EmailDocType_P, DocumentNo_P), 1, MaxStrLen(TempEmailItem.Subject));

        TempEmailItem.SetBodyText('');
        TempEmailItem."Attachment File Path" := CopyStr(ParmAttachmentFilePath, 1, MaxStrLen(TempEmailItem."Attachment File Path"));
        TempEmailItem."Attachment Name" := CopyStr(AttachmentFileName, 1, MaxStrLen(TempEmailItem."Attachment Name"));
        // Zur Sicherheit: Nur Textzeilen verwenden, wenn diese zuvor in der vorherigen Fkt. auch gefiltert übergeben wurden.
        LR_L := 13;
        FF_L := 10;
        Clear(TextendedText_L);
        if ExtendedTextLine_PT.GetFilters() <> '' then
            if ExtendedTextLine_PT.FindSet(false, false) then
                repeat
                    TextendedText_L := TextendedText_L + Format(LR_L) + Format(FF_L) + ExtendedTextLine_PT.Text + '<br>';
                until ExtendedTextLine_PT.Next() = 0;
        TempEmailItem.SetBodyText(TextendedText_L);
        TempEmailItem.Send(true);

    end;

    [Scope('OnPrem')]
    procedure SendWithNoError_FN(): Text
    var
        SMTPMail_LC: Codeunit "SMTP Mail";
    begin
        // beterna CLI 18.03.19
        // Fashion NOT
        if not SMTPMail_LC.Send() then
            exit(StrSubstNo(MailSystemReturnedErrorErr, SMTPMail_LC.GetLastSendMailErrorText()));
    end;
}

