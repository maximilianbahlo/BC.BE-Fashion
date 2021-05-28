#if ONPREM
/// <summary>
///
/// Modules: [edi]
/// </summary>
codeunit 5079459 "BET FN EDI Mgt"
{
    // BEDAV USC 17.10.14 - Korrektur in Fkt. ConvertInternalPrice, gibt ansonsten für alle Werte zwischen 0 und -1 einen falschen Wert zurück
    // BEDAV USC 03.07.15 - Änderung in Fkt. "FinishJournalEntry", damit Windows-Ereignisprotokoll unnötig belastet wird, wenn keine Datei gefunden wird.
    //
    // BEDAV CZ 10.02.16 neue Findungsfunktionen für GLN + Interne Teilnehmernummer im Kontext des Source Type
    //                   zugeordnete Fehlertabellen
    // BEDAV CZ 15.03.16 Priorität bei File Import
    // BEDAV BSF 31.03.16 - neue Funktion SetSkipGetStamp
    // BEDAV BL 06.04.2016 - "IN ORDERS" in "CheckProcess" ergänzt
    // BEDAV BL 03.05.2016 - GLN Findung angepasst für Lieferadressen GetInternalParticipantNo2
    // BEDAV BL 06.05.2016 - MoveEDIRecordManualToArchive - IN ORDERS ergänzt
    // BEDAV BL 09.05.2016 - GetItemCrossRefNo
    // Fashion CZ 23.05.16 Kennzeichen, ob Datei für akt. Mandanten vorgesehen ist
    //                     Falls NAS-Job, dann sollen Dateien, welche nicht für aktuellen Mandanten vorgesehen sind weggefiltert werden
    //
    // Fashion CZ 24.05.16 Fkt. CheckIfEdiDocExists gelöscht
    // BEDAV BL 25.05.2016 Fkt. GetLocationCodeFromGLN gelöscht --> Jetzt über GetInternalParticipantNo2
    // BEDAV BL 27.05.2016 Fkt. GetCustLocationNo,GetCustDeptNo,GetCustWareGrp gelöscht. EDI Special Allocations nicht mehr genutzt
    //                     EDI Adresse aus GetGLN / GetInternalParticipantNo / GetInternalParticipantNo2 entfernt
    // BEDAV USC 14.09.16 Fkt. Ansi2Ascii aus CU GeneralMgt aus NAV 2016 Standard übernommen
    // BEDAV YB 30.11.2016 : UTF-8 Formatierung im Dateibrowser berücksichtigen  (Ticket 752)
    //
    //
    // BEDAV FL 09.02.17 ARchivierung EDI ERROR Codes inkl. Archiv Datum --> Verwendung in der Löschfunktion


    trigger OnRun()
    begin
    end;

    var
        SkipError_G: Boolean;
        HideDialog_G: Boolean;
        SkipGetStamp_G: Boolean;
        FileNotFoundErr: Label 'Could not find file';
        DownloadFailedErr: Label 'Could not download file';

    procedure UpdateFileBrowser(var EDIFileBrowser_PT: Record "BET FN EDI File Browser")
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
        EDISetup_LT: Record "BET FN EDI Setup";
        NameValueBuffer: Record "Name/Value Buffer";
        FileManagement: Codeunit "File Management";
        NextLineNo_L: Integer;
        ImportPath_L: Text;
        PathNotExistingErr: Label '%1 %2 does not exist. Please change the path in EDI Setup.', Comment = '%1: FieldCaption(), %2: "EDI Test Import Path"';
    begin
        EDISetup_LT.Get();

        EDIFileBrowser_PT.Reset();
        EDIFileBrowser_PT.DeleteAll();

        FashionSetup_LT.Get();
        if FashionSetup_LT."Test Database" then begin
            EDISetup_LT.TestField("EDI Test Import Path");
            ImportPath_L := EDISetup_LT."EDI Test Import Path";
            if not FileManagement.ServerDirectoryExists(ImportPath_L) then
                Error(PathNotExistingErr, EDISetup_LT.FieldCaption("EDI Test Import Path"), EDISetup_LT."EDI Test Import Path");
        end else begin
            EDISetup_LT.TestField("EDI Import Path");
            ImportPath_L := EDISetup_LT."EDI Import Path";
            if not FileManagement.ServerDirectoryExists(ImportPath_L) then
                Error(PathNotExistingErr, EDISetup_LT.FieldCaption("EDI Import Path"), EDISetup_LT."EDI Import Path");
        end;

        FileManagement.GetServerDirectoryFilesList(NameValueBuffer, ImportPath_L);

        NameValueBuffer.Reset();
        if NameValueBuffer.Find('-') then begin
            repeat
                EDIFileBrowser_PT.Init();
                NextLineNo_L := NextLineNo_L + 1;
                EDIFileBrowser_PT."Entry No." := NextLineNo_L;

                GetFileInformations(NameValueBuffer.Name, EDIFileBrowser_PT);
                EDIFileBrowser_PT.Insert();
            until NameValueBuffer.Next() = 0;
        end;
    end;

    procedure InitFileImportFromBrowser(var EDIFileBrowser_PT: Record "BET FN EDI File Browser")
    var
        EventJournalEntry_LT: Record "BET FN EDI Event Journal";
        TempEDIFileBrowser_LTT: Record "BET FN EDI File Browser" temporary;
        EDISetup_LT: Record "BET FN EDI Setup";
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        ErrorText_L: Text;
        UnknownMessageNameTxt: Label 'Unknown Message Name';
        ImportFilesTxt: Label 'Import Files: ';
        IDReceiverDoesNotMatchCompanyGLNErr: Label 'File %1 can not be imported for Company %2. ID Receiver %3 does not match to Company GLN %4.', Comment = '%1 %2 %3 %4';
    begin
        EDISetup_LT.Get();

        EDIFileBrowser_PT.SetCurrentKey(Priority);        // BEDAV CZ 15.03.16
        if EDIFileBrowser_PT.Find('-') then begin
            Clear(DialogMgt_LC);
            DialogMgt_LC.OpenDialog(EDIFileBrowser_PT.Count(), ImportFilesTxt);
            repeat
                DialogMgt_LC.UpdateDialog(0);
                GetFileInformations(EDIFileBrowser_PT."File Name", TempEDIFileBrowser_LTT);
                Clear(EDIMgt_LC);
                EDIMgt_LC.SetHideDialog(true);
                if EDIFileBrowser_PT."For Current Company" then begin
                    case TempEDIFileBrowser_LTT."Message Name" of
                        EDISetup_LT."ORDERS Message name":
                            EDIMgt_LC.ImportSingleEDIFile(EDISetup_LT."ORDERS Message name", EDIFileBrowser_PT."File Name");
                        EDISetup_LT."SLSRPT Message name":
                            EDIMgt_LC.ImportSingleEDIFile(EDISetup_LT."SLSRPT Message name", EDIFileBrowser_PT."File Name");
                        EDISetup_LT."INVRPT Message name":
                            EDIMgt_LC.ImportSingleEDIFile(EDISetup_LT."INVRPT Message name", EDIFileBrowser_PT."File Name");
                        EDISetup_LT."PRICAT Message Name":
                            EDIMgt_LC.ImportSingleEDIFile(EDISetup_LT."PRICAT Message Name", EDIFileBrowser_PT."File Name");
                        EDISetup_LT."ORDRSP Message name":
                            EDIMgt_LC.ImportSingleEDIFile(EDISetup_LT."ORDRSP Message name", EDIFileBrowser_PT."File Name");
                        EDISetup_LT."DESADV Message name":
                            EDIMgt_LC.ImportSingleEDIFile(EDISetup_LT."DESADV Message name", EDIFileBrowser_PT."File Name");
                        EDISetup_LT."INVOIC Message name":
                            EDIMgt_LC.ImportSingleEDIFile(EDISetup_LT."INVOIC Message name", EDIFileBrowser_PT."File Name");
                        EDISetup_LT."REMADV Message Name":
                            EDIMgt_LC.ImportSingleEDIFile(EDISetup_LT."REMADV Message Name", EDIFileBrowser_PT."File Name");
                        else begin
                                CreateEventJournalEntry(EventJournalEntry_LT, true);
                                FinishEventJournalEntry(EventJournalEntry_LT, EDIFileBrowser_PT."File Name", true, UnknownMessageNameTxt, 0);
                            end;
                    end;
                end else begin

                    // Fashion CZ 23.05.16 ...
                    ErrorText_L := StrSubstNo(IDReceiverDoesNotMatchCompanyGLNErr, EDIFileBrowser_PT."File Name", CompanyName(), EDIFileBrowser_PT."ID Receiver", EDIMgt_LC.GetGLN(5, '', '', '', ErrorText_L));
                    if not GuiAllowed() then begin
                        CreateEventJournalEntry(EventJournalEntry_LT, true);
                        FinishEventJournalEntry(EventJournalEntry_LT, EDIFileBrowser_PT."File Name", true, ErrorText_L, 0);
                    end else begin
                        Error(ErrorText_L);
                    end;
                    // ... Fashion CZ 23.05.16

                end;
            until EDIFileBrowser_PT.Next() = 0;
            DialogMgt_LC.CloseDialog();
        end;
    end;

    procedure GetFileInformations(FileName_P: Text[250]; var EDIFileBrowser_PT: Record "BET FN EDI File Browser")
    var
        EDISetup_LT: Record "BET FN EDI Setup";
        FileManagement_LC: Codeunit "File Management";
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
        ImportFile_L: File;
        Line_L: Text[1024];
        StringBuffer_L: Text[250];
        ErrorText_L: Text;
        FileOpen_L: Boolean;
    begin
        EDISetup_LT.Get();
        EDISetup_LT.TestField(Separator);

        ImportFile_L.TextMode(true);
        // Fashion BEDAV YB 30.11.16 ...
        if EDISetup_LT."Use UTF-8 Files" then
            FileOpen_L := ImportFile_L.Open(FileName_P, TextEncoding::UTF8)
        else
            FileOpen_L := ImportFile_L.Open(FileName_P);

        if FileOpen_L then begin
            // ... Fashion BEDAV YB 30.11.16
            ImportFile_L.Read(Line_L);
            RemoveBOM(Line_L);

            EDIFileBrowser_PT."File Name" := FileName_P;
            EDIFileBrowser_PT."Record Key" := GetNextToken(Line_L, EDISetup_LT.Separator);
            if CopyStr(EDIFileBrowser_PT."Record Key", 1, 3) = 'BTE' then begin
                EDIFileBrowser_PT."Message Name" := GetNextToken(Line_L, EDISetup_LT.Separator);

                if EDIFileBrowser_PT."Message Name" in
                  [EDISetup_LT."ORDERS Message name", EDISetup_LT."SLSRPT Message name", EDISetup_LT."INVRPT Message name"]
                then begin
                    StringBuffer_L := GetNextToken(Line_L, EDISetup_LT.Separator);
                    StringBuffer_L := GetNextToken(Line_L, EDISetup_LT.Separator);
                end;

                EDIFileBrowser_PT."ID Receiver" := GetNextToken(Line_L, EDISetup_LT.Separator);
                EDIFileBrowser_PT."ID Sender" := GetNextToken(Line_L, EDISetup_LT.Separator);

                EDIFileBrowser_PT."For Current Company" := (EDIFileBrowser_PT."ID Receiver" = EDIMgt_LC.GetGLN(5, '', '', '', ErrorText_L));    // Fashion CZ 23.05.16

            end else
                EDIFileBrowser_PT."Record Key" := '';

            // BEDAV CZ 15.03.16 ...
            case EDIFileBrowser_PT."Message Name" of
                EDISetup_LT."PRICAT Message Name":
                    EDIFileBrowser_PT.Priority := 0;
                EDISetup_LT."ORDRSP Message name":
                    EDIFileBrowser_PT.Priority := 1;
                EDISetup_LT."DESADV Message name":
                    EDIFileBrowser_PT.Priority := 2;
                EDISetup_LT."INVOIC Message name":
                    EDIFileBrowser_PT.Priority := 3;
                EDISetup_LT."ORDERS Message name":
                    EDIFileBrowser_PT.Priority := 4;
                EDISetup_LT."SLSRPT Message name":
                    EDIFileBrowser_PT.Priority := 5;
                EDISetup_LT."INVRPT Message name":
                    EDIFileBrowser_PT.Priority := 6;
                else
                    EDIFileBrowser_PT.Priority := 10;
            end;
            // ... BEDAV CZ 15.03.16

            ImportFile_L.Close();
        end;
    end;

    procedure GetNextToken(var Line_P: Text[1024]; Separator_P: Text[1]): Text[250]
    var
        Token_L: Text[250];
    begin
        if StrPos(Line_P, Separator_P) <> 0 then begin
            Token_L := CopyStr(Line_P, 1, StrPos(Line_P, Separator_P) - StrLen(Separator_P));
            Line_P := CopyStr(Line_P, StrPos(Line_P, Separator_P) + StrLen(Separator_P));
        end else begin
            if StrLen(Line_P) > 0 then begin
                Token_L := Line_P;
                Line_P := '';
            end else
                Token_L := ''; // für fehlender Inhalt
        end;
        exit(Ansi2Ascii(Token_L));
    end;

    procedure Ansi2Ascii(_String: Text[250]): Text[250]
    begin
        // BEDAV USC 14.09.16 aus NAV 2016 übernommen
        // Converts from ANSI to ASCII

        exit(ConvertStr(_String, 'Ã³ÚÔõÓÕþÛÙÞ´¯ý’µã¶÷ž¹¨ Íœ°úÏÎâßÝ¾·±Ð¬‡Š«Œ‹“”‘–—¤•ËÈÊš›™€',
            'ÇüéâäàåçêëèïîìÄÅÉæÆôöòûùÿÖÜø£Ø×ƒáíóúñÑªº¿®ÁÂÀÊËÈÍÎÏÌÓßÔÒÚÛÙº'));
    end;

    procedure ConvertEDIDate(EDIDateString_P: Text[8]): Text[8]
    begin
        exit(CopyStr(EDIDateString_P, 7) + CopyStr(EDIDateString_P, 5, 2) + CopyStr(EDIDateString_P, 1, 4));
    end;

    procedure ConvertEDIQuantity(EDISignedQuantityString_P: Text[15]): Text[15]
    begin
        case CopyStr(EDISignedQuantityString_P, StrLen(EDISignedQuantityString_P)) of
            '-':
                exit('-' + CopyStr(EDISignedQuantityString_P, 1, StrLen(EDISignedQuantityString_P) - 1));
            '+':
                exit(CopyStr(EDISignedQuantityString_P, 1, StrLen(EDISignedQuantityString_P) - 1));
            else
                exit(EDISignedQuantityString_P);
        end;
    end;

    procedure ConvertEDIPrice(EDIPriceString_P: Text[17]): Text[18]
    begin
        EDIPriceString_P := DelChr(EDIPriceString_P, '<', '0');
        case true of
            StrLen(EDIPriceString_P) = 0:
                exit('0');
            StrLen(EDIPriceString_P) = 1:
                exit('0,0' + EDIPriceString_P);
            StrLen(EDIPriceString_P) = 2:
                exit('0' + ',' + EDIPriceString_P);
            StrLen(EDIPriceString_P) > 2:
                exit(CopyStr(EDIPriceString_P, 1, StrLen(EDIPriceString_P) - 2) + ',' + CopyStr(EDIPriceString_P, StrLen(EDIPriceString_P) - 1, 2)
            );
        end;
    end;

    procedure GetUnitOfMeasure(EDIUnitOfMeasureString_P: Text[3]): Code[10]
    var
        UnitOfMeasure_LT: Record "Unit of Measure";
    begin
        UnitOfMeasure_LT.Reset();
        UnitOfMeasure_LT.SetCurrentKey("BET FN EDI Unit Of Meas Code");
        UnitOfMeasure_LT.SetRange("BET FN EDI Unit Of Meas Code", EDIUnitOfMeasureString_P);
        UnitOfMeasure_LT.FindFirst();

        exit(UnitOfMeasure_LT.Code);
    end;

    procedure GetCurrency(EDICurrencyString_P: Text[3]): Code[10]
    var
        Currency_LT: Record Currency;
        EDISetup_LT: Record "BET FN EDI Setup";
        GLSetup_LT: Record "General Ledger Setup";
    begin
        EDISetup_LT.Get();
        EDISetup_LT.TestField("LCY Code ISO");
        if (EDISetup_LT."LCY Code ISO" = EDICurrencyString_P) or (EDICurrencyString_P = '') then begin
            GLSetup_LT.Get();
            GLSetup_LT.TestField("LCY Code");
            exit(GLSetup_LT."LCY Code");
        end;

        Currency_LT.Reset();
        Currency_LT.SetCurrentKey("ISO Code");
        Currency_LT.SetRange("ISO Code", EDICurrencyString_P);
        if Currency_LT.FindFirst() then
            exit(Currency_LT.Code);
    end;

    procedure CreateEventJournalEntry(var EDIEventJournal_PT: Record "BET FN EDI Event Journal"; Import_P: Boolean)
    begin
        EDIEventJournal_PT.Init();
        EDIEventJournal_PT."Event No." := '';
        EDIEventJournal_PT.Insert(true);
        EDIEventJournal_PT."Event Date" := WorkDate();
        EDIEventJournal_PT."Event Time" := Time();
        if Import_P then
            EDIEventJournal_PT."Event Type" := EDIEventJournal_PT."Event Type"::Import
        else
            EDIEventJournal_PT."Event Type" := EDIEventJournal_PT."Event Type"::Export;

        EDIEventJournal_PT."Start Time" := Time();
        EDIEventJournal_PT.Modify();
    end;

    procedure FinishEventJournalEntry(var EDIEventJournal_PT: Record "BET FN EDI Event Journal"; FileName_P: Text[250]; Error_P: Boolean; ErrorText_P: Text; DocumentType_P: Integer)
    begin
        // BEDAV USC 03.07.15 aus Huber
        if FileName_P <> '' then
            EDIEventJournal_PT."File Name" := FileName_P;

        EDIEventJournal_PT."Has Error" := Error_P;
        EDIEventJournal_PT."Error Text" := CopyStr(ErrorText_P, 1, MaxStrLen(EDIEventJournal_PT."Error Text"));
        EDIEventJournal_PT."End Time" := Time();

        // Setzt die Belegart auf den EDI Eventjournalposten
        EDIEventJournal_PT."Document Type" := DocumentType_P;     // BEDAV CZ 14.03.16

        EDIEventJournal_PT.Modify();
    end;

    procedure CreateEventJournalEntry2(var EDIEventJournal: Record "BET FN EDI Event Journal"; FileName: Text[250]; Error: Boolean; ErrorText: Text; DocumentType: Integer; StartTime: Time)
    begin
        EDIEventJournal.Init();
        EDIEventJournal."Event No." := '';
        EDIEventJournal.Insert(true);
        EDIEventJournal."Event Date" := WorkDate();
        EDIEventJournal."Event Time" := StartTime;
        EDIEventJournal."Start Time" := StartTime;

        // BEDAV USC 03.07.15 aus Huber
        if FileName <> '' then
            EDIEventJournal."File Name" := FileName;

        EDIEventJournal."Has Error" := Error;
        EDIEventJournal."Error Text" := CopyStr(ErrorText, 1, MaxStrLen(EDIEventJournal."Error Text"));
        EDIEventJournal."End Time" := Time();

        // Setzt die Belegart auf den EDI Eventjournalposten
        EDIEventJournal."Document Type" := DocumentType;     // BEDAV CZ 14.03.16

        EDIEventJournal.Modify();
    end;

    procedure ConvertInternalDate(InternalDate_P: Date): Text[8]
    begin
        if InternalDate_P <> 0D then
            exit(Format(Date2DMY(InternalDate_P, 3)) +
              PadStringfromLeft(Format(Date2DMY(InternalDate_P, 2)), '0', 2) +
              PadStringfromLeft(Format(Date2DMY(InternalDate_P, 1)), '0', 2))
        else
            exit('');
    end;

    procedure ConvertInternalQuantity(InternalSignedQuantity_P: Decimal): Text[30]
    begin
        if InternalSignedQuantity_P < 0 then
            exit(Format(Round(-InternalSignedQuantity_P, 1), 0, 1) + '-')
        else
            exit(Format(Round(InternalSignedQuantity_P, 1), 0, 1));
    end;

    procedure ConvertInternalPrice(InternalPrice_P: Decimal): Text[30]
    var
        DecLength_L: Integer;
        Multiplicator_L: Integer;
        Filler_L: Text[2];
    begin
        DecLength_L := StrLen(Format(InternalPrice_P)) - StrLen(Format(Round(InternalPrice_P, 1, '<'))) - 1;

        // BEDAV USC 17.10.14...
        if (InternalPrice_P < 0) and (InternalPrice_P > -1) then
            DecLength_L := DecLength_L - 1;
        // ...BEDAV USC 17.10.14

        case DecLength_L of
            -1:
                begin
                    Multiplicator_L := 1;
                    DecLength_L := 2;
                    Filler_L := '00';
                end;
            1:
                begin
                    Multiplicator_L := 10;
                    DecLength_L := 2;
                    Filler_L := '0';
                end;
            2:
                Multiplicator_L := 100;
            else begin
                    Multiplicator_L := 100;
                    DecLength_L := DecLength_L + 1;
                end;
        end;

        exit(CopyStr(Format(InternalPrice_P * Multiplicator_L, 0, 1), 1,
          StrLen(Format(InternalPrice_P * Multiplicator_L, 0, 1)) - (DecLength_L - 2)) + Filler_L);
    end;

    procedure PadStringfromLeft(StringToPad_P: Text[250]; Filler_P: Text[1]; Length_P: Integer): Text[250]
    begin
        while StrLen(StringToPad_P) < Length_P do begin
            StringToPad_P := Filler_P + StringToPad_P;
        end;

        exit(StringToPad_P);
    end;

    procedure GetFileName(MessageName_P: Text[6]; ILNReceiver_P: Code[13]; DocumentNo_P: Code[20]): Text[250]
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
        EDISetup_LT: Record "BET FN EDI Setup";
        GLN_LT: Record "BET FN GLN";
        ExportPath_L: Text;
    begin
        EDISetup_LT.Get();

        ExportPath_L := EDISetup_LT."EDI Export Path";

        FashionSetup_LT.Get();
        if FashionSetup_LT."Test Database" then begin
            EDISetup_LT.TestField("EDI Test Export Path");
            ExportPath_L := EDISetup_LT."EDI Test Export Path";
        end else begin
            EDISetup_LT.TestField("EDI Export Path");
            if ILNReceiver_P <> '' then begin
                if GLN_LT.Get(ILNReceiver_P) then
                    if GLN_LT."Alternative Export Path" <> '' then
                        ExportPath_L := GLN_LT."Alternative Export Path";
            end;
        end;

        exit(ExportPath_L + MessageName_P + DocumentNo_P + Format(WorkDate(), 8, '<Year4><Month,2><Day,2>') +
          PadStringfromLeft(DelChr(Format(Time()), '=', '.,:/ '), '0', 6));
    end;

    procedure CreateSizeString(SizeRunCode_P: Code[10]; SizeCode_P: Code[10]): Text[35]
    begin
        exit(SizeRunCode_P + ' ' + SizeCode_P);
    end;

    procedure GetEDIUnitOfMeasure(UnitOfMeasureCode_P: Code[10]): Text[3]
    var
        UnitOfMeasure_LT: Record "Unit of Measure";
    begin
        UnitOfMeasure_LT.Get(UnitOfMeasureCode_P);
        UnitOfMeasure_LT.TestField("BET FN EDI Unit Of Meas Code");
        exit(UnitOfMeasure_LT."BET FN EDI Unit Of Meas Code");
    end;

    procedure GetEDICurrency(CurrencyCode_P: Code[10]): Text[3]
    var
        EDISetup_LT: Record "BET FN EDI Setup";
        Currency_LT: Record Currency;
    begin
        if CurrencyCode_P = '' then begin
            EDISetup_LT.Get();
            EDISetup_LT.TestField("LCY Code ISO");
            exit(EDISetup_LT."LCY Code ISO");
        end;

        Currency_LT.Get(CurrencyCode_P);
        Currency_LT.TestField(Currency_LT."ISO Code");
        exit(Currency_LT."ISO Code");
    end;

    procedure GetEDICountry(CountryCode_P: Code[10]): Text[3]
    var
        Country_LT: Record "Country/Region";
    begin
        if CountryCode_P = '' then
            exit;

        Country_LT.Get(CountryCode_P);
        Country_LT.TestField("ISO Code");
        exit(Country_LT."ISO Code");
    end;

    procedure GetVATID(ParticipantType_P: Integer; InternalParticipantNo_P: Code[20]; ReturnOwnVATID_P: Boolean): Text[20]
    var
        CompanyInfo_LT: Record "Company Information";
        Customer_LT: Record Customer;
        Vendor_LT: Record Vendor;
    begin
        if ReturnOwnVATID_P then begin
            CompanyInfo_LT.Get();
            CompanyInfo_LT.TestField("VAT Registration No.");
            exit(CompanyInfo_LT."VAT Registration No.");
        end;

        case ParticipantType_P of
            0:
                begin
                    Vendor_LT.Get(InternalParticipantNo_P);
                    Vendor_LT.TestField("VAT Registration No.");
                    exit(Vendor_LT."VAT Registration No.");
                end;
            1:
                begin
                    Customer_LT.Get(InternalParticipantNo_P);
                    Customer_LT.TestField("VAT Registration No.");
                    exit(Customer_LT."VAT Registration No.");
                end;
        end;
    end;

    procedure ConvertInternalWeight(InternalWeight_P: Decimal): Text[21]
    var
        DecLength_L: Integer;
        Multiplicator_L: Integer;
        Filler_L: Text[2];
    begin
        DecLength_L := StrLen(Format(InternalWeight_P)) - StrLen(Format(Round(InternalWeight_P, 1))) - 1;
        case DecLength_L of
            0:
                begin
                    Multiplicator_L := 1;
                    DecLength_L := 3;
                    Filler_L := '000';
                end;
            1:
                begin
                    Multiplicator_L := 10;
                    DecLength_L := 3;
                    Filler_L := '00';
                end;
            2:
                begin
                    Multiplicator_L := 100;
                    DecLength_L := 3;
                    Filler_L := '0';
                end;
            3:
                Multiplicator_L := 1000;
            else begin
                    Multiplicator_L := 1000;
                    DecLength_L := DecLength_L + 1;
                end;
        end;

        exit(CopyStr(Format(InternalWeight_P * Multiplicator_L, 0, 1), 1,
          StrLen(Format(InternalWeight_P * Multiplicator_L, 0, 1)) - (DecLength_L - 3)) + Filler_L);
    end;

    procedure MoveEDIRecordToArchive(RecRefToMove_PTR: RecordRef)
    var
        INORDRSPHeader_LT: Record "BET FN IN ORDRSP Header";
        INORDRSPLine_LT: Record "BET FN IN ORDRSP Line";
        INORDRSPHeaderArchive_LT: Record "BET FN IN ORDRSP Hdr Archive";
        INORDRSPLineArchive_LT: Record "BET FN IN ORDRSP Line Archive";
        INDESADVHeader_LT: Record "BET FN IN DESADV Header";
        INDESADVLine_LT: Record "BET FN IN DESADV Line";
        INDESADVHeaderArchive_LT: Record "BET FN IN DESADV Header Arch";
        INDESADVLineArchive_LT: Record "BET FN IN DESADV Line Arch";
        INPRICATLine_LT: Record "BET FN IN PRICAT Line";
        INPRICATLineArchive_LT: Record "BET FN IN PRICAT Line Archive";
        ININVOICHeader_LT: Record "BET FN IN INVOIC Header";
        ININVOICLine_LT: Record "BET FN IN INVOIC Line";
        ININVOICHeaderArchive_LT: Record "BET FN IN INVOIC Header Arch";
        ININVOICLineArchive_LT: Record "BET FN IN INVOIC Line Archive";
        ININVOICHeaderExtension_LT: Record "BET FN IN INVOIC Header Ext";
        ININVOICHeaderExtArchive_LT: Record "BET FN IN INVOIC Hdr Ext Arch";
        INORDERSHeader_LT: Record "BET FN IN ORDERS Header";
        INORDERSHeaderArchive_LT: Record "BET FN IN ORDERS Header Arch";
        INORDERSLine_LT: Record "BET FN IN Orders Line";
        INORDERSLineArchive_LT: Record "BET FN IN ORDERS Line Archive";
        INSLSRPTHeader_LT: Record "BET FN IN SLSRPT Header";
        INSLSRPTHeaderArchive_LT: Record "BET FN IN SLSRPT Header Arch";
        INSLSRPTLine_LT: Record "BET FN IN SLSRPT Line";
        INSLSRPTLineArchive_LT: Record "BET FN IN SLSRPT Line Archive";
        ININVRPTHeader_LT: Record "BET FN IN INVRPT Header";
        ININVRPTHeaderArchive_LT: Record "BET FN IN INVRPT Header Arch";
        ININVRPTLine_LT: Record "BET FN IN INVRPT Line";
        ININVRPTLineArchive_LT: Record "BET FN IN INVRPT Line Archive";
        EDIErrorCodesAssigned_LT: Record "BET FN EDI Error Codes Assgd";
        EDIErrorCodesAssArchive_LT: Record "BET FN EDI Error Codes  Arch";
        FieldRef1_LFR: FieldRef;
        FieldRef2_LFR: FieldRef;
        FieldRef3_LFR: FieldRef;
        FieldRef4_LFR: FieldRef;
        IntegerBuffer_L: Integer;
    begin
        case RecRefToMove_PTR.Name() of
            INORDRSPHeader_LT.TableName():
                begin
                    FieldRef1_LFR := RecRefToMove_PTR.Field(INORDRSPHeader_LT.FieldNo("No."));
                    INORDRSPHeader_LT.Get(FieldRef1_LFR.Value());

                    INORDRSPHeaderArchive_LT.Reset();
                    INORDRSPHeaderArchive_LT.SetRange("No.", INORDRSPHeader_LT."No.");
                    IntegerBuffer_L := INORDRSPHeaderArchive_LT.Count();
                    INORDRSPHeaderArchive_LT.Reset();

                    INORDRSPHeaderArchive_LT.Init();
                    INORDRSPHeaderArchive_LT.TransferFields(INORDRSPHeader_LT);
                    INORDRSPHeaderArchive_LT."Time Archived" := Time();
                    INORDRSPHeaderArchive_LT."Date Archived" := WorkDate();
                    INORDRSPHeaderArchive_LT."Archived By" := UserId();
                    INORDRSPHeaderArchive_LT."Version No." := IntegerBuffer_L + 1;
                    INORDRSPHeaderArchive_LT.Insert();
                end;
            INORDRSPLine_LT.TableName():
                begin
                    FieldRef1_LFR := RecRefToMove_PTR.Field(INORDRSPLine_LT.FieldNo("Document No."));
                    FieldRef2_LFR := RecRefToMove_PTR.Field(INORDRSPLine_LT.FieldNo("Line No."));
                    INORDRSPLine_LT.Get(FieldRef1_LFR.Value(), FieldRef2_LFR.Value());

                    INORDRSPLineArchive_LT.Reset();
                    INORDRSPLineArchive_LT.SetRange("Document No.", INORDRSPLine_LT."Document No.");
                    INORDRSPLineArchive_LT.SetRange("Line No.", INORDRSPLine_LT."Line No.");
                    IntegerBuffer_L := INORDRSPLineArchive_LT.Count();
                    INORDRSPLineArchive_LT.Reset();

                    INORDRSPLineArchive_LT.Init();
                    INORDRSPLineArchive_LT.TransferFields(INORDRSPLine_LT);
                    INORDRSPLineArchive_LT."Time Archived" := Time();
                    INORDRSPLineArchive_LT."Date Archived" := WorkDate();
                    INORDRSPLineArchive_LT."Archived By" := UserId();
                    INORDRSPLineArchive_LT."Version No." := IntegerBuffer_L + 1;
                    INORDRSPLineArchive_LT.Insert();
                end;
            INDESADVHeader_LT.TableName():
                begin
                    FieldRef1_LFR := RecRefToMove_PTR.Field(INDESADVHeader_LT.FieldNo("No."));
                    INDESADVHeader_LT.Get(FieldRef1_LFR.Value());

                    INDESADVHeaderArchive_LT.Reset();
                    INDESADVHeaderArchive_LT.SetRange("No.", INDESADVHeader_LT."No.");
                    IntegerBuffer_L := INDESADVHeaderArchive_LT.Count();
                    INDESADVHeaderArchive_LT.Reset();

                    INDESADVHeaderArchive_LT.Init();
                    INDESADVHeaderArchive_LT.TransferFields(INDESADVHeader_LT);
                    INDESADVHeaderArchive_LT."Time Archived" := Time();
                    INDESADVHeaderArchive_LT."Date Archived" := WorkDate();
                    INDESADVHeaderArchive_LT."Archived By" := UserId();
                    INDESADVHeaderArchive_LT."Version No." := IntegerBuffer_L + 1;
                    INDESADVHeaderArchive_LT.Insert();
                end;
            INDESADVLine_LT.TableName():
                begin
                    FieldRef1_LFR := RecRefToMove_PTR.Field(INDESADVLine_LT.FieldNo("Document No."));
                    FieldRef2_LFR := RecRefToMove_PTR.Field(INDESADVLine_LT.FieldNo("Line No."));
                    INDESADVLine_LT.Get(FieldRef1_LFR.Value(), FieldRef2_LFR.Value());

                    INDESADVLineArchive_LT.Reset();
                    INDESADVLineArchive_LT.SetRange("Document No.", INDESADVLine_LT."Document No.");
                    INDESADVLineArchive_LT.SetRange("Line No.", INDESADVLine_LT."Line No.");
                    IntegerBuffer_L := INDESADVLineArchive_LT.Count();
                    INDESADVLineArchive_LT.Reset();

                    INDESADVLineArchive_LT.Init();
                    INDESADVLineArchive_LT.TransferFields(INDESADVLine_LT);
                    INDESADVLineArchive_LT."Time Archived" := Time();
                    INDESADVLineArchive_LT."Date Archived" := WorkDate();
                    INDESADVLineArchive_LT."Archived By" := UserId();
                    INDESADVLineArchive_LT."Version No." := IntegerBuffer_L + 1;
                    INDESADVLineArchive_LT.Insert();
                end;
            INPRICATLine_LT.TableName():
                begin
                    FieldRef1_LFR := RecRefToMove_PTR.Field(INPRICATLine_LT.FieldNo("Document No."));
                    FieldRef2_LFR := RecRefToMove_PTR.Field(INPRICATLine_LT.FieldNo("Line No."));
                    INPRICATLine_LT.Get(FieldRef1_LFR.Value(), FieldRef2_LFR.Value());

                    INPRICATLineArchive_LT.Reset();
                    INPRICATLineArchive_LT.SetRange("Document No.", INPRICATLine_LT."Document No.");
                    INPRICATLineArchive_LT.SetRange("Line No.", INPRICATLine_LT."Line No.");
                    IntegerBuffer_L := INPRICATLineArchive_LT.Count();
                    INPRICATLineArchive_LT.Reset();

                    INPRICATLineArchive_LT.Init();
                    INPRICATLineArchive_LT.TransferFields(INPRICATLine_LT);
                    INPRICATLineArchive_LT."Time Archived" := Time();
                    INPRICATLineArchive_LT."Date Archived" := WorkDate();
                    INPRICATLineArchive_LT."Archived By" := UserId();
                    INPRICATLineArchive_LT."Version No." := IntegerBuffer_L + 1;
                    INPRICATLineArchive_LT.Insert();
                end;
            ININVOICHeader_LT.TableName():
                begin
                    FieldRef1_LFR := RecRefToMove_PTR.Field(ININVOICHeader_LT.FieldNo("No."));
                    ININVOICHeader_LT.Get(FieldRef1_LFR.Value());

                    ININVOICHeaderArchive_LT.Reset();
                    ININVOICHeaderArchive_LT.SetRange("No.", ININVOICHeader_LT."No.");
                    IntegerBuffer_L := ININVOICHeaderArchive_LT.Count();
                    ININVOICHeaderArchive_LT.Reset();

                    ININVOICHeaderArchive_LT.Init();
                    ININVOICHeaderArchive_LT.TransferFields(ININVOICHeader_LT);
                    ININVOICHeaderArchive_LT."Time Archived" := Time();
                    ININVOICHeaderArchive_LT."Date Archived" := WorkDate();
                    ININVOICHeaderArchive_LT."Archived By" := UserId();
                    ININVOICHeaderArchive_LT."Version No." := IntegerBuffer_L + 1;
                    ININVOICHeaderArchive_LT.Insert();
                end;
            ININVOICHeaderExtension_LT.TableName():
                begin
                    FieldRef1_LFR := RecRefToMove_PTR.Field(ININVOICHeaderExtension_LT.FieldNo("No."));
                    ININVOICHeaderExtension_LT.Get(FieldRef1_LFR.Value());

                    ININVOICHeaderExtArchive_LT.Reset();
                    ININVOICHeaderExtArchive_LT.SetRange("No.", ININVOICHeaderExtension_LT."No.");
                    IntegerBuffer_L := ININVOICHeaderExtArchive_LT.Count();
                    ININVOICHeaderExtArchive_LT.Reset();

                    ININVOICHeaderExtArchive_LT.Init();
                    ININVOICHeaderExtArchive_LT.TransferFields(ININVOICHeaderExtension_LT);
                    ININVOICHeaderExtArchive_LT."Time Archived" := Time();
                    ININVOICHeaderExtArchive_LT."Date Archived" := WorkDate();
                    ININVOICHeaderExtArchive_LT."Archived By" := UserId();
                    ININVOICHeaderExtArchive_LT."Version No." := IntegerBuffer_L + 1;
                    ININVOICHeaderExtArchive_LT.Insert();
                end;
            ININVOICLine_LT.TableName():
                begin
                    FieldRef1_LFR := RecRefToMove_PTR.Field(ININVOICLine_LT.FieldNo("Document No."));
                    FieldRef2_LFR := RecRefToMove_PTR.Field(ININVOICLine_LT.FieldNo("Line No."));
                    ININVOICLine_LT.Get(FieldRef1_LFR.Value(), FieldRef2_LFR.Value());

                    ININVOICLineArchive_LT.Reset();
                    ININVOICLineArchive_LT.SetRange("Document No.", ININVOICLine_LT."Document No.");
                    ININVOICLineArchive_LT.SetRange("Line No.", ININVOICLine_LT."Line No.");
                    IntegerBuffer_L := ININVOICLineArchive_LT.Count();
                    ININVOICLineArchive_LT.Reset();

                    ININVOICLineArchive_LT.Init();
                    ININVOICLineArchive_LT.TransferFields(ININVOICLine_LT);
                    ININVOICLineArchive_LT."Time Archived" := Time();
                    ININVOICLineArchive_LT."Date Archived" := WorkDate();
                    ININVOICLineArchive_LT."Archived By" := UserId();
                    ININVOICLineArchive_LT."Version No." := IntegerBuffer_L + 1;
                    ININVOICLineArchive_LT.Insert();
                end;
            INORDERSHeader_LT.TableName():
                begin
                    FieldRef1_LFR := RecRefToMove_PTR.Field(INORDERSHeader_LT.FieldNo("No."));
                    INORDERSHeader_LT.Get(FieldRef1_LFR.Value());

                    INORDERSHeaderArchive_LT.Reset();
                    INORDERSHeaderArchive_LT.SetRange("No.", INORDERSHeader_LT."No.");
                    IntegerBuffer_L := INORDERSHeaderArchive_LT.Count();
                    INORDERSHeaderArchive_LT.Reset();

                    INORDERSHeaderArchive_LT.Init();
                    INORDERSHeaderArchive_LT.TransferFields(INORDERSHeader_LT);
                    INORDERSHeaderArchive_LT."Time Archived" := Time();
                    INORDERSHeaderArchive_LT."Date Archived" := WorkDate();
                    INORDERSHeaderArchive_LT."Archived By" := UserId();
                    INORDERSHeaderArchive_LT."Version No." := IntegerBuffer_L + 1;
                    INORDERSHeaderArchive_LT.Insert();
                end;
            INORDERSLine_LT.TableName():
                begin
                    FieldRef1_LFR := RecRefToMove_PTR.Field(INORDERSLine_LT.FieldNo("Document No."));
                    FieldRef2_LFR := RecRefToMove_PTR.Field(INORDERSLine_LT.FieldNo("Line No."));
                    INORDERSLine_LT.Get(FieldRef1_LFR.Value(), FieldRef2_LFR.Value());

                    INORDERSLineArchive_LT.Reset();
                    INORDERSLineArchive_LT.SetRange("Document No.", INORDERSLine_LT."Document No.");
                    INORDERSLineArchive_LT.SetRange("Line No.", INORDERSLine_LT."Line No.");
                    IntegerBuffer_L := INORDERSLineArchive_LT.Count();
                    INORDERSLineArchive_LT.Reset();

                    INORDERSLineArchive_LT.Init();
                    INORDERSLineArchive_LT.TransferFields(INORDERSLine_LT);
                    INORDERSLineArchive_LT."Time Archived" := Time();
                    INORDERSLineArchive_LT."Date Archived" := WorkDate();
                    INORDERSLineArchive_LT."Archived By" := UserId();
                    INORDERSLineArchive_LT."Version No." := IntegerBuffer_L + 1;
                    INORDERSLineArchive_LT.Insert();
                end;
            INSLSRPTHeader_LT.TableName():
                begin
                    FieldRef1_LFR := RecRefToMove_PTR.Field(INSLSRPTHeader_LT.FieldNo("No."));
                    INSLSRPTHeader_LT.Get(FieldRef1_LFR.Value());

                    INSLSRPTHeaderArchive_LT.Reset();
                    INSLSRPTHeaderArchive_LT.SetRange("No.", INSLSRPTHeader_LT."No.");
                    IntegerBuffer_L := INSLSRPTHeaderArchive_LT.Count();
                    INSLSRPTHeaderArchive_LT.Reset();

                    INSLSRPTHeaderArchive_LT.Init();
                    INSLSRPTHeaderArchive_LT.TransferFields(INSLSRPTHeader_LT);
                    INSLSRPTHeaderArchive_LT."Time Archived" := Time();
                    INSLSRPTHeaderArchive_LT."Date Archived" := WorkDate();
                    INSLSRPTHeaderArchive_LT."Archived By" := UserId();
                    INSLSRPTHeaderArchive_LT."Version No." := IntegerBuffer_L + 1;
                    INSLSRPTHeaderArchive_LT.Insert();
                end;
            INSLSRPTLine_LT.TableName():
                begin
                    FieldRef1_LFR := RecRefToMove_PTR.Field(INSLSRPTLine_LT.FieldNo("Document No."));
                    FieldRef2_LFR := RecRefToMove_PTR.Field(INSLSRPTLine_LT.FieldNo("Line No."));
                    INSLSRPTLine_LT.Get(FieldRef1_LFR.Value(), FieldRef2_LFR.Value());

                    INSLSRPTLineArchive_LT.Reset();
                    INSLSRPTLineArchive_LT.SetRange("Document No.", INSLSRPTLine_LT."Document No.");
                    INSLSRPTLineArchive_LT.SetRange("Line No.", INSLSRPTLine_LT."Line No.");
                    IntegerBuffer_L := INSLSRPTLineArchive_LT.Count();
                    INSLSRPTLineArchive_LT.Reset();

                    INSLSRPTLineArchive_LT.Init();
                    INSLSRPTLineArchive_LT.TransferFields(INSLSRPTLine_LT);
                    INSLSRPTLineArchive_LT."Time Archived" := Time();
                    INSLSRPTLineArchive_LT."Date Archived" := WorkDate();
                    INSLSRPTLineArchive_LT."Archived By" := UserId();
                    INSLSRPTLineArchive_LT."Version No." := IntegerBuffer_L + 1;
                    INSLSRPTLineArchive_LT.Insert();
                end;
            ININVRPTHeader_LT.TableName():
                begin
                    FieldRef1_LFR := RecRefToMove_PTR.Field(ININVRPTHeader_LT.FieldNo("No."));
                    ININVRPTHeader_LT.Get(FieldRef1_LFR.Value());

                    ININVRPTHeaderArchive_LT.Reset();
                    ININVRPTHeaderArchive_LT.SetRange("No.", ININVRPTHeader_LT."No.");
                    IntegerBuffer_L := ININVRPTHeaderArchive_LT.Count();
                    ININVRPTHeaderArchive_LT.Reset();

                    ININVRPTHeaderArchive_LT.Init();
                    ININVRPTHeaderArchive_LT.TransferFields(ININVRPTHeader_LT);
                    ININVRPTHeaderArchive_LT."Time Archived" := Time();
                    ININVRPTHeaderArchive_LT."Date Archived" := WorkDate();
                    ININVRPTHeaderArchive_LT."Archived By" := UserId();
                    ININVRPTHeaderArchive_LT."Version No." := IntegerBuffer_L + 1;
                    ININVRPTHeaderArchive_LT.Insert();
                end;
            ININVRPTLine_LT.TableName():
                begin
                    FieldRef1_LFR := RecRefToMove_PTR.Field(ININVRPTLine_LT.FieldNo("Document No."));
                    FieldRef2_LFR := RecRefToMove_PTR.Field(ININVRPTLine_LT.FieldNo("Line No."));
                    ININVRPTLine_LT.Get(FieldRef1_LFR.Value(), FieldRef2_LFR.Value());

                    ININVRPTLineArchive_LT.Reset();
                    ININVRPTLineArchive_LT.SetRange("Document No.", ININVRPTLine_LT."Document No.");
                    ININVRPTLineArchive_LT.SetRange("Line No.", ININVRPTLine_LT."Line No.");
                    IntegerBuffer_L := ININVRPTLineArchive_LT.Count();
                    ININVRPTLineArchive_LT.Reset();

                    ININVRPTLineArchive_LT.Init();
                    ININVRPTLineArchive_LT.TransferFields(ININVRPTLine_LT);
                    ININVRPTLineArchive_LT."Time Archived" := Time();
                    ININVRPTLineArchive_LT."Date Archived" := WorkDate();
                    ININVRPTLineArchive_LT."Archived By" := UserId();
                    ININVRPTLineArchive_LT."Version No." := IntegerBuffer_L + 1;
                    ININVRPTLineArchive_LT.Insert();
                end;


            //BEDAV FL 09.02.17...
            EDIErrorCodesAssigned_LT.TableName():
                begin
                    FieldRef1_LFR := RecRefToMove_PTR.Field(EDIErrorCodesAssigned_LT.FieldNo("Source Type"));
                    FieldRef2_LFR := RecRefToMove_PTR.Field(EDIErrorCodesAssigned_LT.FieldNo("Source No."));
                    FieldRef3_LFR := RecRefToMove_PTR.Field(EDIErrorCodesAssigned_LT.FieldNo("Source Line No."));
                    FieldRef4_LFR := RecRefToMove_PTR.Field(EDIErrorCodesAssigned_LT.FieldNo("Entry No."));
                    EDIErrorCodesAssigned_LT.Get(FieldRef1_LFR.Value(), FieldRef2_LFR.Value(), FieldRef3_LFR.Value(), FieldRef4_LFR.Value());

                    EDIErrorCodesAssArchive_LT.Reset();
                    EDIErrorCodesAssArchive_LT.SetRange("Source Type", EDIErrorCodesAssigned_LT."Source Type");
                    EDIErrorCodesAssArchive_LT.SetRange("Source No.", EDIErrorCodesAssigned_LT."Source No.");
                    EDIErrorCodesAssArchive_LT.SetRange("Source Line No.", EDIErrorCodesAssigned_LT."Source Line No.");
                    EDIErrorCodesAssArchive_LT.SetRange("Entry No.", EDIErrorCodesAssigned_LT."Entry No.");
                    IntegerBuffer_L := EDIErrorCodesAssArchive_LT.Count();
                    EDIErrorCodesAssArchive_LT.Reset();

                    EDIErrorCodesAssArchive_LT.Init();
                    EDIErrorCodesAssArchive_LT.TransferFields(EDIErrorCodesAssigned_LT);
                    EDIErrorCodesAssArchive_LT."Time Archived" := Time();
                    EDIErrorCodesAssArchive_LT."Date Archived" := WorkDate();
                    EDIErrorCodesAssArchive_LT."Archived By" := UserId();
                    EDIErrorCodesAssArchive_LT."Version No." := IntegerBuffer_L + 1;

                    EDIErrorCodesAssArchive_LT.Insert();
                end;
        // ...BEDAV FL 09.02.17
        end;
    end;

    procedure ConvertOutCharacters(var Line_P: Text[1024])
    begin
        Line_P := ConvertStr(Line_P, 'Ä', '');
        Line_P := ConvertStr(Line_P, 'ä', 'õ');
        Line_P := ConvertStr(Line_P, 'Ö', 'Í');
        Line_P := ConvertStr(Line_P, 'ö', '÷');
        Line_P := ConvertStr(Line_P, 'Ü', 'œ');
        Line_P := ConvertStr(Line_P, 'ü', '³');
        Line_P := ConvertStr(Line_P, 'ß', '');
    end;

    procedure RollbackImport(TableNo_P: Integer; EventNo_P: Code[20])
    var
        INPRICATHeader_LT: Record "BET FN IN PRICAT Header";
        INPRICALine_LT: Record "BET FN IN PRICAT Line";
        INORDERSHeader_LT: Record "BET FN IN ORDERS Header";
        INORDERSLine_LT: Record "BET FN IN Orders Line";
        INSLSRPTHeader_LT: Record "BET FN IN SLSRPT Header";
        INSLSRPTLine_LT: Record "BET FN IN SLSRPT Line";
        ININVRPTHeader_LT: Record "BET FN IN INVRPT Header";
        ININVRPTLine_LT: Record "BET FN IN INVRPT Line";
        INORDRSPHeader_LT: Record "BET FN IN ORDRSP Header";
        INORDRSPLine_LT: Record "BET FN IN ORDRSP Line";
        ININVOICHeader_LT: Record "BET FN IN INVOIC Header";
        ININVOICLine_LT: Record "BET FN IN INVOIC Line";
        INDESADVHeader_LT: Record "BET FN IN DESADV Header";
        INDESADVLine_LT: Record "BET FN IN DESADV Line";
        ININVOICHeaderExtension_LT: Record "BET FN IN INVOIC Header Ext";
    begin
        // kein Kopf.deleteall(true) möglich wegen evtl. Archivierung

        case TableNo_P of
            Database::"BET FN IN PRICAT Header":
                begin
                    INPRICATHeader_LT.Reset();
                    INPRICATHeader_LT.SetRange(INPRICATHeader_LT."Event No.", EventNo_P);
                    if INPRICATHeader_LT.Find('-') then begin
                        repeat
                            INPRICALine_LT.Reset();
                            INPRICALine_LT.SetRange("Document No.", INPRICATHeader_LT."No.");
                            INPRICALine_LT.DeleteAll();
                        until INPRICATHeader_LT.Next() = 0;
                        INPRICATHeader_LT.DeleteAll();
                    end;
                end;
            Database::"BET FN IN ORDERS Header":
                begin
                    INORDERSHeader_LT.Reset();
                    INORDERSHeader_LT.SetRange(INORDERSHeader_LT."Event No.", EventNo_P);
                    if INORDERSHeader_LT.Find('-') then begin
                        repeat
                            INORDERSLine_LT.Reset();
                            INORDERSLine_LT.SetRange("Document No.", INORDERSHeader_LT."No.");
                            INORDERSLine_LT.DeleteAll();
                        until INORDERSHeader_LT.Next() = 0;
                        INORDERSHeader_LT.DeleteAll();
                    end;
                end;
            Database::"BET FN IN SLSRPT Header":
                begin
                    INSLSRPTHeader_LT.Reset();
                    INSLSRPTHeader_LT.SetRange(INSLSRPTHeader_LT."Event No.", EventNo_P);
                    if INSLSRPTHeader_LT.Find('-') then begin
                        repeat
                            INSLSRPTLine_LT.Reset();
                            INSLSRPTLine_LT.SetRange("Document No.", INSLSRPTHeader_LT."No.");
                            INSLSRPTLine_LT.DeleteAll();
                        until INSLSRPTHeader_LT.Next() = 0;
                        INSLSRPTHeader_LT.DeleteAll();
                    end;
                end;
            Database::"BET FN IN INVRPT Header":
                begin
                    ININVRPTHeader_LT.Reset();
                    ININVRPTHeader_LT.SetRange(ININVRPTHeader_LT."Event No.", EventNo_P);
                    if ININVRPTHeader_LT.Find('-') then begin
                        repeat
                            ININVRPTLine_LT.Reset();
                            ININVRPTLine_LT.SetRange("Document No.", ININVRPTHeader_LT."No.");
                            ININVRPTLine_LT.DeleteAll();
                        until ININVRPTHeader_LT.Next() = 0;
                        ININVRPTHeader_LT.DeleteAll();
                    end;
                end;
            Database::"BET FN IN ORDRSP Header":
                begin
                    INORDRSPHeader_LT.Reset();
                    INORDRSPHeader_LT.SetRange(INORDRSPHeader_LT."Event No.", EventNo_P);
                    if INORDRSPHeader_LT.Find('-') then begin
                        repeat
                            INORDRSPLine_LT.Reset();
                            INORDRSPLine_LT.SetRange("Document No.", INORDRSPHeader_LT."No.");
                            INORDRSPLine_LT.DeleteAll();
                        until INORDRSPHeader_LT.Next() = 0;
                        INORDRSPHeader_LT.DeleteAll();
                    end;
                end;
            Database::"BET FN IN INVOIC Header":
                begin
                    ININVOICHeader_LT.Reset();
                    ININVOICHeader_LT.SetRange(ININVOICHeader_LT."Event No.", EventNo_P);
                    if ININVOICHeader_LT.Find('-') then begin
                        repeat
                            ININVOICLine_LT.Reset();
                            ININVOICLine_LT.SetRange("Document No.", ININVOICHeader_LT."No.");
                            ININVOICLine_LT.DeleteAll();

                            if ININVOICHeaderExtension_LT.Get(ININVOICHeader_LT."No.") then
                                ININVOICHeaderExtension_LT.Delete();
                        until ININVOICHeader_LT.Next() = 0;
                        ININVOICHeader_LT.DeleteAll();
                    end;
                end;
            Database::"BET FN IN DESADV Header":
                begin
                    INDESADVHeader_LT.Reset();
                    INDESADVHeader_LT.SetRange(INDESADVHeader_LT."Event No.", EventNo_P);
                    if INDESADVHeader_LT.Find('-') then begin
                        repeat
                            INDESADVLine_LT.Reset();
                            INDESADVLine_LT.SetRange("Document No.", INDESADVHeader_LT."No.");
                            INDESADVLine_LT.DeleteAll();
                        until INDESADVHeader_LT.Next() = 0;
                        INDESADVHeader_LT.DeleteAll();
                    end;
                end;
        end;
    end;

    [Obsolete('Replaced by GetItemReferenceNo().', '17.0')]
    procedure GetItemCrossRefNo(ItemNo_P: Code[20]; VariantCode_P: Code[10]; UnitOfMeasureCode_P: Code[10]; CustomerNo_P: Code[20]): Code[20]
    var
        ItemCrossReference_LT: Record "Item Cross Reference";
    begin
        ItemCrossReference_LT.Reset();
        ItemCrossReference_LT.SetRange("Item No.", ItemNo_P);
        ItemCrossReference_LT.SetRange("Variant Code", VariantCode_P);
        ItemCrossReference_LT.SetRange("Unit of Measure", UnitOfMeasureCode_P);
        ItemCrossReference_LT.SetRange("Cross-Reference Type", ItemCrossReference_LT."Cross-Reference Type"::Customer);
        ItemCrossReference_LT.SetRange("Cross-Reference Type No.", CustomerNo_P);
        if ItemCrossReference_LT.FindFirst() then
            exit(ItemCrossReference_LT."Cross-Reference No.")
        else begin
            ItemCrossReference_LT.SetRange("Variant Code", '');
            if ItemCrossReference_LT.FindFirst() then
                exit(ItemCrossReference_LT."Cross-Reference No.")
        end;
    end;

    procedure GetItemReferenceNo(ItemNo_P: Code[20]; VariantCode_P: Code[10]; UnitOfMeasureCode_P: Code[10]; CustomerNo_P: Code[20]): Code[50]
    var
        ItemReference_LT: Record "Item Reference";
    begin
        ItemReference_LT.Reset();
        ItemReference_LT.SetRange("Item No.", ItemNo_P);
        ItemReference_LT.SetRange("Variant Code", VariantCode_P);
        ItemReference_LT.SetRange("Unit of Measure", UnitOfMeasureCode_P);
        ItemReference_LT.SetRange("Reference Type", ItemReference_LT."Reference Type"::Customer);
        ItemReference_LT.SetRange("Reference Type No.", CustomerNo_P);
        if ItemReference_LT.FindFirst() then
            exit(ItemReference_LT."Reference No.")
        else begin
            ItemReference_LT.SetRange("Variant Code", '');
            if ItemReference_LT.FindFirst() then
                exit(ItemReference_LT."Reference No.")
        end;
    end;

    procedure GetGLN(ParticipantType_P: Option Vendor,Customer,Location,"Ship-to Address",,"Own ILN",,,"Bill-to Address"; InternalParticipantNo_P: Code[20]; Ship_BillToCode_P: Code[10]; Parameter_P: Code[10]; var ErrorText_P: Text): Text[13]
    var
        GLNParticipants_LT: Record "BET FN GLN Participants";
        CouldNotFindUniqueGlnErr: Label 'Could not find unique GLN for internal participant no. %1, type %2 %3.', Comment = '%1 %2 %3';
        CouldNotFindGlnErr: Label 'Could not find GLN for internal participant no. %1, type %2 %3.', Comment = '%1 %2 %3';
    begin
        // BEDAV CZ 10.02.16
        ErrorText_P := '';

        if (InternalParticipantNo_P = '') and
           (ParticipantType_P <> ParticipantType_P::"Own ILN")
        then
            exit('');

        GLNParticipants_LT.Reset();
        GLNParticipants_LT.SetRange("Source Type", ParticipantType_P);
        GLNParticipants_LT.SetRange("Source No.", InternalParticipantNo_P);
        GLNParticipants_LT.SetFilter("Source No. 2", Ship_BillToCode_P);
        GLNParticipants_LT.SetRange("Parameter 1", Parameter_P);

        GLNParticipants_LT.SetRange("Blocked For Export", false);

        // Beachtung des Mandanten für OWN ILN
        if ParticipantType_P = ParticipantType_P::"Own ILN" then
            GLNParticipants_LT.SetRange("Attached to Company", CompanyName());

        // Parameter muss nicht zwingend gefüllt sein!!!
        if GLNParticipants_LT.IsEmpty() then
            GLNParticipants_LT.SetRange("Parameter 1");

        // für eine GLN darf mit den zugehörigen Filtern (u.A. Einkaufsbereich) nicht mehrere Teilnehmer gefunden werden!!!
        if GLNParticipants_LT.Find('-') and (GLNParticipants_LT.Next() <> 0) then begin
            if SkipError_G then
                ErrorText_P := StrSubstNo(CouldNotFindUniqueGlnErr, InternalParticipantNo_P, ParticipantType_P, Ship_BillToCode_P)
            else
                Error(CouldNotFindUniqueGlnErr, InternalParticipantNo_P, ParticipantType_P, Ship_BillToCode_P);

            exit('');
        end;

        if GLNParticipants_LT.FindFirst() then begin
            ErrorText_P := '';
            exit(GLNParticipants_LT.GLN);
        end else begin
            ErrorText_P := StrSubstNo(CouldNotFindGlnErr, InternalParticipantNo_P, ParticipantType_P, Ship_BillToCode_P);
            exit('');
        end;
    end;

    procedure GetInternalParticipantNo(GLN_P: Code[13]; SourceType_P: Option Vendor,Customer,Location,"Ship-to Address",,"Own ILN"; var Parameter_P: Code[10]; var InternalParticipantNo_P: Code[20]; var ErrorText_P: Text[80]): Boolean
    var
        GLNParticipants_LT: Record "BET FN GLN Participants";
        Parameter_L: Code[10];
        CouldNotFindInternalParticipantNoErr: Label 'Could not find internal Participant No for GLN %1 and Type %2.', Comment = '%1 %2';
        NoInternalParticipantForGlnErr: Label 'For GLN %1 there is no internal Participant No. for %2.', Comment = '%1 %2';
    begin
        //Findung der internen Nummer im Kontext des Source Type
        // BEDAV CZ 10.02.16
        ErrorText_P := '';

        Parameter_L := Parameter_P;
        InternalParticipantNo_P := '';

        GLNParticipants_LT.Reset();
        GLNParticipants_LT.SetRange(GLN, GLN_P);
        GLNParticipants_LT.SetRange("Source Type", SourceType_P);
        if Parameter_L <> '' then
            GLNParticipants_LT.SetFilter("Parameter 1", '%1|%2', '', Parameter_L);

        if GLNParticipants_LT.FindFirst() and
           (GLNParticipants_LT.Next() = 0)
        then begin
            InternalParticipantNo_P := GLNParticipants_LT."Source No.";
            Parameter_P := GLNParticipants_LT."Parameter 1";
        end else
            if not GLNParticipants_LT.IsEmpty() then begin
                InternalParticipantNo_P := '';
                ErrorText_P := StrSubstNo(CouldNotFindInternalParticipantNoErr, GLN_P, SourceType_P);
                exit(false); //BEDAV BL 03.05.2016 TRUE -> FALSE
            end else
                if (SourceType_P = SourceType_P::"Own ILN") then begin
                    ErrorText_P := StrSubstNo(NoInternalParticipantForGlnErr, GLN_P, SourceType_P);
                    exit(false);
                end;

        if (InternalParticipantNo_P = '') then begin
            if (SourceType_P <> SourceType_P::"Own ILN") then begin
                ErrorText_P := StrSubstNo(NoInternalParticipantForGlnErr, GLN_P, SourceType_P);
                exit(false);
            end;
        end;

        exit(true);
    end;

    procedure GetInternalParticipantNo2(GLN_P: Code[13]; SourceType_P: Option Vendor,Customer,Location,"Ship-to Address",,"Own ILN"; var Parameter_P: Code[10]; var InternalParticipantNo_P: Code[20]; var InternalParticipantNo2_P: Code[10]; var ErrorText_P: Text[80]): Boolean
    var
        GLNParticipants_LT: Record "BET FN GLN Participants";
        Parameter_L: Code[10];
        CouldNotFindInternalParticipantNoErr: Label 'Could not find internal Participant No for GLN %1 and Type %2.', Comment = '%1 %2';
        NoInternalParticipantNoForGlnErr: Label 'For GLN %1 there is no internal Participant No. for %2.', Comment = '%1 %2';
    begin
        //BEDAV BL 03.05.2016
        //Finden der Ship-to Address
        //Für das Finden der Ship-to Adress muss die SourceNo vorgeben sein

        ErrorText_P := '';
        InternalParticipantNo2_P := '';

        Parameter_L := Parameter_P;

        GLNParticipants_LT.Reset();
        GLNParticipants_LT.SetRange(GLN, GLN_P);
        GLNParticipants_LT.SetRange("Source Type", SourceType_P);
        GLNParticipants_LT.SetRange("Source No.", InternalParticipantNo_P);

        if Parameter_L <> '' then
            GLNParticipants_LT.SetFilter("Parameter 1", '%1|%2', '', Parameter_L);

        if GLNParticipants_LT.FindFirst() and
           (GLNParticipants_LT.Next() = 0)
        then begin
            InternalParticipantNo2_P := GLNParticipants_LT."Source No. 2"; //Lief. an Adresse füllen
            Parameter_P := GLNParticipants_LT."Parameter 1";
        end else
            if not GLNParticipants_LT.IsEmpty() then begin
                InternalParticipantNo_P := '';
                ErrorText_P := StrSubstNo(CouldNotFindInternalParticipantNoErr, GLN_P, SourceType_P);
                exit(false);
            end;

        if (InternalParticipantNo2_P = '') then begin
            ErrorText_P := StrSubstNo(NoInternalParticipantNoForGlnErr, GLN_P, SourceType_P);
            exit(false);
        end;

        exit(true);
    end;

    procedure GetSenderFromEdiPartnerCode(EdiPartnerCode_P: Code[10]; Parameter_P: Code[10]; var ErrorText_P: Text) GLN_RP: Code[13]
    var
        EDIPartner_LT: Record "BET FN EDI Partner";
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
    begin
        // BEDAV CZ 10.02.16
        //Funktion zur Bestimmung der Sender ID für ausgehende Nachrichten...
        GLN_RP := '';

        if EdiPartnerCode_P = '' then
            exit(GLN_RP);

        EDIPartner_LT.Get(EdiPartnerCode_P);

        Clear(EDIMgt_LC);
        EDIMgt_LC.SetSkipError(true);
        case EDIPartner_LT."Message Sender Type" of
            EDIPartner_LT."Message Sender Type"::"Own GLN":
                GLN_RP := EDIMgt_LC.GetGLN(5, '', '', Parameter_P, ErrorText_P);
            EDIPartner_LT."Message Sender Type"::Customer:
                GLN_RP := EDIMgt_LC.GetGLN(1, EDIPartner_LT."Message Sender", '', Parameter_P, ErrorText_P);
            EDIPartner_LT."Message Sender Type"::Vendor:
                GLN_RP := EDIMgt_LC.GetGLN(0, EDIPartner_LT."Message Sender", '', Parameter_P, ErrorText_P);
        end;

        exit(GLN_RP);
    end;

    procedure GetReceiverFromEdiPartnerCode(EdiPartnerCode_P: Code[10]; Parameter_P: Code[10]; var ErrorText_P: Text) GLN_RP: Code[13]
    var
        EDIPartner_LT: Record "BET FN EDI Partner";
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
    begin
        // BEDAV CZ 10.02.16
        //Funktion zur Bestimmung der Empfänger ID für ausgehende Nachrichten...
        GLN_RP := '';
        ErrorText_P := '';
        if EdiPartnerCode_P = '' then
            exit(GLN_RP);

        EDIPartner_LT.Get(EdiPartnerCode_P);

        Clear(EDIMgt_LC);
        EDIMgt_LC.SetSkipError(true);
        case EDIPartner_LT."Message Receiver Type" of
            EDIPartner_LT."Message Receiver Type"::"Own GLN":
                GLN_RP := EDIMgt_LC.GetGLN(5, '', '', Parameter_P, ErrorText_P);
            EDIPartner_LT."Message Receiver Type"::Customer:
                GLN_RP := EDIMgt_LC.GetGLN(1, EDIPartner_LT."Message Receiver", '', Parameter_P, ErrorText_P);
            EDIPartner_LT."Message Receiver Type"::Vendor:
                GLN_RP := EDIMgt_LC.GetGLN(0, EDIPartner_LT."Message Receiver", '', Parameter_P, ErrorText_P);
        end;

        exit(GLN_RP);
    end;

    procedure CheckProcess(var ErrorText_P: Text; TableID_P: Integer): Boolean
    var
        EDISetup_LT: Record "BET FN EDI Setup";
        ValueForXIsYErr: Label 'Value for %1 is %3 in %2.', Comment = '%1 %2 %3';
        NoValidInputErr: Label 'No valid Input. Can not process this type of message.';
    begin
        EDISetup_LT.Get();

        case TableID_P of

            Database::"BET FN IN PRICAT Line":
                begin
                    if not EDISetup_LT."Process IN PRICAT" then begin
                        ErrorText_P := StrSubstNo(ValueForXIsYErr, EDISetup_LT.FieldCaption("Process IN PRICAT"), EDISetup_LT.TableCaption(), EDISetup_LT."Process IN PRICAT");
                        exit(false);
                    end;
                end;
            Database::"BET FN IN ORDRSP Header":
                begin
                    if not EDISetup_LT."Process IN ORDRSP" then begin
                        ErrorText_P := StrSubstNo(ValueForXIsYErr, EDISetup_LT.FieldCaption("Process IN ORDRSP"), EDISetup_LT.TableCaption(), EDISetup_LT."Process IN ORDRSP");
                        exit(false);
                    end;
                end;
            Database::"BET FN IN DESADV Header":
                begin
                    if not EDISetup_LT."Process IN DESADV" then begin
                        ErrorText_P := StrSubstNo(ValueForXIsYErr, EDISetup_LT.FieldCaption("Process IN DESADV"), EDISetup_LT.TableCaption(), EDISetup_LT."Process IN DESADV");
                        exit(false);
                    end;
                end;
            Database::"BET FN IN INVOIC Header":
                begin
                    if not EDISetup_LT."Process IN INVOIC" then begin
                        ErrorText_P := StrSubstNo(ValueForXIsYErr, EDISetup_LT.FieldCaption("Process IN INVOIC"), EDISetup_LT.TableCaption(), EDISetup_LT."Process IN INVOIC");
                        exit(false);
                    end;
                end;
            Database::"BET FN IN SLSRPT Header":
                begin
                    if not EDISetup_LT."Process IN SLSRPT" then begin
                        ErrorText_P := StrSubstNo(ValueForXIsYErr, EDISetup_LT.FieldCaption("Process IN SLSRPT"), EDISetup_LT.TableCaption(), EDISetup_LT."Process IN SLSRPT");
                        exit(false);
                    end;
                end;
            Database::"BET FN IN REMADV Header":
                begin
                    if not EDISetup_LT."Process IN REMADV" then begin
                        ErrorText_P := StrSubstNo(ValueForXIsYErr, EDISetup_LT.FieldCaption("Process IN REMADV"), EDISetup_LT.TableCaption(), EDISetup_LT."Process IN REMADV");
                        exit(false);
                    end;
                end;
            Database::"BET FN IN INVRPT Header":
                begin
                    if not EDISetup_LT."Process IN INVRPT" then begin
                        ErrorText_P := StrSubstNo(ValueForXIsYErr, EDISetup_LT.FieldCaption("Process IN INVRPT"), EDISetup_LT.TableCaption(), EDISetup_LT."Process IN INVRPT");
                        exit(false);
                    end;
                end;
            // BEDAV BL 06.04.2016 ...
            Database::"BET FN IN ORDERS Header":
                begin
                    if not EDISetup_LT."Process IN ORDERS" then begin
                        ErrorText_P := StrSubstNo(ValueForXIsYErr, EDISetup_LT.FieldCaption("Process IN ORDERS"), EDISetup_LT.TableCaption(), EDISetup_LT."Process IN ORDERS");
                        exit(false);
                    end;
                end;
            // BEDAV BL 06.04.2016
            else begin
                    ErrorText_P := NoValidInputErr;
                    exit(false);
                end;

        end;

        exit(true);
    end;

    procedure ClearAssignedErrorCodes(SourceType_P: Integer; SourceNo_P: Code[20]; SourceLineNo_P: Integer)
    var
        EDIErrorCodesAssigned_LT: Record "BET FN EDI Error Codes Assgd";
    begin
        // BEDAV CZ 10.02.16
        EDIErrorCodesAssigned_LT.Reset();
        EDIErrorCodesAssigned_LT.SetRange("Source Type", SourceType_P);
        EDIErrorCodesAssigned_LT.SetRange("Source No.", SourceNo_P);
        EDIErrorCodesAssigned_LT.SetRange("Source Line No.", SourceLineNo_P);
        if not EDIErrorCodesAssigned_LT.IsEmpty() then
            EDIErrorCodesAssigned_LT.DeleteAll(true);
    end;

    procedure CreateAssignedErrorCode(SourceType_P: Integer; SourceNo_P: Code[20]; SourceLineNo_P: Integer; ErrorCode_P: Code[10]; ErrorText_P: Text; FieldCaption_P: Text)
    var
        EDIErrorCodesAssigned_LT: Record "BET FN EDI Error Codes Assgd";
        EDIErrorCodes_LT: Record "BET FN EDI Error Codes";
        NextEntryNo_L: Integer;
    begin
        // BEDAV CZ 10.02.16
        EDIErrorCodesAssigned_LT.Reset();
        EDIErrorCodesAssigned_LT.SetRange("Source Type", SourceType_P);
        EDIErrorCodesAssigned_LT.SetRange("Source No.", SourceNo_P);
        EDIErrorCodesAssigned_LT.SetRange("Source Line No.", SourceLineNo_P);
        if EDIErrorCodesAssigned_LT.FindLast() then
            NextEntryNo_L := EDIErrorCodesAssigned_LT."Entry No."
        else
            NextEntryNo_L := 0;

        EDIErrorCodesAssigned_LT.Init();
        EDIErrorCodesAssigned_LT."Source Type" := SourceType_P;
        EDIErrorCodesAssigned_LT."Source No." := SourceNo_P;
        EDIErrorCodesAssigned_LT."Source Line No." := SourceLineNo_P;
        NextEntryNo_L := NextEntryNo_L + 1;
        EDIErrorCodesAssigned_LT."Entry No." := NextEntryNo_L;
        EDIErrorCodesAssigned_LT."Error Code" := ErrorCode_P;
        EDIErrorCodesAssigned_LT."Field Caption" := CopyStr(FieldCaption_P, 1, MaxStrLen(EDIErrorCodesAssigned_LT."Field Caption"));

        if ErrorText_P = '' then begin
            EDIErrorCodes_LT.Get(ErrorCode_P);
            EDIErrorCodesAssigned_LT."Error Description" := EDIErrorCodes_LT."Error Description";
        end else
            EDIErrorCodesAssigned_LT."Error Description" := CopyStr(ErrorText_P, 1, MaxStrLen(EDIErrorCodesAssigned_LT."Error Description"));

        EDIErrorCodesAssigned_LT.Insert();
    end;

    procedure UpdateInboundConversions(VendorNo_P: Code[20]; EDIPartnerCode_P: Code[10])
    var
        EDIColourConversion_LT: Record "BET FN EDI Colour Conversion";
        EDISizeConversion_LT: Record "BET FN EDI Size Conversion";
        EDIItemCategoryConversion_LT: Record "BET FN EDI Item Category Conv";
        EDIBrandConversion_LT: Record "BET FN EDI Brand Conversion";
        EDISeasonConversion_LT: Record "BET FN EDI Season Conversion";
    begin
        // BEDAV CZ 10.02.16
        EDIColourConversion_LT.Reset();
        EDIColourConversion_LT.SetRange("Vendor No. internal", VendorNo_P);
        if not EDIColourConversion_LT.IsEmpty() then begin
            EDIColourConversion_LT.ModifyAll("EDI Partner Code", EDIPartnerCode_P);
        end;

        EDISizeConversion_LT.Reset();
        EDISizeConversion_LT.SetRange("Vendor No. internal", VendorNo_P);
        if not EDISizeConversion_LT.IsEmpty() then begin
            EDISizeConversion_LT.ModifyAll("EDI Partner Code", EDIPartnerCode_P);
        end;

        EDIItemCategoryConversion_LT.Reset();
        EDIItemCategoryConversion_LT.SetRange("Vendor No. internal", VendorNo_P);
        if not EDIItemCategoryConversion_LT.IsEmpty() then begin
            EDIItemCategoryConversion_LT.ModifyAll("EDI Partner Code", EDIPartnerCode_P);
        end;

        EDIBrandConversion_LT.Reset();
        EDIBrandConversion_LT.SetRange("Vendor No. internal", VendorNo_P);
        if not EDIBrandConversion_LT.IsEmpty() then begin
            EDIBrandConversion_LT.ModifyAll("EDI Partner Code", EDIPartnerCode_P);
        end;

        EDISeasonConversion_LT.Reset();
        EDISeasonConversion_LT.SetRange("Vendor No. internal", VendorNo_P);
        if not EDISeasonConversion_LT.IsEmpty() then begin
            EDISeasonConversion_LT.ModifyAll("EDI Partner Code", EDIPartnerCode_P);
        end;
    end;

    procedure FindPurchaseOrderByQuery(var PurchaseOrderNo_P: Code[20]; var PurchaseOrderLineNo_P: Integer; DocumentType_P: Integer; DocumentNo_P: Code[35]; VendorOrderNo_P: Code[35]; VendorNo_P: Code[20]; ItemNo_P: Code[20]; VariantCode_P: Code[10]; LocationCode_P: Code[10]; HasRemainingQuantity_P: Boolean; OrderDateFilter_P: Text) PurchaseLineFound_RP: Boolean
    var
        PurchaseOrderSearch_LQ: Query "BET FN Purchase Order Search";
    begin
        //Finden der EK-Bestellung+EK-Bestellzeile für Abgleich von IN DESADV + IN ORDRSP
        Clear(PurchaseOrderSearch_LQ);
        PurchaseOrderNo_P := '';
        PurchaseOrderLineNo_P := 0;

        //Filter für Bestellung
        PurchaseOrderSearch_LQ.SetRange(DocumentType_Filter, DocumentType_P);

        //Filter Für Belegnr.
        if DocumentNo_P <> '' then
            PurchaseOrderSearch_LQ.SetFilter(No_Filter, CopyStr(DocumentNo_P, 1, 20));     // Es können nur die ersten 20 Zeichen für die EK-Bestellnr. verwendet werden...

        //Filter für Kred.-Auftragsnummer
        PurchaseOrderSearch_LQ.SetFilter(VendorOrderNo_Filter, VendorOrderNo_P);

        //Filter Für Kreditorennr.
        PurchaseOrderSearch_LQ.SetFilter(BuyFromVendorNo_Filter, VendorNo_P);

        //Filter Für Artikelnummer
        PurchaseOrderSearch_LQ.SetFilter(ItemNo_Filter, ItemNo_P);

        //Filter Für VariantenCode
        PurchaseOrderSearch_LQ.SetFilter(VariantCode_Filter, VariantCode_P);

        //Filter Für Lagerort
        PurchaseOrderSearch_LQ.SetFilter(LocationCode_Filter, LocationCode_P);

        //Filter Für Restbestellungsmenge
        if HasRemainingQuantity_P then
            PurchaseOrderSearch_LQ.SetFilter(OutstandingQuantity_Filter, '>%1', 0);

        PurchaseOrderSearch_LQ.Open();
        while PurchaseOrderSearch_LQ.Read() do begin
            PurchaseLineFound_RP := true;
            PurchaseOrderNo_P := PurchaseOrderSearch_LQ.No;
            PurchaseOrderLineNo_P := PurchaseOrderSearch_LQ.LineNo;
            exit(PurchaseLineFound_RP);
        end;
        PurchaseOrderSearch_LQ.Close();

        exit(PurchaseLineFound_RP);
    end;

    procedure FindPurchaseRcptByQuery(var PurchaseRcptNo_P: Code[20]; var PurchaseRcptLineNo_P: Integer; DocumentNo_P: Text; VendorShipmentNo_P: Text; VendorNo_P: Text; PayToVendorNo_P: Text; ItemNo_P: Text; VariantCode_P: Text; LocationCode_P: Text; HasQuantity_P: Boolean; HasQuantityRcdNotInvoiced_P: Boolean; CurrencyCode_P: Code[10]) PurchaseRcptLineFound_RP: Boolean
    var
        PurchRcptLine_LT: Record "Purch. Rcpt. Line";
        PurchRcptSearch_LQ: Query "BET FN Purchase Receipt Search";
    begin
        // BEDAV CZ 10.02.16
        // Finden der EK-Lieferzeilen für Rechnungsabgleich bei IN INVOIC

        Clear(PurchRcptSearch_LQ);
        PurchaseRcptNo_P := '';
        PurchaseRcptLineNo_P := 0;

        // Filtern der Kreditorennr.
        PurchRcptSearch_LQ.SetFilter(BuyfromVendorNo_Filter, VendorNo_P);

        // Filtern des Pay-To Vendors
        if PayToVendorNo_P <> '' then
            PurchRcptSearch_LQ.SetFilter(PaytoVendorNo_Filter, PayToVendorNo_P)
        else
            PurchRcptSearch_LQ.SetFilter(PaytoVendorNo_Filter, VendorNo_P);


        // Filtern der Kred.-Lieferscheinnr.
        PurchRcptSearch_LQ.SetFilter(VendorShipmentNo_Filter, VendorShipmentNo_P);

        // Filtern der Zeilenart
        PurchRcptSearch_LQ.SetRange(Type_Filter, PurchRcptLine_LT.Type::Item);

        // Filtern der Artikelnr.
        PurchRcptSearch_LQ.SetFilter(ItemNo_Filter, ItemNo_P);

        // Filtern des Variantencodes
        PurchRcptSearch_LQ.SetFilter(VariantCode_Filter, VariantCode_P);

        // Filtern des Lagerortcodes
        PurchRcptSearch_LQ.SetFilter(LocationCode_Filter, LocationCode_P);

        // Filtenr der Menge
        if HasQuantity_P then
            PurchRcptSearch_LQ.SetFilter(Quantity_Filter, '>%1', 0);

        // Filtern Qty. Rcd. not Invoiced
        if HasQuantityRcdNotInvoiced_P then
            PurchRcptSearch_LQ.SetFilter(QtyRcdNotInvoiced_Filter, '>%1', 0);

        PurchaseRcptLineFound_RP := false;

        PurchRcptSearch_LQ.Open();
        while PurchRcptSearch_LQ.Read() do begin
            PurchaseRcptNo_P := PurchRcptSearch_LQ.No;
            PurchaseRcptLineNo_P := PurchRcptSearch_LQ.LineNo;
            PurchaseRcptLineFound_RP := true;
            exit(PurchaseRcptLineFound_RP);
        end;

        exit(PurchaseRcptLineFound_RP);
    end;

    procedure FindPurchaseRetShptByQuery(var PurchaseRcptNo_P: Code[20]; var PurchaseRcptLineNo_P: Integer; DocumentNo_P: Text; VendorShipmentNo_P: Text; VendorNo_P: Text; PayToVendorNo_P: Text; ItemNo_P: Text; VariantCode_P: Text; LocationCode_P: Text; HasQuantity_P: Boolean; HasQuantityRcdNotInvoiced_P: Boolean; CurrencyCode_P: Code[10]) PurchaseRetShptLineFound_RP: Boolean
    var
        PurchRcptLine_LT: Record "Purch. Rcpt. Line";
        PurchRetShipSearch_LQ: Query "BET FN Purchase Ret Shpt Srch";
    begin
        // BEDAV CZ 10.02.16
        // Finden der EK-RückLieferzeilen für Gutschriftsabgleich bei IN INVOIC

        Clear(PurchRetShipSearch_LQ);
        PurchaseRcptNo_P := '';
        PurchaseRcptLineNo_P := 0;

        // Filtern der Kreditorennr.
        PurchRetShipSearch_LQ.SetFilter(BuyfromVendorNo_Filter, VendorNo_P);

        // Filtern des Pay-To Vendors
        if PayToVendorNo_P <> '' then
            PurchRetShipSearch_LQ.SetFilter(PaytoVendorNo_Filter, PayToVendorNo_P)
        else
            PurchRetShipSearch_LQ.SetFilter(PaytoVendorNo_Filter, VendorNo_P);


        // Filtern der Kred.-Lieferscheinnr.
        PurchRetShipSearch_LQ.SetFilter(VendorShipmentNo_Filter, VendorShipmentNo_P);

        // Filtern der Zeilenart
        PurchRetShipSearch_LQ.SetRange(Type_Filter, PurchRcptLine_LT.Type::Item);

        // Filtern der Artikelnr.
        PurchRetShipSearch_LQ.SetFilter(ItemNo_Filter, ItemNo_P);

        // Filtern des Variantencodes
        PurchRetShipSearch_LQ.SetFilter(VariantCode_Filter, VariantCode_P);

        // Filtern des Lagerortcodes
        PurchRetShipSearch_LQ.SetFilter(LocationCode_Filter, LocationCode_P);

        // Filtenr der Menge
        if HasQuantity_P then
            PurchRetShipSearch_LQ.SetFilter(Quantity_Filter, '>%1', 0);

        // Filtern Qty. Rcd. not Invoiced
        if HasQuantityRcdNotInvoiced_P then
            PurchRetShipSearch_LQ.SetRange(CompleteinCrMemo_Filter, false);

        PurchaseRetShptLineFound_RP := false;

        PurchRetShipSearch_LQ.Open();
        while PurchRetShipSearch_LQ.Read() do begin
            PurchaseRcptNo_P := PurchRetShipSearch_LQ.No;
            PurchaseRcptLineNo_P := PurchRetShipSearch_LQ.LineNo;
            PurchaseRetShptLineFound_RP := true;
            exit(PurchaseRetShptLineFound_RP);
        end;

        exit(PurchaseRetShptLineFound_RP);
    end;

    procedure StartEdiProcessMgt(SourceType_P: Integer; SourceNo_P: Code[20]; SourceLineEntryNo_P: Integer; FromImport_P: Boolean; HideDialog_P: Boolean): Boolean
    var
        EDIProcessMgt_LC: Codeunit "BET FN EDI Process Mgt";
    begin
        // BEDAV CZ 10.02.16
        //Startet die Verarbeitung von EDI-Nachrichten..
        Commit();
        Clear(EDIProcessMgt_LC);
        EDIProcessMgt_LC.SetParameter(SourceType_P, SourceNo_P, SourceLineEntryNo_P, FromImport_P, HideDialog_P);
        if EDIProcessMgt_LC.Run() then begin
            Commit();
            exit(true);
        end;

        Commit();
        exit(false);
    end;

    procedure StartEdiBatchProcessMgt(SourceType_P: Text[6]; FromImport_P: Boolean; HideDialog_P: Boolean): Boolean
    var
        EDIProcessBatchMgt_LC: Codeunit "BET FN EDI Process Batch Mgt";
    begin
        // BEDAV CZ 10.02.16
        //Startet die Verarbeitung von EDI-Nachrichten..
        Commit();
        Clear(EDIProcessBatchMgt_LC);
        EDIProcessBatchMgt_LC.SetSourceType(SourceType_P, FromImport_P, HideDialog_P);
        if EDIProcessBatchMgt_LC.Run() then begin
            Commit();
            exit(true);
        end;

        Commit();
        exit(false);
    end;

    procedure MoveEDIRecordManualToArchive(RecRefToMove_PTR: RecordRef)
    var
        INORDRSPHeader_LT: Record "BET FN IN ORDRSP Header";
        INORDRSPLine_LT: Record "BET FN IN ORDRSP Line";
        INDESADVHeader_LT: Record "BET FN IN DESADV Header";
        INDESADVLine_LT: Record "BET FN IN DESADV Line";
        INPRICATHeader_LT: Record "BET FN IN PRICAT Header";
        INPRICATLine_LT: Record "BET FN IN PRICAT Line";
        INSLSRPTHeader_LT: Record "BET FN IN SLSRPT Header";
        INSLSRPTLine_LT: Record "BET FN IN SLSRPT Line";
        ININVRPTHeader_LT: Record "BET FN IN INVRPT Header";
        ININVRPTLine_LT: Record "BET FN IN INVRPT Line";
        ININVOICHeader_LT: Record "BET FN IN INVOIC Header";
        ININVOICLine_LT: Record "BET FN IN INVOIC Line";
        INORDERSHeader_LT: Record "BET FN IN ORDERS Header";
        INORDERSLine_LT: Record "BET FN IN Orders Line";
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        FieldRef1_LFR: FieldRef;
        FieldRef2_LFR: FieldRef;
        DoYouWantToArchiveQst: Label 'Do you want to archive the document?';
        MoveToArchiveTxt: Label 'Move to Archive: ';
    begin
        // BEDAV CZ 10.02.16
        //Manuelles Archivieren von EDI Belegen...
        if not Confirm(DoYouWantToArchiveQst, false) then
            exit;

        if RecRefToMove_PTR.FindSet(true, false) then begin
            Clear(DialogMgt_LC);
            DialogMgt_LC.OpenDialog(RecRefToMove_PTR.Count(), MoveToArchiveTxt);
            repeat
                case RecRefToMove_PTR.Name() of
                    INORDRSPHeader_LT.TableName():
                        begin

                            FieldRef1_LFR := RecRefToMove_PTR.Field(INORDRSPHeader_LT.FieldNo("No."));
                            INORDRSPHeader_LT.Get(FieldRef1_LFR.Value());
                            INORDRSPHeader_LT.LockTable();
                            INORDRSPHeader_LT.TestField("Document created", false);

                            INORDRSPLine_LT.Reset();
                            INORDRSPLine_LT.SetRange("Document No.", INORDRSPHeader_LT."No.");
                            if not INORDRSPLine_LT.IsEmpty() then
                                INORDRSPLine_LT.ModifyAll("Manual Archived", true);

                            INORDRSPHeader_LT."Manual Archived" := true;
                            INORDRSPHeader_LT.Modify();
                            INORDRSPHeader_LT.Delete(true);

                        end;
                    INORDRSPLine_LT.TableName():
                        begin
                            FieldRef1_LFR := RecRefToMove_PTR.Field(INORDRSPLine_LT.FieldNo("Document No."));
                            FieldRef2_LFR := RecRefToMove_PTR.Field(INORDRSPLine_LT.FieldNo("Line No."));

                            INORDRSPLine_LT.Get(FieldRef1_LFR.Value(), FieldRef2_LFR.Value());
                            INORDRSPHeader_LT.Get(INORDRSPLine_LT."Document No.");
                            INORDRSPHeader_LT.TestField("Document created", false);

                            INORDRSPLine_LT."Manual Archived" := true;
                            INORDRSPLine_LT.Modify();
                            INORDRSPLine_LT.Delete(true);
                        end;
                    INDESADVHeader_LT.TableName():
                        begin

                            FieldRef1_LFR := RecRefToMove_PTR.Field(INDESADVHeader_LT.FieldNo("No."));
                            INDESADVHeader_LT.Get(FieldRef1_LFR.Value());
                            INDESADVHeader_LT.LockTable();
                            INDESADVHeader_LT.TestField("Document created", false);

                            INDESADVLine_LT.Reset();
                            INDESADVLine_LT.SetRange("Document No.", INDESADVHeader_LT."No.");
                            if not INDESADVLine_LT.IsEmpty() then
                                INDESADVLine_LT.ModifyAll("Manual Archived", true);

                            INDESADVHeader_LT."Manual Archived" := true;
                            INDESADVHeader_LT.Modify();
                            INDESADVHeader_LT.Delete(true);

                        end;
                    INDESADVLine_LT.TableName():
                        begin
                            FieldRef1_LFR := RecRefToMove_PTR.Field(INDESADVLine_LT.FieldNo("Document No."));
                            FieldRef2_LFR := RecRefToMove_PTR.Field(INDESADVLine_LT.FieldNo("Line No."));

                            INDESADVLine_LT.Get(FieldRef1_LFR.Value(), FieldRef2_LFR.Value());
                            INDESADVHeader_LT.Get(INDESADVLine_LT."Document No.");
                            INDESADVHeader_LT.TestField("Document created", false);

                            INDESADVLine_LT."Manual Archived" := true;
                            INDESADVLine_LT.Modify();
                            INDESADVLine_LT.Delete(true);
                        end;
                    INPRICATHeader_LT.TableName():
                        begin

                            FieldRef1_LFR := RecRefToMove_PTR.Field(INPRICATHeader_LT.FieldNo("No."));
                            INPRICATHeader_LT.Get(FieldRef1_LFR.Value());
                            INPRICATHeader_LT.LockTable();

                            INPRICATLine_LT.Reset();
                            INPRICATLine_LT.SetRange("Document No.", INPRICATHeader_LT."No.");
                            if not INPRICATLine_LT.IsEmpty() then
                                INPRICATLine_LT.ModifyAll("Manual Archived", true);

                            INPRICATHeader_LT.Delete(true);

                        end;
                    INSLSRPTHeader_LT.TableName():
                        begin

                            FieldRef1_LFR := RecRefToMove_PTR.Field(INSLSRPTHeader_LT.FieldNo("No."));
                            INSLSRPTHeader_LT.Get(FieldRef1_LFR.Value());
                            INSLSRPTHeader_LT.LockTable();
                            INSLSRPTHeader_LT.TestField("Document created", false);

                            INSLSRPTLine_LT.Reset();
                            INSLSRPTLine_LT.SetRange("Document No.", INSLSRPTHeader_LT."No.");
                            if not INSLSRPTLine_LT.IsEmpty() then
                                INSLSRPTLine_LT.ModifyAll("Manual Archived", true);

                            INSLSRPTHeader_LT."Manual Archived" := true;
                            INSLSRPTHeader_LT.Modify();
                            INSLSRPTHeader_LT.Delete(true);

                        end;
                    INSLSRPTLine_LT.TableName():
                        begin
                            FieldRef1_LFR := RecRefToMove_PTR.Field(INSLSRPTLine_LT.FieldNo("Document No."));
                            FieldRef2_LFR := RecRefToMove_PTR.Field(INSLSRPTLine_LT.FieldNo("Line No."));

                            INSLSRPTLine_LT.Get(FieldRef1_LFR.Value(), FieldRef2_LFR.Value());
                            INSLSRPTHeader_LT.Get(INSLSRPTLine_LT."Document No.");
                            INSLSRPTHeader_LT.TestField("Document created", false);

                            INSLSRPTLine_LT."Manual Archived" := true;
                            INSLSRPTLine_LT.Modify();
                            INSLSRPTLine_LT.Delete(true);
                        end;

                    ININVRPTHeader_LT.TableName():
                        begin

                            FieldRef1_LFR := RecRefToMove_PTR.Field(ININVRPTHeader_LT.FieldNo("No."));
                            ININVRPTHeader_LT.Get(FieldRef1_LFR.Value());
                            //ININVRPTHeader_LT.SETRECFILTER;
                            ININVRPTHeader_LT.LockTable();
                            ININVRPTHeader_LT.TestField("Document created", false);

                            ININVRPTLine_LT.Reset();
                            ININVRPTLine_LT.SetRange("Document No.", ININVRPTHeader_LT."No.");
                            if not ININVRPTLine_LT.IsEmpty() then
                                ININVRPTLine_LT.ModifyAll("Manual Archived", true);

                            ININVRPTHeader_LT."Manual Archived" := true;
                            ININVRPTHeader_LT.Modify();
                            ININVRPTHeader_LT.Delete(true);

                        end;
                    ININVRPTLine_LT.TableName():
                        begin
                            FieldRef1_LFR := RecRefToMove_PTR.Field(ININVRPTLine_LT.FieldNo("Document No."));
                            FieldRef2_LFR := RecRefToMove_PTR.Field(ININVRPTLine_LT.FieldNo("Line No."));

                            ININVRPTLine_LT.Get(FieldRef1_LFR.Value(), FieldRef2_LFR.Value());
                            ININVRPTHeader_LT.Get(ININVRPTLine_LT."Document No.");
                            ININVRPTHeader_LT.TestField("Document created", false);

                            ININVRPTLine_LT."Manual Archived" := true;
                            ININVRPTLine_LT.Modify();
                            ININVRPTLine_LT.Delete(true);
                        end;
                    ININVOICHeader_LT.TableName():
                        begin
                            FieldRef1_LFR := RecRefToMove_PTR.Field(ININVOICHeader_LT.FieldNo("No."));
                            ININVOICHeader_LT.Get(FieldRef1_LFR.Value());
                            ININVOICHeader_LT.SetRecFilter();
                            ININVOICHeader_LT.LockTable();
                            ININVOICHeader_LT.TestField("Document created", false);

                            ININVOICLine_LT.Reset();
                            ININVOICLine_LT.SetRange("Document No.", ININVRPTHeader_LT."No.");
                            if not ININVOICLine_LT.IsEmpty() then
                                ININVOICLine_LT.ModifyAll("Manual Archived", true);

                            ININVOICHeader_LT."Manual Archived" := true;
                            ININVOICHeader_LT.Modify();
                            ININVOICHeader_LT.Delete(true);
                        end;
                    ININVOICLine_LT.TableName():
                        begin
                            FieldRef1_LFR := RecRefToMove_PTR.Field(ININVOICLine_LT.FieldNo("Document No."));
                            FieldRef2_LFR := RecRefToMove_PTR.Field(ININVOICLine_LT.FieldNo("Line No."));

                            ININVOICLine_LT.Get(FieldRef1_LFR.Value(), FieldRef2_LFR.Value());
                            ININVOICHeader_LT.Get(ININVOICLine_LT."Document No.");
                            ININVOICHeader_LT.TestField("Document created", false);

                            ININVOICLine_LT."Manual Archived" := true;
                            ININVOICLine_LT.Modify();
                            ININVOICLine_LT.Delete(true);
                        end;
                    //BEDAV BL 06.05.2016 ...
                    INORDERSHeader_LT.TableName():
                        begin
                            FieldRef1_LFR := RecRefToMove_PTR.Field(INORDERSHeader_LT.FieldNo("No."));
                            INORDERSHeader_LT.Get(FieldRef1_LFR.Value());
                            INORDERSHeader_LT.LockTable();
                            INORDERSHeader_LT.TestField("Document created", false);

                            INORDERSLine_LT.Reset();
                            INORDERSLine_LT.SetRange("Document No.", INORDERSHeader_LT."No.");
                            if not INORDERSLine_LT.IsEmpty() then
                                INORDERSLine_LT.ModifyAll("Manual Archived", true);

                            INORDERSHeader_LT."Manual Archived" := true;
                            INORDERSHeader_LT.Modify();
                            INORDERSHeader_LT.Delete(true);
                        end;
                // ... BEDAV BL 06.05.2016
                end;
                DialogMgt_LC.UpdateDialog(0);
            until RecRefToMove_PTR.Next() = 0;
            DialogMgt_LC.CloseDialog();
        end;
    end;

    procedure ArchiveFile(var FileName_P: Text)
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
        EDISetup_LT: Record "BET FN EDI Setup";
        FileManagement_LC: Codeunit "File Management";
        ArchivePath_L: Text;
        TimeStamp_L: Text;
        ArchiveFileName_L: Text;
    begin
        // BEDAV CZ 10.02.16
        // Archiviert aus EDI Einlesung die Dateien

        EDISetup_LT.Get();

        FashionSetup_LT.Get();

        if FashionSetup_LT."Test Database" then begin
            EDISetup_LT.TestField("EDI Test Import Archive Path");
            ArchivePath_L := EDISetup_LT."EDI Test Import Archive Path";
        end else begin
            EDISetup_LT.TestField("EDI Import Archive Path");
            ArchivePath_L := EDISetup_LT."EDI Import Archive Path";
        end;

        TimeStamp_L := Format(WorkDate(), 0, '<Closing><Year><Month,2><Day,2>') + Format(Time(), 0, '<Hours24><Minutes,2><Seconds,2>') + '_';
        ArchiveFileName_L := ArchivePath_L + TimeStamp_L + FileManagement_LC.GetFileName(FileName_P);

        Rename(FileName_P, ArchiveFileName_L);
    end;

    procedure GetCurrencyFactor(EdiPartnerCode_P: Code[10]; CurrencyCode_P: Code[10]; Date_P: Date) CurrencyFactor_RP: Decimal
    var
        EDIPartner_LT: Record "BET FN EDI Partner";
        CurrencyExchangeRate_LT: Record "Currency Exchange Rate";
    begin
        // BEDAV CZ 10.02.16
        // Holt aus einen Währungscode den zugehörigen Währungsfaktor für die Fremdwährung...
        CurrencyFactor_RP := 1;

        if CurrencyCode_P = '' then begin
            CurrencyFactor_RP := 1;
            exit(CurrencyFactor_RP);
        end;

        if EDIPartner_LT.Get(EdiPartnerCode_P) and
           (EDIPartner_LT."Create Documents LCY")
        then begin
            CurrencyFactor_RP := CurrencyExchangeRate_LT.ExchangeRate(Date_P, CurrencyCode_P);
        end;

        exit(CurrencyFactor_RP);
    end;

    procedure CalcCurrencyFactorPrice(EdiPartnerCode_P: Code[10]; CurrencyCode_P: Code[10]; Date_P: Date; CurrencyFactor_P: Decimal; DirectUnitCost_P: Decimal) DirectUnitCost_RP: Decimal
    var
        EDIPartner_LT: Record "BET FN EDI Partner";
        CurrencyExchangeRate_LT: Record "Currency Exchange Rate";
    begin
        // BEDAV CZ 10.02.16
        // Rechnet den EK-Preis aus EDI Belegen in die entsprechende Währung um ...

        DirectUnitCost_RP := DirectUnitCost_P;

        if CurrencyCode_P = '' then
            exit(DirectUnitCost_RP);

        if EDIPartner_LT.Get(EdiPartnerCode_P) and
           (EDIPartner_LT."Create Documents LCY")
        then begin
            DirectUnitCost_RP := CurrencyExchangeRate_LT.ExchangeAmtFCYToLCY(Date_P, CurrencyCode_P, DirectUnitCost_P, CurrencyFactor_P);
            exit(DirectUnitCost_RP);
        end;

        exit(DirectUnitCost_RP);
    end;

    procedure CheckVendorBlockedChecked(VendorNo_P: Code[20]; var ErrorText_P: Text): Boolean
    var
        Vendor_LT: Record Vendor;
        ValueMustBeErr: Label 'Der Kreditor %1 - %2 ist %3 = %4. Der Wert muss %3 = %5 oder %3 = %6 sein.', Comment = '%1 %2 %3 %4 %5 %6';
        VendorNoDoesNotExistErr: Label 'Die Kreditorennr. %1 existiert nicht im System.', Comment = '%1';
    begin
        ErrorText_P := '';

        if Vendor_LT.Get(VendorNo_P) then begin
            if (Vendor_LT.Blocked = Vendor_LT.Blocked::All) then begin
                ErrorText_P := StrSubstNo(ValueMustBeErr, Vendor_LT."No.", Vendor_LT.Name, Vendor_LT.FieldCaption(Blocked), Vendor_LT.Blocked, Vendor_LT.Blocked::Payment, Vendor_LT.Blocked::" ");
                exit(false);
            end;
        end else begin
            ErrorText_P := StrSubstNo(VendorNoDoesNotExistErr, VendorNo_P);
            exit(false);
        end;

        exit(true);
    end;

    procedure ConvertEDIWeight(EDIWeightString_P: Text): Text
    begin
        // konvertiert eine Gewichtsstring in einen Dezimal-Text-Variable
        EDIWeightString_P := DelChr(EDIWeightString_P, '<', '0');
        case true of
            StrLen(EDIWeightString_P) = 0:
                exit('0');
            StrLen(EDIWeightString_P) = 1:
                exit('0,00' + EDIWeightString_P);
            StrLen(EDIWeightString_P) = 2:
                exit('0,0' + EDIWeightString_P);
            StrLen(EDIWeightString_P) = 3:
                exit('0' + ',' + EDIWeightString_P);
            StrLen(EDIWeightString_P) > 3:
                exit(CopyStr(EDIWeightString_P, 1, StrLen(EDIWeightString_P) - 3) + ',' + CopyStr(EDIWeightString_P, StrLen(EDIWeightString_P) - 3, 3));
        end;
    end;

    procedure CheckFields(var RecRef_PTR: RecordRef; FieldNo_P: Integer; FieldNoHasError_P: Integer; SourceType_P: Integer; SourceNo_P: Code[20]; SourceLineNo_P: Integer; ErrorCode_P: Code[10]; ErrorText_P: Text; FieldCaption_P: Text)
    var
        EDIErrorCodesSetup_LT: Record "BET FN EDI Error Codes Setup";
        FieldRef_LFR: FieldRef;
        Value_L: Text;
        ErrorCode_L: Code[10];
        ErrorText_L: Text;
        FieldIsEmptyErr: Label 'Field %1 is empty.', Comment = '%1';
    begin
        // Prüft für ein RecRef, ob ein bestimmtes Feld leer ist oder nicht, bei leer würde ein Fehlercode geschrieben werden

        EDIErrorCodesSetup_LT.Get();

        ErrorCode_L := ErrorCode_P;
        ErrorText_L := ErrorText_P;

        if ErrorCode_L = '' then
            ErrorCode_L := EDIErrorCodesSetup_LT."Default Error Code";

        if ErrorText_L = '' then
            ErrorText_L := StrSubstNo(FieldIsEmptyErr, FieldCaption_P);

        Value_L := Format(RecRef_PTR.Field(FieldNo_P));
        FieldRef_LFR := RecRef_PTR.Field(FieldNoHasError_P);

        if Value_L = '' then begin
            FieldRef_LFR.Validate(true);
            CreateAssignedErrorCode(SourceType_P, SourceNo_P, SourceLineNo_P, ErrorCode_L, ErrorText_L, FieldCaption_P);
        end;
    end;

    procedure ConvertInternalBoolean(InternalBoolean_P: Boolean): Text[1]
    begin
        //BEDAV BL 11.02.2016
        if InternalBoolean_P then
            exit('J')
        else
            exit('N');
    end;

    procedure StartImportEdiFiles(FilterText_P: Text)
    var
        TempEDIFileBrowser_LTT: Record "BET FN EDI File Browser" temporary;
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
    begin
        //Importiert EDI Nachrichten auf Basis des EDI File Browsers...
        // !! IF FilterText_P = '' THEN
        // !!   exit;

        Clear(EDIMgt_LC);

        TempEDIFileBrowser_LTT.Reset();
        TempEDIFileBrowser_LTT.DeleteAll();

        EDIMgt_LC.UpdateFileBrowser(TempEDIFileBrowser_LTT);
        TempEDIFileBrowser_LTT.SetFilter("Message Name", FilterText_P);
        EDIMgt_LC.InitFileImportFromBrowser(TempEDIFileBrowser_LTT);
    end;

    procedure ImportSingleEDIFile(MessageType_P: Text; FileName_P: Text)
    var
        EDIEventJournal_LT: Record "BET FN EDI Event Journal";
        EDIEventJournal2_LT: Record "BET FN EDI Event Journal";
        EDIImportMessage_LC: Codeunit "BET FN EDI Import Message";
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
        ErrorText_L: Text;
        ErrorDuringImportTxt: Label 'Fehler bei Import. Beschreibung: %1.', Comment = '%1';
    begin
        // Importiert eine EDI Nachricht und schreibt notfalls einen Fehler, falls Import nicht funktioniert hat...
        Clear(EDIImportMessage_LC);
        EDIImportMessage_LC.SetInEdiSourceType(MessageType_P);
        EDIImportMessage_LC.SetFileName(FileName_P);
        EDIImportMessage_LC.SetHideDialog(HideDialog_G);
        Commit();
        if not EDIImportMessage_LC.Run() then begin

            ErrorText_L := StrSubstNo(ErrorDuringImportTxt, GetLastErrorText());

            EDIEventJournal2_LT.Reset();
            EDIEventJournal2_LT.SetRange("File Name", FileName_P);
            EDIEventJournal2_LT.SetRange("Error Text", ErrorText_L);
            EDIEventJournal2_LT.SetRange("Event Type", EDIEventJournal2_LT."Event Type"::Import);
            EDIEventJournal2_LT.SetRange(Finished, false);
            if EDIEventJournal2_LT.IsEmpty() then begin
                Clear(EDIMgt_LC);
                EDIMgt_LC.CreateEventJournalEntry(EDIEventJournal_LT, true);
                EDIMgt_LC.FinishEventJournalEntry(EDIEventJournal_LT, FileName_P, true, ErrorText_L, GetEdiMessageType(MessageType_P));
            end;
        end;
    end;

    procedure GetEdiMessageType(MessageType_P: Text): Integer
    var
        EDIEventJournal_LT: Record "BET FN EDI Event Journal";
        EDISetup_LT: Record "BET FN EDI Setup";
    begin
        // Gibt die Nachrichtenart zurück..
        EDISetup_LT.Get();
        case MessageType_P of
            EDISetup_LT."PRICAT Message Name":
                exit(EDIEventJournal_LT."Document Type"::"IN PRICAT");
            EDISetup_LT."ORDRSP Message name":
                exit(EDIEventJournal_LT."Document Type"::"IN ORDRSP");
            EDISetup_LT."DESADV Message name":
                exit(EDIEventJournal_LT."Document Type"::"IN DESADV");
            EDISetup_LT."SLSRPT Message name":
                exit(EDIEventJournal_LT."Document Type"::"IN SLSRPT");
            EDISetup_LT."INVRPT Message name":
                exit(EDIEventJournal_LT."Document Type"::"IN INVRPT");
            EDISetup_LT."ORDERS Message name":
                exit(EDIEventJournal_LT."Document Type"::"IN ORDERS");
            EDISetup_LT."INVOIC Message name":
                exit(EDIEventJournal_LT."Document Type"::"IN INVOIC");
            else
                exit(0)
        end;
    end;

    procedure SetHideDialog(HideDialog_P: Boolean)
    begin
        HideDialog_G := HideDialog_P;
    end;

    procedure SetSkipError(SetSkipError_P: Boolean)
    begin
        SkipError_G := SetSkipError_P;
    end;

    procedure RemoveBOM(var Line_P: Text)
    var
        CharBuffer_L: Char;
    begin
        // BEDAV CZ 10.02.16
        //BOM am Begin von UTF-8 Files hinzufuegen

        if Line_P = '' then
            exit;

        CharBuffer_L := Line_P[1];
        if CharBuffer_L = 65279 then
            Line_P := CopyStr(Line_P, 2);
    end;

    procedure AddBOM(var Line_P: Text)
    var
        EDISetup_LT: Record "BET FN EDI Setup";
        CharBuffer_L: Char;
    begin
        // BEDAV CZ 10.02.16
        //BOM am Begin von UTF-8 Files hinzufuegen

        EDISetup_LT.Get();
        if not EDISetup_LT."Use UTF-8 Files" then
            exit;

        if Line_P[1] = 65279 then
            exit;

        CharBuffer_L := 65279;
        Line_P := Format(CharBuffer_L) + Line_P;
    end;

    procedure SetSkipGetStamp(NewSkipGetStamp_P: Boolean)
    begin
        SkipGetStamp_G := NewSkipGetStamp_P; // ... BEDAV BSF 31.03.16 ...
    end;

    procedure CreateLine(var RecRef_PTR: RecordRef; var Line_P: Text; StartFieldNo_P: Integer; EndFieldNo_P: Integer; ConstSeparator_P: Code[10]; AddBOM_P: Boolean; ConvertCharacters_P: Boolean): Boolean
    var
        FieldRef_LFR: FieldRef;
        ColIndex_L: Integer;
    begin
        Line_P := '';

        if StartFieldNo_P = 0 then
            exit(false);

        for ColIndex_L := StartFieldNo_P to EndFieldNo_P do begin
            if RecRef_PTR.FieldExist(ColIndex_L) then begin
                FieldRef_LFR := RecRef_PTR.Field(ColIndex_L);
                if ColIndex_L < EndFieldNo_P then
                    Line_P := Line_P + Format(FieldRef_LFR.Value()) + ConstSeparator_P
                else
                    Line_P := Line_P + Format(FieldRef_LFR.Value());
            end;
        end;

        if AddBOM_P then
            AddBOM(Line_P);

        if ConvertCharacters_P then
            ConvertOutCharacters(Line_P);

        exit(true);
    end;

    procedure CheckCreateFile(var FileName_P: Text; var TempFileName_P: Text; MessageName_P: Code[6]; IDReceiver_P: Code[20]; DocumentNo_P: Code[20]; EdiDocumentType_P: Integer; var File_P: File; var FileCreated_P: Boolean; var FileDate_P: Date; var FileTime_P: Time; var EDIEventJournal_PT: Record "BET FN EDI Event Journal"): Boolean
    var
        EDISetup_LT: Record "BET FN EDI Setup";
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
        FileManagement_LC: Codeunit "File Management";
        LoopStartTime_L: Time;
        FileAlreadyExistsErr: Label 'File already exists';
    begin
        EDISetup_LT.Get();

        FileName_P := EDIMgt_LC.GetFileName(MessageName_P, IDReceiver_P, DocumentNo_P);
        LoopStartTime_L := Time();

        while Exists(FileName_P) and (Time() - LoopStartTime_L < 10000) do begin
            FileName_P := EDIMgt_LC.GetFileName(MessageName_P, IDReceiver_P, DocumentNo_P);
        end;

        EDIMgt_LC.CreateEventJournalEntry(EDIEventJournal_PT, false);
        if Exists(FileName_P) then begin
            EDIMgt_LC.FinishEventJournalEntry(EDIEventJournal_PT, FileName_P, true, FileAlreadyExistsErr, EdiDocumentType_P);
            exit(false);
        end;

        TempFileName_P := TemporaryPath() + FileManagement_LC.GetFileName(FileName_P);

        File_P.WriteMode(true);
        File_P.TextMode(true);

        if EDISetup_LT."Use UTF-8 Files" then
            File_P.Create(TempFileName_P, TextEncoding::UTF8)
        else
            File_P.Create(TempFileName_P);

        FileCreated_P := true;
        FileDate_P := Today();
        FileTime_P := Time();

        exit(true);
    end;

    procedure CopyTempFile2File(var File_P: File; FileName_P: Text; TempFileName_P: Text; var EDIEventJournal_PT: Record "BET FN EDI Event Journal"; EdiDocumentType_P: Integer; FileCreated_P: Boolean)
    var
        FileManagement_LC: Codeunit "File Management";
    begin
        if not FileCreated_P then
            exit;

        File_P.Close();
        if GuiAllowed() then begin
            FileManagement_LC.DownloadHandler(TempFileName_P, '', '', '', FileName_P);
        end else begin
            Rename(TempFileName_P, FileName_P);
        end;
        FinishEventJournalEntry(EDIEventJournal_PT, FileName_P, false, '', EdiDocumentType_P);
        Commit();
    end;

    procedure GetLastFieldNo(Variant_PV: Variant): Integer
    var
        Field_LT: Record "Field";
        RecRef_LTR: RecordRef;
        LastFieldNo: Integer;
        IsHandled: Boolean;
    begin
        if not Variant_PV.IsRecord() then
            exit(0);

        RecRef_LTR.GetTable(Variant_PV);

        IsHandled := false;
        OnBeforeGetLastFieldNo(RecRef_LTR, LastFieldNo, IsHandled);
        if IsHandled then
            exit(LastFieldNo);

        case RecRef_LTR.RecordId().TableNo() of
            #region OUT DESADV
            Database::"BET FN OUT DESADV Line":
                exit(1028);
            Database::"BET FN VERPAC Line":
                exit(1014);
            #endregion
            #region OUT INVOIC
            Database::"BET FN OUT INVOIC Header":
                exit(3018);
            Database::"BET FN OUT INVOIC Hdr Ext":
                exit(2577);
            Database::"BET FN OUT INVOIC Line":
                exit(1063);
            #endregion
            #region OUT INVRPT
            Database::"BET FN OUT INVRPT Header":
                exit(2017);
            Database::"BET FN OUT INVRPT Line":
                exit(1021);
            #endregion
            #region OUT ORDERS
            Database::"BET FN OUT ORDERS Header":
                exit(3003);
            Database::"BET FN OUT ORDERS Line":
                exit(1020);
            #endregion
            #region OUT ORDRSP
            Database::"BET FN OUT ORDRSP Line":
                exit(1038);
            #endregion
            #region OUT PRICAT
            Database::"BET FN OUT PRICAT Header":
                exit(1004);
            Database::"BET FN OUT PRICAT Line":
                exit(1095);
            #endregion
            #region OUT SLSRPT
            Database::"BET FN OUT SLSRPT Header":
                exit(2009);
            Database::"BET FN OUT SLSRPT Line":
                exit(1019);
        #endregion
        end;

        exit(0);
    end;

    procedure CheckSummarizedExportPerReceiverID(TableID_P: Integer): Boolean
    var
        EDISetup_LT: Record "BET FN EDI Setup";
    begin
        EDISetup_LT.Get();
        exit(EDISetup_LT."Summarize OUT Documents");
    end;

    procedure CheckCustomerForOrderImport(Customer_PT: Record Customer; IsBilltoCustomer_P: Boolean; SourceType_P: Integer; SourceNo_P: Code[20]; SourceLineNo_P: Integer): Boolean
    var
        EDIErrorCodesSetup_LT: Record "BET FN EDI Error Codes Setup";
        GLSetup_LT: Record "General Ledger Setup";
        GenBusinessPostingGroup_LT: Record "Gen. Business Posting Group";
        VATBusinessPostingGroup_LT: Record "VAT Business Posting Group";
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
        ErrorText_L: Text;
        HasAtLeastOneError_L: Boolean;
        IsEmptyOrWrongErr: Label '%1 in %2 %3 is empty or wrong', Comment = '%1 %2 %3';
        CustomerBlockedForOrderTakingErr: Label 'Customer %1 is blocked for order taking.', Comment = '%1';
    begin
        EDIErrorCodesSetup_LT.Get();

        if Customer_PT.Blocked in [Customer_PT.Blocked::Ship, Customer_PT.Blocked::Invoice, Customer_PT.Blocked::All] then begin
            ErrorText_L := StrSubstNo(CustomerBlockedForOrderTakingErr, Customer_PT."No.");
            EDIMgt_LC.CreateAssignedErrorCode(SourceType_P, SourceNo_P, SourceLineNo_P, EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, '');
            HasAtLeastOneError_L := true;
        end;

        //Teste Debitorenpreisegruppe und Zahlugnsbedingung
        if IsBilltoCustomer_P then begin
            if Customer_PT."Customer Price Group" = '' then begin
                ErrorText_L := StrSubstNo(IsEmptyOrWrongErr, Customer_PT.FieldCaption("Customer Price Group"), Customer_PT.TableCaption(), Customer_PT."No.");
                EDIMgt_LC.CreateAssignedErrorCode(SourceType_P, SourceNo_P, SourceLineNo_P, EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, '');
                HasAtLeastOneError_L := true;
            end;
            if Customer_PT."Payment Terms Code" = '' then begin
                ErrorText_L := StrSubstNo(IsEmptyOrWrongErr, Customer_PT.FieldCaption("Payment Terms Code"), Customer_PT.TableCaption(), Customer_PT."No.");
                EDIMgt_LC.CreateAssignedErrorCode(SourceType_P, SourceNo_P, SourceLineNo_P, EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, '');
                HasAtLeastOneError_L := true;
            end;
        end;

        //Teste Buchungsgruppen
        GLSetup_LT.Get();
        if (GLSetup_LT."Bill-to/Sell-to VAT Calc." = GLSetup_LT."Bill-to/Sell-to VAT Calc."::"Bill-to/Pay-to No.")
          or not IsBilltoCustomer_P
        then begin
            if (Customer_PT."Gen. Bus. Posting Group" = '')
               or (not GenBusinessPostingGroup_LT.Get(Customer_PT."Gen. Bus. Posting Group"))
            then begin
                ErrorText_L := StrSubstNo(IsEmptyOrWrongErr, Customer_PT.FieldCaption("Gen. Bus. Posting Group"),
                                          Customer_PT.TableCaption(), Customer_PT."No.");
                EDIMgt_LC.CreateAssignedErrorCode(SourceType_P, SourceNo_P, SourceLineNo_P, EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, '');
                HasAtLeastOneError_L := true;
            end;
            if (Customer_PT."VAT Bus. Posting Group" = '')
               or (not VATBusinessPostingGroup_LT.Get(Customer_PT."VAT Bus. Posting Group"))
            then begin
                ErrorText_L := StrSubstNo(IsEmptyOrWrongErr, Customer_PT.FieldCaption("VAT Bus. Posting Group"),
                                          Customer_PT.TableCaption(), Customer_PT."No.");
                EDIMgt_LC.CreateAssignedErrorCode(SourceType_P, SourceNo_P, SourceLineNo_P, EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, '');
                HasAtLeastOneError_L := true;
            end;
        end;

        exit(not HasAtLeastOneError_L);
    end;

    /// <summary>
    /// Downloads the specified import file.
    /// </summary>
    /// <param name="FilePath">The path to the import file.</param>
    procedure DownloadImportFile(FilePath: Text)
    var
        BETFNEDISetup: Record "BET FN EDI Setup";
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        FileManagement: Codeunit "File Management";
        ArchivePath, FileName : Text;
    begin
        BETFNEDISetup.Get();
        BETFNFashionSetup.Get();

        if BETFNFashionSetup."Test Database" then begin
            BETFNEDISetup.TestField("EDI Test Import Archive Path");
            ArchivePath := BETFNEDISetup."EDI Test Import Archive Path";
        end else begin
            BETFNEDISetup.TestField("EDI Import Archive Path");
            ArchivePath := BETFNEDISetup."EDI Import Archive Path";
        end;

        FileName := FileManagement.GetFileName(FilePath);
        ArchivePath := FileManagement.CombinePath(ArchivePath, FileName);

        if not FileManagement.ServerFileExists(ArchivePath) then
            Error(FileNotFoundErr);

        if not FileManagement.DownloadHandler(ArchivePath, '', '', '', FileName) then
            Error(DownloadFailedErr);
    end;

    /// <summary>
    /// Downloads the specified export file.
    /// </summary>
    /// <param name="FilePath">The path to the export file.</param>
    procedure DownloadExportFile(FilePath: Text)
    var
        FileManagement: Codeunit "File Management";
        AltPath, FileName, CurrentFilePath : Text;
        DownloadNotification: Notification;
        DownloadedFileLbl: Label 'Downloaded file %1.', Comment = '%1 = filepath';
    begin
        FileName := FileManagement.GetFileName(FilePath);

        // Try exporting original file
        if FileManagement.ServerFileExists(FilePath) then
            CurrentFilePath := FilePath
        else begin
            // Find file in current export folder
            AltPath := FileManagement.CombinePath(GetEDITestExportPath(true), FileName);
            if FileManagement.ServerFileExists(AltPath) then
                CurrentFilePath := AltPath
            else begin
                // Find file in current export archive folder
                AltPath := FileManagement.CombinePath(GetEDITestExportArchivePath(true), FileName);
                if FileManagement.ServerFileExists(AltPath) then
                    CurrentFilePath := AltPath
            end;
        end;

        if CurrentFilePath = '' then
            Error(FileNotFoundErr);

        if not FileManagement.DownloadHandler(CurrentFilePath, '', '', '', FileName) then
            Error(DownloadFailedErr);

        DownloadNotification.Message := StrSubstNo(DownloadedFileLbl, CurrentFilePath);
        DownloadNotification.Scope := NotificationScope::LocalScope;
        DownloadNotification.Send();
    end;

    /// <summary>
    /// Checks if EDI file paths are set up correctly.
    /// </summary>
    /// <returns>true when every file path is valid</returns>
    procedure CheckFilePaths(): Boolean
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        BETFNEDISetup: Record "BET FN EDI Setup";
        FileManagement: Codeunit "File Management";
        PathDoesNotExistErr: Label 'Directory %1 does not exist.', Comment = '%1: The path to the directory';
    begin
        BETFNEDISetup.Get();
        BETFNFashionSetup.Get();

        if BETFNFashionSetup."Test Database" then begin
            BETFNEDISetup.TestField("EDI Test Import Path");
            BETFNEDISetup.TestField("EDI Test Import Archive Path");
            BETFNEDISetup.TestField("EDI Test Export Path");
            BETFNEDISetup.TestField("EDI Test Export Archive Path");

            if not FileManagement.ServerDirectoryExists(BETFNEDISetup."EDI Test Import Path") then
                Error(StrSubstNo(PathDoesNotExistErr, BETFNEDISetup."EDI Test Import Path"));
            if not FileManagement.ServerDirectoryExists(BETFNEDISetup."EDI Test Import Archive Path") then
                Error(StrSubstNo(PathDoesNotExistErr, BETFNEDISetup."EDI Test Import Archive Path"));
            if not FileManagement.ServerDirectoryExists(BETFNEDISetup."EDI Test Export Path") then
                Error(StrSubstNo(PathDoesNotExistErr, BETFNEDISetup."EDI Test Export Path"));
            if not FileManagement.ServerDirectoryExists(BETFNEDISetup."EDI Test Export Archive Path") then
                Error(StrSubstNo(PathDoesNotExistErr, BETFNEDISetup."EDI Test Export Archive Path"));
        end else begin
            BETFNEDISetup.TestField("EDI Import Path");
            BETFNEDISetup.TestField("EDI Import Archive Path");
            BETFNEDISetup.TestField("EDI Export Path");
            BETFNEDISetup.TestField("EDI Export Archive Path");

            if not FileManagement.ServerDirectoryExists(BETFNEDISetup."EDI Import Path") then
                Error(StrSubstNo(PathDoesNotExistErr, BETFNEDISetup."EDI Import Path"));
            if not FileManagement.ServerDirectoryExists(BETFNEDISetup."EDI Import Archive Path") then
                Error(StrSubstNo(PathDoesNotExistErr, BETFNEDISetup."EDI Import Archive Path"));
            if not FileManagement.ServerDirectoryExists(BETFNEDISetup."EDI Export Path") then
                Error(StrSubstNo(PathDoesNotExistErr, BETFNEDISetup."EDI Export Path"));
            if not FileManagement.ServerDirectoryExists(BETFNEDISetup."EDI Export Archive Path") then
                Error(StrSubstNo(PathDoesNotExistErr, BETFNEDISetup."EDI Export Archive Path"));
        end;

        exit(true);
    end;

    /// <summary>
    /// Return EDI Export path.
    /// </summary>
    /// <returns>EDI export path for test/production</returns>
    procedure GetEDITestExportPath(ThrowError: Boolean): Text
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        BETFNEDISetup: Record "BET FN EDI Setup";
    begin
        BETFNEDISetup.Get();
        BETFNFashionSetup.Get();
        if BETFNFashionSetup."Test Database" then begin
            if ThrowError then
                BETFNEDISetup.TestField("EDI Test Export Path");
            exit(BETFNEDISetup."EDI Test Export Path");
        end else begin
            if ThrowError then
                BETFNEDISetup.TestField("EDI Export Path");
            exit(BETFNEDISetup."EDI Export Path");
        end;
    end;

    /// <summary>
    /// Return EDI Export Archive path.
    /// </summary>
    /// <returns>EDI export archive path for test/production</returns>
    procedure GetEDITestExportArchivePath(ThrowError: Boolean): Text
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        BETFNEDISetup: Record "BET FN EDI Setup";
    begin
        BETFNEDISetup.Get();
        BETFNFashionSetup.Get();
        if BETFNFashionSetup."Test Database" then begin
            if ThrowError then
                BETFNEDISetup.TestField("EDI Test Export Archive Path");
            exit(BETFNEDISetup."EDI Test Export Archive Path");
        end else begin
            if ThrowError then
                BETFNEDISetup.TestField("EDI Export Archive Path");
            exit(BETFNEDISetup."EDI Export Archive Path");
        end;
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeGetLastFieldNo(RecRef_LTR: RecordRef; var LastFieldNo: Integer; var IsHandled: Boolean)
    begin
    end;
}
#endif