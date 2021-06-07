/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5079424 "BET FN Document Mailing Funcs"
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

    procedure SendAttachmentWithBodyWithExtendedText_FN(DocumentNo_P: Code[20]; SourceType: Integer; SourceSubtype: Integer; EmailDocType_P: Text[50]; SendTo_P: Text; SendToName_P: Text; ParmAttachmentFilePath: Text; var ExtendedTextLine_PT: Record "Extended Text Line")
    var
        TempEmailItem: Record "Email Item" temporary;
        FileManagement: Codeunit "File Management";
        TempBlob: Codeunit "Temp Blob";
        AttachmentStream: InStream;
        AttachmentFileName: Text;
        LR_L: Char;
        FF_L: Char;
        TextendedText_L: Text;
        ReportAsPdfFileNameTxt: Label '%1 %2.pdf', Comment = '%1 %2';
    begin
        // Fashion BEDAV SF 23.03.16 Automatisches Senden von E-Mails (aktuell geb. Rechnung / geb. Gutschrift
        AttachmentFileName := StrSubstNo(ReportAsPdfFileNameTxt, EmailDocType_P, DocumentNo_P);

        Clear(TempEmailItem);
        TempEmailItem.Init();
        TempEmailItem."Send to" := SendTo_P;
        TempEmailItem.Subject := CopyStr(StrSubstNo(EmailSubjectCapTxt, SendToName_P, EmailDocType_P, DocumentNo_P), 1, MaxStrLen(TempEmailItem.Subject));

        TempEmailItem.SetBodyText('');
        FileManagement.BLOBImportFromServerFile(TempBlob, ParmAttachmentFilePath);
        TempBlob.CreateInStream(AttachmentStream);
        TempEmailItem.AddAttachment(AttachmentStream, AttachmentFileName);
        // Zur Sicherheit: Nur Textzeilen verwenden, wenn diese zuvor in der vorherigen Fkt. auch gefiltert übergeben wurden.
        LR_L := 13;
        FF_L := 10;
        Clear(TextendedText_L);
        if ExtendedTextLine_PT.GetFilters() <> '' then begin
            if ExtendedTextLine_PT.FindSet(false, false) then
                repeat
                    TextendedText_L := TextendedText_L + Format(LR_L) + Format(FF_L) + ExtendedTextLine_PT.Text + '<br>';
                until ExtendedTextLine_PT.Next() = 0;
        end;
        TempEmailItem.SetBodyText(TextendedText_L);

        case SourceType of
            Database::"Sales Invoice Header":
                begin
                    TempEmailItem.Send(true, Enum::"Email Scenario"::"Sales Invoice");
                end;
            Database::"Sales Cr.Memo Header":
                begin
                    TempEmailItem.Send(true, Enum::"Email Scenario"::"Sales Credit Memo");
                end;
            else
                TempEmailItem.Send(true, Enum::"Email Scenario"::Default);
        end;

    end;
}

