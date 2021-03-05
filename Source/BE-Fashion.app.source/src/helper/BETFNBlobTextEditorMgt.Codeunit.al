/// <summary>
/// [helper]
/// Modules: 
/// </summary>
codeunit 5407543 "BET FN Blob Text Editor Mgt"
{
    // [be-commerce]
    // BEDAV CLI 29.08.16 Anpassung des Subtype diverser DotNet-Variablen
    //                    - Fkt. EditHTML -> WordHelper_LD, WordHandler_LD, App_Handling_LD
    // beterna BL 21.06.2018 : Version WordHelper/WordHandler angepasst (in Fkt. EditHTML)
    // beterna KWE 11.07.19 - HTML Editor entfernt, Ausweicheditor bis Fall2019-Release eingefügt


    trigger OnRun()
    begin
    end;

    var
        IsEmptyBLOBText_G: Boolean;

    [Scope('OnPrem')]
    procedure EditBLOB(var BLOBTable_P: RecordRef; EditBLOBFieldNo_P: Integer; RunTrigger_P: Boolean; DontModify_P: Boolean; UseInternalEditor_P: Boolean; Caption_P: Text; ConfirmTypeConversion_P: Boolean): Boolean
    var
        TempBLOB_LC: Codeunit "Temp Blob";
        FieldRef_L: FieldRef;
        InStream_L: InStream;
        Text_L: Text;
    begin
        // BLOB Feld als Langtext editieren
        IsEmptyBLOBText_G := false;

        FieldRef_L := BLOBTable_P.Field(EditBLOBFieldNo_P);

        if not DontModify_P then begin
            FieldRef_L.CalcField(); // sicher ist sicher
        end;

        TempBLOB_LC.FromRecordRef(BLOBTable_P, EditBLOBFieldNo_P);

        if not UseInternalEditor_P then begin
            exit(false)
        end else begin
            if not ShowInternalEditor(Caption_P, TempBLOB_LC) then
                exit(false);
        end;

        TempBLOB_LC.CreateInStream(InStream_L);
        while not InStream_L.EOS() do begin
            InStream_L.ReadText(Text_L);
        end;

        FieldRef_L.Value(Text_L);

        if not DontModify_P then begin
            BLOBTable_P.Modify(RunTrigger_P);
        end;

        exit(true);
    end;

    [Scope('OnPrem')]
    procedure BLOBtoText(var BLOBText_P: BigText; BLOBTable_P: RecordRef; BLOBFieldNo_P: Integer; DontModify_P: Boolean)
    var
        TempBLOB_LC: Codeunit "Temp Blob";
        FieldRef_L: FieldRef;
        InStream_L: InStream;
    begin
        // BLOB Feld in String umwandeln
        FieldRef_L := BLOBTable_P.Field(BLOBFieldNo_P);

        if not DontModify_P then begin
            FieldRef_L.CalcField(); // sicher ist sicher
        end;

        TempBLOB_LC.FromRecordRef(BLOBTable_P, BLOBFieldNo_P);

        Clear(BLOBText_P);
        if TempBLOB_LC.HasValue() then begin
            TempBLOB_LC.CreateInStream(InStream_L);
            BLOBText_P.Read(InStream_L);
        end;
    end;

    [Scope('OnPrem')]
    procedure IsEmptyBLOBText(): Boolean
    begin
        // liefert zurück ob beim letzten Editiervorgang ein leerer Text erzeugt wurde
        exit(IsEmptyBLOBText_G);
    end;

    [Scope('OnPrem')]
    procedure ReplaceNewLine(Text_P: Text[1024]): Text[1024]
    var
        BigText_L: BigText;
        BigText2_L: BigText;
        TmpText_L: BigText;
        CR_L: Char;
        pos_L: Integer;
        Replace1Txt: Label '\\';
        Replace2Txt: Label '\ \';
    begin
        // Newline durch Backslash ersetzen
        CR_L := 10; // Newline
        Text_P := ConvertStr(Text_P, Format(CR_L), '\');

        // Doppelte Backslashes durch '\ \' ersetzen da sie sonst als ein Backslash ausgegeben werden
        // hier besser BigText, da der Text auch länger werden kann

        Clear(BigText_L);
        Clear(BigText2_L);
        BigText_L.AddText(Text_P);

        pos_L := BigText_L.TextPos(Replace1Txt);
        if pos_L <> 0 then begin
            while pos_L <> 0 do begin
                Clear(TmpText_L);
                BigText_L.GetSubText(TmpText_L, 1, pos_L - 1);
                BigText2_L.AddText(TmpText_L);
                BigText2_L.AddText(Replace2Txt);

                // ACHTUNG am Ende
                if (pos_L + StrLen(Replace1Txt)) >= BigText_L.Length() then
                    Clear(BigText_L)
                else
                    BigText_L.GetSubText(BigText_L, pos_L + StrLen(Replace1Txt));

                pos_L := BigText_L.TextPos(Replace1Txt);
            end;
        end else begin
            BigText2_L := BigText_L;
        end;

        Clear(Text_P);
        BigText2_L.GetSubText(Text_P, 1, MaxStrLen(Text_P));

        exit(Text_P);
    end;

    [Scope('OnPrem')]
    procedure ReplaceCharsInBigText(var BigText_P: BigText; CharsOld_P: Text[30]; CharsNew_P: Text[30])
    var
        OutBigText_L: BigText;
        Text_L: Text[1024];
        pos_L: Integer;
    begin
        // Zeichen in BigText ersetzen
        pos_L := 1;

        Clear(OutBigText_L);
        while pos_L <= BigText_P.Length() do begin
            BigText_P.GetSubText(Text_L, pos_L, 1024);
            Text_L := ConvertStr(Text_L, CharsOld_P, CharsNew_P);
            OutBigText_L.AddText(Text_L);
            pos_L += 1024;
        end;

        Clear(BigText_P);
        BigText_P := OutBigText_L;
    end;

    [Scope('OnPrem')]
    procedure ReplaceTextInBigText(var BigText_P: BigText; ReplaceFrom_P: Text[1024]; ReplaceTo_P: Text[1024])
    var
        OutText_L: BigText;
        pos_L: Integer;
    begin
        // alle Vorkommen von ReplaceFrom_P in BigText_P durch ReplaceTo_P ersetzen
        repeat
            pos_L := BigText_P.TextPos(ReplaceFrom_P);

            if pos_L <> 0 then begin
                BigText_P.GetSubText(OutText_L, 1, pos_L - 1);
                if pos_L + StrLen(ReplaceFrom_P) > BigText_P.Length() then begin // Ersetzung am Ende korrekt behandeln
                    Clear(BigText_P)
                end else begin
                    BigText_P.GetSubText(BigText_P, pos_L + StrLen(ReplaceFrom_P));
                end;

                OutText_L.AddText(ReplaceTo_P);
                OutText_L.AddText(BigText_P);
                Clear(BigText_P);
                BigText_P := OutText_L;
            end;
        until pos_L = 0;
    end;

    [Scope('OnPrem')]
    procedure TextToBlob(var RecordRef_PRR: RecordRef; BlobFieldNo_P: Integer; BigText_P: BigText; DontModify_P: Boolean; RunTrigger_P: Boolean)
    var
        FieldRefBlobField_LFR: FieldRef;
    begin
        // BigText in Blob übernehmen
        FieldRefBlobField_LFR := RecordRef_PRR.Field(BlobFieldNo_P);
        FieldRefBlobField_LFR.CalcField();

        FieldRefBlobField_LFR.Value(BigText_P);

        if not DontModify_P then begin
            RecordRef_PRR.Modify(RunTrigger_P);
        end;
    end;

    [Scope('OnPrem')]
    procedure CompareBigText(Text_P: BigText; Text2_P: BigText): Boolean
    var
        Text_L: Text[1024];
        pos_L: Integer;
        Text2_L: Text[1024];
    begin
        // Vergleich zweier BigTexts TRUE = identisch, FALSE = verschieden
        pos_L := 1;
        while pos_L <= Text_P.Length() do begin
            Text_P.GetSubText(Text_L, pos_L, 1024);
            Text2_P.GetSubText(Text2_L, pos_L, 1024);

            if Text_L <> Text2_L then begin
                exit(false);
            end;
            pos_L += 1024;
        end;

        exit(true);
    end;

    [Scope('OnPrem')]
    procedure UppercaseBigText(var Text_P: BigText)
    var
        TempText_L: BigText;
        pos_L: Integer;
        Text_L: Text[1024];
    begin
        // UPPERCASE für BigText
        pos_L := 1;

        Clear(TempText_L);
        while pos_L <= Text_P.Length() do begin
            Text_P.GetSubText(Text_L, pos_L, MaxStrLen(Text_L));
            TempText_L.AddText(UpperCase(Text_L));
            pos_L := pos_L + MaxStrLen(Text_L);
        end;

        Text_P := TempText_L;
    end;

    [Scope('OnPrem')]
    procedure FindLastOccurenceBigText(BigText_P: BigText; Text_P: Text) ReturnPos_R: Integer
    var
        pos_L: Integer;
        TextLength_L: Integer;
    begin
        // letztes Vorkommen eines Texts in einem BigText finden
        ReturnPos_R := 0;

        TextLength_L := StrLen(Text_P);

        repeat
            pos_L := BigText_P.TextPos(Text_P);

            if pos_L <> 0 then begin
                ReturnPos_R := pos_L;

                if BigText_P.Length() <= (pos_L + TextLength_L) then begin
                    Clear(BigText_P)
                end else begin
                    BigText_P.GetSubText(BigText_P, pos_L + TextLength_L + 1);
                end;
            end;
        until pos_L = 0;
    end;

    [Scope('OnPrem')]
    procedure ShowInternalEditor(Caption_P: Text; var TempBlob_PC: Codeunit "Temp Blob"): Boolean
    var
        BigtextDialog_LP: Page "BET FN BigText Dialog";
        BigText_L: BigText;
        OutStream_L: OutStream;
        InStream_L: InStream;
    // Text_L: BigText;
    // TempText_L: Text[1024];
    // pos_L: Integer;
    begin
        // internen Editor anzeigen
        Clear(BigText_L);

        if TempBlob_PC.HasValue() then begin
            TempBlob_PC.CreateInStream(InStream_L);
            BigText_L.Read(InStream_L);
        end;

        BigtextDialog_LP.AddBigText(BigText_L);
        if BigtextDialog_LP.RunModal() <> Action::OK then
            exit(false);

        BigtextDialog_LP.GetBigText(BigText_L);

        if BigText_L.Length() = 0 then begin
            Clear(BigText_L);
            IsEmptyBLOBText_G := true;
        end;

        Clear(TempBlob_PC);
        TempBlob_PC.CreateOutStream(OutStream_L);
        BigText_L.Write(OutStream_L);

        exit(true);

        // Error('zu prüfen, kann nicht funktionieren wg. falscher Zeichenkodierung.')
        /*
        CREATE(MLEdit_L);
        
        // vorhandenen Text einlesen
        IF TempBlob_PTT.Blob.HASVALUE then begin
          TempBlob_PTT.Blob.CREATEINSTREAM(InStream_L);
        
          // nach ANSI umwandeln
          Clear(Text_L);
          Text_L.READ(InStream_L);
          Ascii2Ansi(Text_L);
          TempBlob_PTT.Blob.CREATEOUTSTREAM(OutStream_L);
          Text_L.WRITE(OutStream_L);
        
          TempBlob_PTT.Blob.CREATEINSTREAM(InStream_L);
          MLEdit_L.LoadFromStream(InStream_L);
        end;
        
        if not MLEdit_L.Edit(999999,128) then begin
          exit(false);
        end;
        
        Clear(TempBlob_PTT.Blob);
        TempBlob_PTT.Blob.CREATEOUTSTREAM(OutStream_L);
        MLEdit_L.SaveIntoStream(OutStream_L);
        
        Clear(Text_L);
        TempBlob_PTT.Blob.CREATEINSTREAM(InStream_L);
        Text_L.READ(InStream_L);
        
        // kompletten Text gelöscht
        // Nullbyte kommt immer mit, daher ignorieren
        IF Text_L.Length() < 2 then begin
          IsEmptyBLOBText_G := TRUE;
          exit(false);
        end;
        
        // nach ASCII umwandeln
        Ansi2Ascii(Text_L);
        
        Clear(TempBlob_PTT.Blob);
        TempBlob_PTT.Blob.CREATEOUTSTREAM(OutStream_L);
        Text_L.WRITE(OutStream_L);
        exit(true);
        */

    end;

    local procedure DeleteFile(FileName: Text): Boolean
    var
        FileMgt: Codeunit "File Management";
        I: Integer;
    begin
        // Wait for Word to release the files
        if FileName = '' then
            exit(false);

        if not FileMgt.ClientFileExists(FileName) then
            exit(true);

        repeat
            Sleep(250);
            I := I + 1;
        until FileMgt.DeleteClientFile(FileName) or (I = 25);
        exit(not FileMgt.ClientFileExists(FileName));
    end;

    local procedure HandleHTMLWhitspace(var BigText_P: BigText)
    var
        OutText_L: BigText;
        Text_L: Text[1024];
        CR_L: Char;
        LF_L: Char;
        TAB_L: Char;
        IsFirst_L: Boolean;
        IsLast_L: Boolean;
    begin
        // BEDAV OST 03.03.15
        // Zeilenenden löschen, Whitespace am Anfang und am Ende entfernen
        CR_L := 13;
        LF_L := 10;
        TAB_L := 9;

        IsFirst_L := true;
        IsLast_L := false;
        Clear(OutText_L);

        while BigText_P.Length() <> 0 do begin
            BigText_P.GetSubText(Text_L, 1, MaxStrLen(Text_L));

            if MaxStrLen(Text_L) >= BigText_P.Length() then begin
                Clear(BigText_P);
                IsLast_L := true;
            end else begin
                BigText_P.GetSubText(BigText_P, MaxStrLen(Text_L) + 1);
                IsLast_L := false;
            end;

            Text_L := ConvertStr(Text_L, Format(CR_L) + Format(LF_L), '  ');

            if IsFirst_L then begin
                Text_L := DelChr(Text_L, '<', ' ' + Format(TAB_L));
                IsFirst_L := false;
            end;

            if IsLast_L then begin
                Text_L := DelChr(Text_L, '>', ' ' + Format(TAB_L));
            end;
            OutText_L.AddText(Text_L);
        end;

        BigText_P := OutText_L;
    end;
}

