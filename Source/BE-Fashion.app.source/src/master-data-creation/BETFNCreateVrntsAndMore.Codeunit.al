/// <summary>
/// [master-data-creation]
/// Modules: 
/// </summary>
codeunit 5079305 "BET FN Create Vrnts And More"
{
    // //NL130408 Fehler bei Darstellung
    // 
    // BEDAV USC 03.11.15 Anpassung an neues Farbdatenmodell  => NOCH NICHT FERTIG
    // BEDAV CLI 02.02.16 Fkt. Code128 eingefügt
    // beterna MTH 15.02.17 Statistikfarbe auf Variante schreiben
    // beterna MTH 27.07.18 #1158 Gewichte von Artikelvariante
    // beterna CLI 09.12.2018 Code im Zuge Upgrade BC 130 CU1 auskommentiert

    TableNo = "Item Journal Line";

    trigger OnRun()
    var
        FashSetup_LT: Record "BET FN Fashion Setup";
    begin
        case Rec."BET FN Identification Nos Type" of
            Rec."BET FN Identification Nos Type"::"Single Ident":
                ;
            Rec."BET FN Identification Nos Type"::"Group Ident":
                ;
            Rec."BET FN Identification Nos Type"::EAN, Rec."BET FN Identification Nos Type"::Default:
                begin
                    FashSetup_LT.Get();
                    if FashSetup_LT."Create EAN card automaticly" then
                        InsertEANRecord(Rec);
                end;
        end;
        InsertStatisticRecords(Rec);
    end;

    [Scope('OnPrem')]
    procedure CreateNewEAN(LastEAN_P: Code[12]): Code[13]
    var
        EANString_L: Code[20];
        PZ_L: Code[1];
    begin
        EANString_L := LastEAN_P;
        while StrLen(EANString_L) < 12 do EANString_L := '0' + EANString_L;
        PZ_L := Format(StrCheckSum(CopyStr(EANString_L, 1, 12), '131313131313'));
        EANString_L := EANString_L + PZ_L;
        exit(EANString_L);
    end;

    [Scope('OnPrem')]
    procedure CreateNewVariant(ItemNo_P: Code[20]; ColourCode_P: Code[35]; SizeRunCode_P: Code[10]; SizeCode_P: Code[10]) FashNewVariant: Code[10]
    var
        Item_LT: Record Item;
        SizesAssi_LT: Record "BET FN Sizes Assigned";
        Variant_LT: Record "Item Variant";
        ColoursAssigned_LT: Record "BET FN Colours Assigned";
        SizeRunsAssigned_LT: Record "BET FN Size Runs Assigned";
        SizesAssigned_LT: Record "BET FN Sizes Assigned";
        IsHandled_L: Boolean;
        Sequence: Integer;
        OneOrMoreFieldsAreEmptyErr: Label 'Item No., Colour, Size Run and Size has to be filled in.';
    begin
        IsHandled_L := false;
        OnBeforeCreateNewVariant(ItemNo_P, ColourCode_P, SizeRunCode_P, SizeCode_P, FashNewVariant);
        if IsHandled_L then
            exit;

        if (ItemNo_P = '') or (ColourCode_P = '') or (SizeRunCode_P = '') or (SizeCode_P = '') then
            Error(OneOrMoreFieldsAreEmptyErr);

        ColoursAssigned_LT.Get(ItemNo_P, ColourCode_P);
        SizeRunsAssigned_LT.Get(SizeRunCode_P, ItemNo_P);
        SizesAssigned_LT.Get(SizeRunCode_P, SizeCode_P);

        Variant_LT.Reset();
        Variant_LT.SetCurrentKey("Item No.", "BET FN Size Run", "BET FN Size", "BET FN Colour");
        Variant_LT.SetRange("Item No.", ItemNo_P);
        Variant_LT.SetRange("BET FN Size Run", SizeRunCode_P);
        Variant_LT.SetRange("BET FN Size", SizeCode_P);
        Variant_LT.SetRange("BET FN Colour", ColourCode_P);
        if Variant_LT.FindFirst() then begin
            FashNewVariant := Variant_LT.Code;
            exit;
        end;

        // Variant_LT.Reset();
        // Variant_LT.SetRange("Item No.", ItemNo_P);
        // if Variant_LT.Find('+') then
        //     FashNewVariant := IncStr(Variant_LT.Code)
        // else
        //     FashNewVariant := '1';

        Variant_LT.Reset();
        Variant_LT.setcurrentkey("Item No.", "BET FN Sequence");
        Variant_LT.SetRange("Item No.", ItemNo_P);
        if Variant_LT.Findlast() then
            Sequence := Variant_LT."BET FN Sequence" + 1
        else
            Sequence := 1;
        FashNewVariant := format(Sequence);

        Variant_LT.Init();
        Variant_LT."Item No." := ItemNo_P;
        Variant_LT.Validate(Code, FashNewVariant);
        Variant_LT."BET FN Colour" := ColourCode_P;
        Variant_LT."BET FN Statistic Colour Code" := ColoursAssigned_LT."Statistic Colour Code";   //beterna MTH 15.02.17
        Variant_LT."BET FN Size Run" := SizeRunCode_P;
        Variant_LT."BET FN Size" := SizeCode_P;
        Variant_LT."BET FN Sequence" := Sequence;

        if SizesAssi_LT.Get(SizeRunCode_P, SizeCode_P) then
            Variant_LT."BET FN Sequence Size" := SizesAssi_LT.Sequence;

        // beterna MTH 27.07.18...
        Item_LT.Get(ItemNo_P);
        Variant_LT.Validate("BET FN Net Weight", Item_LT."Net Weight");
        Variant_LT.Validate("BET FN Gross Weight", Item_LT."Gross Weight");
        // ...beterna MTH 27.07.18

        Variant_LT.Description := Item_LT.Description;
        Variant_LT."Description 2" := Item_LT."Description 2";
        OnBeforeInsertNewVariant(Variant_LT, Item_LT);
        Variant_LT.Insert(true);
        OnAfterInsertNewVariant(Variant_LT, Item_LT);
    end;

    [Scope('OnPrem')]
    procedure InsertEANRecord(ItemJournalLine_PT: Record "Item Journal Line")
    var
        EAN2_LT: Record "BET FN EAN";
        FashSetup_LT: Record "BET FN Fashion Setup";
        ItemCat_LT: Record "Item Category";
        Vendor_LT: Record Vendor;
        VendorColoursAssigned_LT: Record "BET FN Vendor Colours Assigned";
    begin
        if (ItemJournalLine_PT."Entry Type" = ItemJournalLine_PT."Entry Type"::Purchase) or
          (ItemJournalLine_PT."Entry Type" = ItemJournalLine_PT."Entry Type"::"Positive Adjmt.")
        then begin
            FashSetup_LT.Get();
            if FashSetup_LT."Create EAN card automaticly" then
                if ItemJournalLine_PT."BET FN EAN Code" <> '' then begin
                    if not EAN2_LT.Get(ItemJournalLine_PT."BET FN EAN Code") then begin
                        ItemJournalLine_PT.TestField("Item No.");
                        ItemJournalLine_PT.TestField("Item Category Code");
                        ItemCat_LT.Get(ItemJournalLine_PT."Item Category Code");
                        ItemJournalLine_PT.TestField("Inventory Posting Group");
                        ItemJournalLine_PT.TestField("Unit Cost");
                        ItemJournalLine_PT.TestField("BET FN Gross Sales Price LCY");
                        ItemJournalLine_PT.TestField("BET FN Label Price LCY");
                        if ItemJournalLine_PT."BET FN Identification Nos Type" <> ItemJournalLine_PT."BET FN Identification Nos Type"::Default then begin
                            ItemJournalLine_PT.TestField("Variant Code");
                            ItemJournalLine_PT.TestField("BET FN Colour");
                            ItemJournalLine_PT.TestField("BET FN Season");
                            ItemJournalLine_PT.TestField("BET FN Size Run");
                            ItemJournalLine_PT.TestField("BET FN Size");
                        end;
                        EAN2_LT.Init();
                        EAN2_LT.Code := ItemJournalLine_PT."BET FN EAN Code";
                        EAN2_LT."Item No." := ItemJournalLine_PT."Item No.";
                        EAN2_LT."Variant Code" := ItemJournalLine_PT."Variant Code";
                        EAN2_LT."Unit of Measure Code" := ItemJournalLine_PT."Unit of Measure Code";
                        EAN2_LT."Label Type" := ItemJournalLine_PT."BET FN Label Type";
                        //EAN2_LT."Product Group Code" := ItemJournalLine_PT."Product Group Code";  // beterna CLI 09.12.2018
                        EAN2_LT."Item Category Code" := ItemJournalLine_PT."Item Category Code";
                        EAN2_LT."Size Run" := ItemJournalLine_PT."BET FN Size Run";
                        EAN2_LT.Size := ItemJournalLine_PT."BET FN Size";
                        // BEDAV USC 15.10.15...
                        EAN2_LT."Colour Code" := ItemJournalLine_PT."BET FN Colour";
                        EAN2_LT."Statistic Colour Code" := ItemJournalLine_PT."BET FN Statistic Colour Code";
                        if Vendor_LT.Get(ItemJournalLine_PT."BET FN Vendor No") and Vendor_LT."BET FN Use Vendor Colours" then begin
                            VendorColoursAssigned_LT.Reset();
                            VendorColoursAssigned_LT.SetRange("Item No.", ItemJournalLine_PT."Item No.");
                            VendorColoursAssigned_LT.SetRange("Colour Code", ItemJournalLine_PT."BET FN Colour");
                            VendorColoursAssigned_LT.SetRange("Vendor No.", ItemJournalLine_PT."BET FN Vendor No");
                            if VendorColoursAssigned_LT.FindFirst() then begin
                                EAN2_LT."Vendor Colour" := VendorColoursAssigned_LT."Vendor Colour Code";
                                EAN2_LT."Vendor Colour Desription" := VendorColoursAssigned_LT."Vendor Colour Description";
                            end;
                        end;
                        // ...BEDAV USC 15.10.15
                        EAN2_LT.Season := ItemJournalLine_PT."BET FN Season";
                        EAN2_LT.Description := ItemJournalLine_PT.Description;
                        EAN2_LT."Vendor Item No." := ItemJournalLine_PT."BET FN Vendor Item No";
                        EAN2_LT."Vendor No." := ItemJournalLine_PT."Source No.";
                        EAN2_LT."Unit Cost (LCY)" := ItemJournalLine_PT."Unit Cost";
                        EAN2_LT."Gross Sales Price (LCY)" := ItemJournalLine_PT."BET FN Gross Sales Price LCY";
                        EAN2_LT."Label Price (LCY)" := ItemJournalLine_PT."BET FN Label Price LCY";
                        EAN2_LT."Document No." := ItemJournalLine_PT."Document No.";
                        EAN2_LT."Posting Date" := ItemJournalLine_PT."Posting Date";
                        EAN2_LT.Brand := ItemJournalLine_PT."BET FN Brand";
                        EAN2_LT.FDim1 := ItemJournalLine_PT."BET FN FDim1";
                        EAN2_LT.FDim2 := ItemJournalLine_PT."BET FN FDim2";
                        EAN2_LT.FDim3 := ItemJournalLine_PT."BET FN FDim3";
                        EAN2_LT.FDim4 := ItemJournalLine_PT."BET FN FDim4";
                        EAN2_LT.FDim5 := ItemJournalLine_PT."BET FN FDim5";
                        EAN2_LT.FDim6 := ItemJournalLine_PT."BET FN FDim6";
                        EAN2_LT.FDim7 := ItemJournalLine_PT."BET FN FDim7";
                        EAN2_LT.FDim8 := ItemJournalLine_PT."BET FN FDim8";
                        EAN2_LT.FDim9 := ItemJournalLine_PT."BET FN FDim9";
                        EAN2_LT.FDim10 := ItemJournalLine_PT."BET FN FDim10";
                        EAN2_LT."Manual EAN-Code" := true;
                        OnBeforeInsertEANRecord(EAN2_LT, ItemJournalLine_PT);
                        EAN2_LT.Insert();
                    end;
                end;
        end;
    end;

    [Scope('OnPrem')]
    procedure InsertStatisticRecords(ItemJournalLine_PT: Record "Item Journal Line")
    var
        WareGroupSizeRuns_LT: Record "BET FN Item Category Size Run";
        ItemCategoryVendor_LT: Record "BET FN Item Category Vendor";
    begin
        if not WareGroupSizeRuns_LT.Get(ItemJournalLine_PT."Item Category Code", ItemJournalLine_PT."BET FN Size Run") then begin
            WareGroupSizeRuns_LT.Init();
            WareGroupSizeRuns_LT.Validate("Item Category Code", ItemJournalLine_PT."Item Category Code");
            WareGroupSizeRuns_LT.Validate("Size Run", ItemJournalLine_PT."BET FN Size Run");
            WareGroupSizeRuns_LT.Insert();
        end;

        if ItemJournalLine_PT."Entry Type" = ItemJournalLine_PT."Entry Type"::Purchase then
            if not ItemCategoryVendor_LT.Get(ItemJournalLine_PT."Item Category Code", ItemJournalLine_PT."Source No.") then begin
                ItemCategoryVendor_LT.Init();
                ItemCategoryVendor_LT.Validate("Item Category Code", ItemJournalLine_PT."Item Category Code");
                ItemCategoryVendor_LT.Validate("Vendor No.", ItemJournalLine_PT."Source No.");
                ItemCategoryVendor_LT.Insert();
            end;
    end;

    [Scope('OnPrem')]
    procedure CodeEAN(NumberCode_P: Code[20]) Barcode: Text[20]
    var
        FashionBarCodeKey_LT: Record "BET FN Barcode Key EAN";
        tempInt_L: Integer;
        Number_L: Integer;
        j_L: Integer;
        NumberText_L: Text[30];
        A_L: array[20] of Text[1];
    begin
        // Berechnet den EAN-Wert zum Drucken von Barcode Typ EAN
        // Schritt 1
        // Schriftart: Code-EAN-VH
        // Schriftgröße: 72

        Clear(A_L);
        NumberText_L := Format(NumberCode_P);
        if StrLen(NumberText_L) < 13 then begin
            while StrLen(NumberText_L) < 12 do
                NumberText_L := '0' + NumberText_L;
            if Evaluate(tempInt_L, NumberText_L) then
                NumberText_L := NumberText_L + Format(StrCheckSum(NumberText_L, '131313131313'))
            else
                NumberText_L := '0' + NumberText_L;
        end;

        Clear(Barcode);
        Barcode := CopyStr(NumberText_L, 1, 1) + '*';
        FashionBarCodeKey_LT.Get(CopyStr(NumberText_L, 1, 1));
        A_L[2] := FashionBarCodeKey_LT."Field 2";
        A_L[3] := FashionBarCodeKey_LT."Field 3";
        A_L[4] := FashionBarCodeKey_LT."Field 4";
        A_L[5] := FashionBarCodeKey_LT."Field 5";
        A_L[6] := FashionBarCodeKey_LT."Field 6";
        A_L[7] := FashionBarCodeKey_LT."Field 7";

        for j_L := 2 to 13 do begin
            if j_L = 8 then            // Trennzeichen
                Barcode := Barcode + '#';
            if Evaluate(Number_L, CopyStr(NumberText_L, j_L, 1)) then
                Barcode := Barcode + CodeEANCalculateCode(A_L, Number_L, j_L)
            else
                Barcode := Barcode + '0';
        end;
        Barcode := Barcode + '*';
    end;

    local procedure CodeEANCalculateCode(A_P: array[20] of Text[1]; Value_P: Integer; j_P: Integer): Text[1]
    var
        FashionBarCodeKey_LT: Record "BET FN Barcode Key EAN";
    begin
        // Berechnet den EAN-Wert zum Drucken von Barcode Typ EAN
        // Schritt 2

        FashionBarCodeKey_LT.Reset();
        FashionBarCodeKey_LT.Get(Format(Value_P));
        case A_P[j_P] of
            'A':
                exit(FashionBarCodeKey_LT."Field A");
            'B':
                exit(FashionBarCodeKey_LT."Field B")
            else
                exit(FashionBarCodeKey_LT."Field C");
        end;
    end;

    [Scope('OnPrem')]
    procedure Code39(OldString_P: Code[20]) NewString: Code[20]
    var
        StringLength_L: Integer;
        LengthEndString_L: Integer;
    begin
        // Berechnet den Code39 Wert zum Drucken von Barcode Typ Code39
        // Teil 1
        // Schriftart: Code-39-20
        // Schriftgröße: 42

        StringLength_L := StrLen(OldString_P);

        /* nur notwendig wenn Kleinbuchstaben vorkommen...
        FOR i_L := 1 TO StringLength_L do begin
          String_L := COPYSTR(OldString_P,i_L,1);
          // neuen String bilden
          StringLengthNew_L := StrLen(NewString);
          IF EVALUATE(CheckSum_L,String_L) THEN
            // zu lesende Zeichen ist eine Number_L
            NewString := INSSTR(NewString,String_L,StringLengthNew_L+1)
          ELSE BEGIN
            // zu lesende Zeichen ist ein Buchstabe--> + muss davor wenn nicht erstes Zeichen
            IF i_L = 1 THEN
              NewString := INSSTR(NewString,String_L,StringLengthNew_L+1)
            ELSE BEGIN
              AddPlus_L := '+';
              AddPlus_L := INSSTR(AddPlus_L,String_L,2);
              NewString := INSSTR(NewString,AddPlus_L,StringLengthNew_L+1);
            end;
          end;
        end;
        // Start- und Endzeichen * einfügen
        LengthEndString_L := StrLen(NewString);
        NewString := INSSTR(NewString,'*',LengthEndString_L+1);
        NewString := INSSTR(NewString,'*',1);
        */

        LengthEndString_L := StrLen(OldString_P);
        NewString := InsStr(OldString_P, '*', LengthEndString_L + 1);
        NewString := InsStr(NewString, '*', 1);

    end;

    [Scope('OnPrem')]
    procedure Code39WithCheckSum(InputBarcode_P: Text[50]; var OutputBarcode_P: Text[50])
    var
        StrLen_L: Integer;
        OneText_L: Text[1];
        Reference_L: Integer;
        SumReference_L: Integer;
        IntegRest_L: Integer;
        CheckSum_L: Text[1];
        k_L: Integer;
    begin
        // Berechnet den Code39 Wert zum Drucken von Barcode Typ Code39
        // Teil 2

        StrLen_L := StrLen(InputBarcode_P);
        for k_L := 1 to StrLen_L do begin
            OneText_L := CopyStr(InputBarcode_P, k_L, 1);
            Code39TextToReference(OneText_L, Reference_L);
            SumReference_L := SumReference_L + Reference_L;
        end;
        IntegRest_L := SumReference_L mod 43;
        Code39ReferenceToText(IntegRest_L, CheckSum_L);
        OutputBarcode_P := '*' + InputBarcode_P + CheckSum_L + '*';
    end;

    local procedure Code39TextToReference(Txt1_P: Text[1]; var Reference_P: Integer)
    begin
        // Berechnet den Code39 Wert zum Drucken von Barcode Typ Code39
        // Teil 3

        Txt1_P := UpperCase(Txt1_P);
        case Txt1_P of
            '0':
                Reference_P := 0;
            '1':
                Reference_P := 1;
            '2':
                Reference_P := 2;
            '3':
                Reference_P := 3;
            '4':
                Reference_P := 4;
            '5':
                Reference_P := 5;
            '6':
                Reference_P := 6;
            '7':
                Reference_P := 7;
            '8':
                Reference_P := 8;
            '9':
                Reference_P := 9;
            'A':
                Reference_P := 10;
            'B':
                Reference_P := 11;
            'C':
                Reference_P := 12;
            'D':
                Reference_P := 13;
            'E':
                Reference_P := 14;
            'F':
                Reference_P := 15;
            'G':
                Reference_P := 16;
            'H':
                Reference_P := 17;
            'I':
                Reference_P := 18;
            'J':
                Reference_P := 19;
            'K':
                Reference_P := 20;
            'L':
                Reference_P := 21;
            'M':
                Reference_P := 22;
            'N':
                Reference_P := 23;
            'O':
                Reference_P := 24;
            'P':
                Reference_P := 25;
            'Q':
                Reference_P := 26;
            'R':
                Reference_P := 27;
            'S':
                Reference_P := 28;
            'T':
                Reference_P := 29;
            'U':
                Reference_P := 30;
            'V':
                Reference_P := 31;
            'W':
                Reference_P := 32;
            'X':
                Reference_P := 33;
            'Y':
                Reference_P := 34;
            'Z':
                Reference_P := 35;
            '-':
                Reference_P := 36;
            '.':
                Reference_P := 37;
            ' ':
                Reference_P := 38;
            '$':
                Reference_P := 39;
            '/':
                Reference_P := 40;
            '+':
                Reference_P := 41;
            '%':
                Reference_P := 42;
        end;
    end;

    local procedure Code39ReferenceToText(Reference_P: Integer; var Txt1_P: Text[1])
    begin
        // Berechnet den Code39 Wert zum Drucken von Barcode Typ Code39
        // Teil 4

        case Reference_P of
            0:
                Txt1_P := '0';
            1:
                Txt1_P := '1';
            2:
                Txt1_P := '2';
            3:
                Txt1_P := '3';
            4:
                Txt1_P := '4';
            5:
                Txt1_P := '5';
            6:
                Txt1_P := '6';
            7:
                Txt1_P := '7';
            8:
                Txt1_P := '8';
            9:
                Txt1_P := '9';
            10:
                Txt1_P := 'A';
            11:
                Txt1_P := 'B';
            12:
                Txt1_P := 'C';
            13:
                Txt1_P := 'D';
            14:
                Txt1_P := 'E';
            15:
                Txt1_P := 'F';
            16:
                Txt1_P := 'G';
            17:
                Txt1_P := 'H';
            18:
                Txt1_P := 'I';
            19:
                Txt1_P := 'J';
            20:
                Txt1_P := 'K';
            21:
                Txt1_P := 'L';
            22:
                Txt1_P := 'M';
            23:
                Txt1_P := 'N';
            24:
                Txt1_P := 'O';
            25:
                Txt1_P := 'P';
            26:
                Txt1_P := 'Q';
            27:
                Txt1_P := 'R';
            28:
                Txt1_P := 'S';
            29:
                Txt1_P := 'T';
            30:
                Txt1_P := 'U';
            31:
                Txt1_P := 'V';
            32:
                Txt1_P := 'W';
            33:
                Txt1_P := 'X';
            34:
                Txt1_P := 'Y';
            35:
                Txt1_P := 'Z';
            36:
                Txt1_P := '-';
            37:
                Txt1_P := '.';
            38:
                Txt1_P := ' ';
            39:
                Txt1_P := '$';
            40:
                Txt1_P := '/';
            41:
                Txt1_P := '+';
            42:
                Txt1_P := '%';
        end;
    end;

    [Scope('OnPrem')]
    procedure Code2of5Interleaved(TextString_P: Text[30]) TextString: Text[30]
    var
        StrLenDec_L: Decimal;
        i_L: Integer;
        Integ_L: Integer;
        TextString_L: Text[30];
        Chr_L: Char;
    begin
        // Code2of5Interleaved muss gerade AnNumber_L von Stellen haben
        // Schriftart: Code-25-25-Int
        // Schriftgröße: 42

        StrLenDec_L := StrLen(TextString_P);
        if (StrLenDec_L / 2) <> Round(StrLenDec_L / 2, 1.0) then
            TextString_L := '0' + TextString_P
        else
            TextString_L := TextString_P;

        StrLenDec_L := StrLen(TextString_L);
        TextString := '‹';

        for i_L := 1 to StrLenDec_L do begin
            Integ_L := 0;
            Evaluate(Integ_L, CopyStr(TextString_L, i_L, 2));

            case Integ_L of
                27:
                    Integ_L := 133;
                29:
                    Integ_L := 134;
                else
                    if Integ_L < 33 then
                        Integ_L := 100 + Integ_L;
            end;

            Chr_L := Integ_L;
            TextString := TextString + Format(Chr_L);
            i_L := i_L + 1;
        end;

        TextString := TextString + '›';

        TextString := ConvertStr(TextString, 'ä', '„');
        TextString := ConvertStr(TextString, 'Ç', 'ä');
        TextString := ConvertStr(TextString, 'â', 'ƒ');
        TextString := ConvertStr(TextString, 'à', '…');
        TextString := ConvertStr(TextString, 'ü', '');
        TextString := ConvertStr(TextString, 'é', '‚');

        exit(TextString);

        // Zahlenpaare      ANSI-Werte
        // 00 ... 26        100 ... 126
        // 27               133
        // 28               228
        // 29               229
        // 30 ... 32        130 ... 132
        // 33 ... 99        033 ... 099
    end;

    [Scope('OnPrem')]
    procedure Code93(TextString_P: Text[30]): Text[30]
    var
        i_L: Integer;
        j_L: Integer;
        Integ_L: Integer;
        CheckSumInteg_L: Integer;
        CheckSumTxt_L: Text[1];
        TextString_L: Text[100];
        Txt1_L: Text[1];
        chr_L: Char;
    begin
        // Barcode für Font Code-93 mit Prüfziffer zusammenführen
        // Schriftart: CODE-93
        // Schriftgröße: 42

        TextString_L := TextString_P;
        for j_L := 1 to 2 do begin
            Clear(CheckSumInteg_L);
            for i_L := 1 to StrLen(TextString_L) do begin
                Txt1_L := CopyStr(TextString_L, i_L, 1);
                Evaluate(chr_L, Txt1_L);
                Integ_L := chr_L;
                if Evaluate(Integ_L, Txt1_L) and (Txt1_L <> '.') then begin  // Umwandeln der Zeichen in Referenzzahlen
                    Integ_L := chr_L;
                    Integ_L := Integ_L - 48; // Ziffern
                end else begin
                    Integ_L := chr_L;
                    case Integ_L of
                        45:
                            Integ_L := 36; // '-'
                        46:
                            Integ_L := 37; // '.'
                        32:
                            Integ_L := 38; // ' '
                        36:
                            Integ_L := 39; // '$'
                        47:
                            Integ_L := 40; // '/'
                        43:
                            Integ_L := 41; // '+'
                        37:
                            Integ_L := 42; // '%'
                        142:
                            Integ_L := 43;
                        132:
                            Integ_L := 44;
                        153:
                            Integ_L := 45;
                        148:
                            Integ_L := 46;
                        225:
                            Integ_L := 38;
                        else
                            Integ_L := Integ_L - 55;  // Buchstaben
                    end;
                end;
                CheckSumInteg_L := CheckSumInteg_L + (Integ_L * (StrLen(TextString_L) - i_L + 1));
            end;
            CheckSumInteg_L := CheckSumInteg_L mod 47;
            if CheckSumInteg_L < 10 then  // Wieder in Referenzzeichen umwandeln
                chr_L := CheckSumInteg_L + 48
            else
                if CheckSumInteg_L <= 35 then
                    chr_L := CheckSumInteg_L + 55
                else
                    case CheckSumInteg_L of
                        36:
                            chr_L := 45;
                        37:
                            chr_L := 46;
                        38:
                            chr_L := 'ß';
                        39:
                            chr_L := 36;
                        40:
                            chr_L := 47;
                        41:
                            chr_L := 43;
                        42:
                            chr_L := 37;
                        43:
                            chr_L := 'Ä';
                        44:
                            chr_L := 'ä';
                        45:
                            chr_L := 'Ö';
                        46:
                            chr_L := 'ö';
                    end;
            if CheckSumInteg_L = 0 then
                CheckSumTxt_L := '0'
            else
                CheckSumTxt_L := Format(chr_L);
            TextString_L := TextString_L + CheckSumTxt_L;
        end;
        exit(TextString_L);
    end;

    [Scope('OnPrem')]
    procedure CreateVariantsPerSizeOrColour(ItemNo_P: Code[20]; SizeRunCode_P: Code[10]; ColourCode_P: Code[35]; SizeCode_P: Code[10])
    var
        Item_LT: Record Item;
        SizeRunsAssigned_LT: Record "BET FN Size Runs Assigned";
        ColoursAssigned_LT: Record "BET FN Colours Assigned";
        SizesAssigned_LT: Record "BET FN Sizes Assigned";
        ItemVariant_LT: Record "Item Variant";
        VariantCodeInt_L: Integer;
    begin
        // BEDAV USC 03.11.15 ColourCode_P Code 10=>Code35
        Item_LT.Get(ItemNo_P);
        SizeRunsAssigned_LT.Get(SizeRunCode_P, ItemNo_P);
        case true of
            ColourCode_P <> '':
                begin
                    ColoursAssigned_LT.Get(ItemNo_P, ColourCode_P);
                    SizesAssigned_LT.Reset();
                    SizesAssigned_LT.SetRange("Size Run", SizeRunCode_P);
                    SizesAssigned_LT.FindFirst();
                    repeat
                        ItemVariant_LT.Reset();
                        ItemVariant_LT.SetCurrentKey("Item No.", "BET FN Size Run", "BET FN Size", "BET FN Colour");
                        ItemVariant_LT.SetRange("Item No.", ItemNo_P);
                        ItemVariant_LT.SetRange("BET FN Colour", ColourCode_P);
                        ItemVariant_LT.SetRange("BET FN Size Run", SizeRunCode_P);
                        ItemVariant_LT.SetRange("BET FN Size", SizesAssigned_LT.Size);
                        if not ItemVariant_LT.FindFirst() then begin
                            Clear(VariantCodeInt_L);
                            ItemVariant_LT.Reset();
                            ItemVariant_LT.SetRange("Item No.", ItemNo_P);
                            if ItemVariant_LT.Find('+') then
                                if Evaluate(VariantCodeInt_L, ItemVariant_LT.Code) then;

                            ItemVariant_LT.Init();
                            ItemVariant_LT.Code := Format(VariantCodeInt_L + 1);
                            ItemVariant_LT."Item No." := ItemNo_P;
                            ItemVariant_LT."BET FN Colour" := ColourCode_P;
                            ItemVariant_LT."BET FN Size Run" := SizeRunCode_P;
                            ItemVariant_LT."BET FN Size" := SizesAssigned_LT.Size;
                            ItemVariant_LT."BET FN Sequence Size" := SizesAssigned_LT.Sequence;
                            ItemVariant_LT.Description := Item_LT.Description;
                            ItemVariant_LT."Description 2" := Item_LT."Description 2";
                            ItemVariant_LT.Insert(true);
                        end;
                    until SizesAssigned_LT.Next() = 0;
                end;
            SizeCode_P <> '':
                begin
                    SizesAssigned_LT.Get(SizeRunCode_P, SizeCode_P);
                    ColoursAssigned_LT.Reset();
                    ColoursAssigned_LT.SetRange("Item No.", ItemNo_P);
                    ColoursAssigned_LT.FindFirst();
                    repeat
                        ItemVariant_LT.Reset();
                        ItemVariant_LT.SetCurrentKey("Item No.", "BET FN Size Run", "BET FN Size", "BET FN Colour");
                        ItemVariant_LT.SetRange("Item No.", ItemNo_P);
                        ItemVariant_LT.SetRange("BET FN Colour", ColoursAssigned_LT."Colour Code");
                        ItemVariant_LT.SetRange("BET FN Size Run", SizeRunCode_P);
                        ItemVariant_LT.SetRange("BET FN Size", SizeCode_P);
                        if not ItemVariant_LT.FindFirst() then begin
                            Clear(VariantCodeInt_L);
                            ItemVariant_LT.Reset();
                            ItemVariant_LT.SetRange("Item No.", ItemNo_P);
                            if ItemVariant_LT.Find('+') then
                                if Evaluate(VariantCodeInt_L, ItemVariant_LT.Code) then;

                            ItemVariant_LT.Init();
                            ItemVariant_LT.Code := Format(VariantCodeInt_L + 1);
                            ItemVariant_LT."Item No." := ItemNo_P;
                            ItemVariant_LT."BET FN Colour" := ColoursAssigned_LT."Colour Code";
                            ItemVariant_LT."BET FN Size Run" := SizeRunCode_P;
                            ItemVariant_LT."BET FN Size" := SizeCode_P;
                            ItemVariant_LT."BET FN Sequence Size" := SizesAssigned_LT.Sequence;
                            ItemVariant_LT.Description := Item_LT.Description;
                            ItemVariant_LT."Description 2" := Item_LT."Description 2";
                            ItemVariant_LT.Insert(true);
                        end;
                    until ColoursAssigned_LT.Next() = 0;
                end;
        end;
    end;

    [Scope('OnPrem')]
    procedure Code128(InputText_P: Text[250]) BarcodeString_R: Text[250]
    var
        StartChar_L: Char;
        StopChar_L: Char;
        CurrentChar_L: Char;
        ChecksumChar_L: Char;
        TEMPChecksumChar_L: Char;
        Checksum_L: Integer;
        i: Integer;
        Int_L: Integer;
    begin
        //BEDAV CLI 02.02.16
        //Berechnet den Barcode inkl. Start-, Stop- und Prüfzeichen für Font Code-128

        if InputText_P = '' then
            exit('');

        //Start- und Stopzeichen
        StartChar_L := 193; //Á
        StopChar_L := 200;  //È

        //Prüfsumme
        Checksum_L := 104;

        //Prüfsummenberechnung
        for i := 1 to StrLen(InputText_P) do begin
            CurrentChar_L := InputText_P[i];
            Int_L := CurrentChar_L;
            Int_L := Int_L - 32;
            Checksum_L := Checksum_L + (i * Int_L);
        end;

        //Ersetzen des Prüfzeichens nach Umstellung auf UNICODE
        TEMPChecksumChar_L := Checksum_L mod 103;
        Int_L := TEMPChecksumChar_L;
        case Int_L of
            0:
                Int_L := 223;  //ß
            95:
                Int_L := 180;  //´
            96:
                Int_L := 228;  //ä
            97:
                Int_L := 246;  //ö
            98:
                Int_L := 252;  //ü
            99:
                Int_L := 196;  //Ä
            100:
                Int_L := 214;  //Ö
            101:
                Int_L := 220;  //Ü
            102:
                Int_L := 181;  //µ
            else
                Int_L := Int_L + 32;
        end;
        ChecksumChar_L := Int_L;

        //Konvertierung Leerzeichen
        InputText_P := ConvertStr(InputText_P, ' ', 'ß');

        //Ausgabe Barcodestring
        BarcodeString_R := StrSubstNo('%1%2%3%4', StartChar_L, InputText_P, ChecksumChar_L, StopChar_L);
        exit(BarcodeString_R);
    end;

    [IntegrationEvent(true, false)]
    local procedure OnBeforeCreateNewVariant(ItemNo_P: Code[20]; ColourCode_P: Code[35]; SizeRunCode_P: Code[10]; SizeCode_P: Code[10]; FashNewVariant: Code[10])
    begin
    end;

    [IntegrationEvent(true, false)]
    local procedure OnBeforeInsertNewVariant(Variant_PT: Record "Item Variant"; Item_PT: Record "Item")
    begin
    end;

    [IntegrationEvent(true, false)]
    local procedure OnAfterInsertNewVariant(Variant_PT: Record "Item Variant"; Item_PT: Record "Item")
    begin
    end;

    [IntegrationEvent(true, false)]
    local procedure OnBeforeInsertEANRecord(EAN_PT: Record "BET FN EAN"; ItemJournalLine_PT: Record "Item Journal Line")
    begin
    end;
}

