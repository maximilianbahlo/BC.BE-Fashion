/// <summary>
/// [barcode]
/// Modules: 
/// </summary>
codeunit 5407858 "BET FN Barcode Mgt"
{
    // beterna KWE 06.08.18 - angelegt
    // beterna KWE 18.06.19 - 2Of5 Checksum hinzugefügt + Eingabelänge erweitert


    trigger OnRun()
    begin
    end;

    var
        TypeHelper_GC: Codeunit "Type Helper";
        BarcodeBinary_G: BigText;
        SizeMustBeBetweenOneAndFiveErr: Label 'The size must be between 1 and 5.';
        LabelIsCurrentlyNotSupportedErr: Label 'The label for this barcode is currently not supported.';

    procedure EncodeEAN8(Code_P: Text; IncludeLabel_P: Boolean; Size_P: Integer; var TempBlob_PC: Codeunit "Temp Blob")
    var
        LabelText_L: BigText;
        Parity_L: array[10] of Text[6];
        Encoding_L: array[10, 3] of Text[7];
        Label_L: array[10, 12] of Text[7];
        OutStream_L: OutStream;
        CheckDigit_L: Integer;
        I_L: Integer;
        J_L: Integer;
        CodeNumber_L: Integer;
        Cols_L: Integer;
        Rows_L: Integer;
        Code_L: Text;
        Guard_L: Text;
        CenterGuard_L: Text;
        InvalidDataLengthErr: Label 'EEAN8-1: Invalid data length (7 or 9 numbers only).';
        NumericDataOnlyErr: Label 'EEAN8-2: Numeric data only.';
    begin
        Clear(BarcodeBinary_G);

        // check size
        if not (Size_P in [1, 2, 3, 4, 5]) then
            Error(SizeMustBeBetweenOneAndFiveErr);

        // check length
        if (StrLen(Code_P) < 7) or (StrLen(Code_P) > 8) then
            Error(InvalidDataLengthErr);

        // check numeric
        if not TypeHelper_GC.IsNumeric(Code_P) then
            Error(NumericDataOnlyErr);

        // initialize encoding table
        InitEAN813(Parity_L, Encoding_L);

        Guard_L := '101';
        CenterGuard_L := '01010';

        Code_L := Code_P;

        // look for check digit
        if StrLen(Code_P) = 7 then begin
            CheckDigit_L := StrCheckSum(Code_P, '3131313', 10);
            Code_L := Code_P + Format(CheckDigit_L);
        end;

        // left guard
        BarcodeBinary_G.AddText(Guard_L);

        for I_L := 1 to StrLen(Code_L) do begin
            if I_L = 5 then
                BarcodeBinary_G.AddText(CenterGuard_L);

            Evaluate(CodeNumber_L, Format(Code_L[I_L]));

            if I_L <= 4 then
                BarcodeBinary_G.AddText(Encoding_L[CodeNumber_L + 1] [1])
            else
                BarcodeBinary_G.AddText(Encoding_L[CodeNumber_L + 1] [3]);
        end;

        // right guard
        BarcodeBinary_G.AddText(Guard_L);

        Cols_L := BarcodeBinary_G.Length();
        Rows_L := 48;//ROUND(BarcodeBinary_G.Length()*0.5,1,'>');

        TempBlob_PC.CreateOutStream(OutStream_L);
        CreateHeader(OutStream_L, Cols_L, Rows_L, Size_P, IncludeLabel_P);

        if IncludeLabel_P then begin
            InitLabel(Label_L);

            for J_L := 1 to Rows_L / 4 do begin
                // upper half of label gets guard extension
                if J_L < 7 then
                    LabelText_L.AddText(Guard_L)
                else
                    LabelText_L.AddText('000');

                for I_L := 1 to StrLen(Code_L) do begin
                    if (I_L = 5) then
                        if J_L < 7 then
                            LabelText_L.AddText(CenterGuard_L)
                        else
                            LabelText_L.AddText('00000');

                    Evaluate(CodeNumber_L, Format(Code_L[I_L]));
                    LabelText_L.AddText(Label_L[CodeNumber_L + 1] [J_L]);
                end;

                if J_L < 7 then
                    LabelText_L.AddText(Guard_L)
                else
                    LabelText_L.AddText('000');
            end;
            CreateLabel(OutStream_L, LabelText_L, Cols_L, Rows_L, Size_P);
        end;

        CreateBarcode(OutStream_L, Cols_L, Rows_L, Size_P);
    end;

    procedure EncodeEAN13(Code_P: Text; IncludeLabel_P: Boolean; Size_P: Integer; var TempBlob_PC: Codeunit "Temp Blob")
    var
        LabelText_L: BigText;
        OutStream_L: OutStream;
        Encoding_L: array[10, 3] of Text[7];
        Parity_L: array[10] of Text[6];
        Label_L: array[10, 12] of Text[7];
        I_L: Integer;
        J_L: Integer;
        CodeNumber_L: Integer;
        CheckDigit_L: Integer;
        Code_L: Text[13];
        ParityValue_L: Text;
        Cols_L: Integer;
        Rows_L: Integer;
        FirstDigit_L: Integer;
        Guard_L: Text[3];
        CenterGuard_L: Text[5];
        Weight_L: Text[13];
        DataLengthInvalidErr: Label 'EEAN13-1: Data length invalid. (Length must be 12 or 13)';
        NumericDataOnlyErr: Label 'EEAN13-2: Numeric data only.';
    begin
        Clear(BarcodeBinary_G);

        // check size
        if not (Size_P in [1, 2, 3, 4, 5]) then
            Error(SizeMustBeBetweenOneAndFiveErr);

        // check length
        if (StrLen(Code_P) < 12) or (StrLen(Code_P) > 13) then
            Error(DataLengthInvalidErr);

        // check numeric
        if not TypeHelper_GC.IsNumeric(Code_P) then
            Error(NumericDataOnlyErr);

        Evaluate(CodeNumber_L, Format(Code_P[1]));

        // initialize encoding table
        InitEAN813(Parity_L, Encoding_L);

        Guard_L := '101';
        CenterGuard_L := '01010';
        Weight_L := '131313131313';

        // look for check digit
        if StrLen(Code_P) = 12 then begin
            CheckDigit_L := StrCheckSum(Code_P, Weight_L, 10);
            Code_L := CopyStr(Code_P, 2, StrLen(Code_P)) + Format(CheckDigit_L);
        end else
            Code_L := CopyStr(Code_P, 2, StrLen(Code_P));

        Evaluate(FirstDigit_L, Format(Code_P[1]));

        if IncludeLabel_P then
            BarcodeBinary_G.AddText('000000000');

        // left guard
        BarcodeBinary_G.AddText(Guard_L);

        for I_L := 1 to StrLen(Code_L) do begin
            // center guard
            if I_L = 7 then
                BarcodeBinary_G.AddText(CenterGuard_L);

            Evaluate(CodeNumber_L, Format(Code_L[I_L]));

            if I_L <= 6 then begin
                ParityValue_L := Parity_L[FirstDigit_L + 1];
                if ParityValue_L[I_L] = '1' then begin
                    BarcodeBinary_G.AddText(Encoding_L[CodeNumber_L + 1] [1])
                end else
                    if ParityValue_L[I_L] = '0' then begin
                        BarcodeBinary_G.AddText(Encoding_L[CodeNumber_L + 1] [2]);
                    end;
            end else begin
                BarcodeBinary_G.AddText(Encoding_L[CodeNumber_L + 1] [3]);
            end;
        end;

        // right guard
        BarcodeBinary_G.AddText(Guard_L);

        Cols_L := BarcodeBinary_G.Length();
        Rows_L := 48;//ROUND(BarcodeBinary_G.Length()*0.5,1,'>');

        TempBlob_PC.CreateOutStream(OutStream_L);

        CreateHeader(OutStream_L, Cols_L, Rows_L, Size_P, IncludeLabel_P);

        if IncludeLabel_P then begin
            InitLabel(Label_L);

            for J_L := 1 to Rows_L / 4 do begin
                Evaluate(CodeNumber_L, Format(Code_P[1]));
                LabelText_L.AddText(Label_L[CodeNumber_L + 1] [J_L] + '00');

                if J_L < 7 then
                    LabelText_L.AddText(Guard_L)
                else
                    LabelText_L.AddText('000');

                for I_L := 1 to StrLen(Code_L) do begin
                    if (I_L = 7) then
                        if J_L < 7 then
                            LabelText_L.AddText(CenterGuard_L)
                        else
                            LabelText_L.AddText('00000');

                    Evaluate(CodeNumber_L, Format(Code_L[I_L]));
                    LabelText_L.AddText(Label_L[CodeNumber_L + 1] [J_L]);
                end;

                if J_L < 7 then
                    LabelText_L.AddText(Guard_L)
                else
                    LabelText_L.AddText('000');
            end;
            CreateLabel(OutStream_L, LabelText_L, Cols_L, Rows_L, Size_P);
        end;

        CreateBarcode(OutStream_L, Cols_L, Rows_L, Size_P);
    end;

    procedure EncodeEAN14(Code_P: Text; IncludeLabel_P: Boolean; Size_P: Integer; var TempBlob_PC: Codeunit "Temp Blob")
    var
        DataLengthInvalidErr: Label 'EEAN14-1: Data length invalid. (Length must be 14)';
    begin
        case StrLen(Code_P) of
            7:
                begin
                    Code_P := '000000' + Code_P + Format(StrCheckSum(Code_P, '3131313', 10));
                end;
            8:
                begin
                    Code_P := '000000' + Code_P;
                end;
            12:
                begin
                    Code_P := '0' + Code_P + Format(StrCheckSum(Code_P, '131313131313', 10));
                end;
            13:
                begin
                    Code_P := '0' + Code_P;
                end;
        end;

        if StrLen(Code_P) <> 14 then
            Error(DataLengthInvalidErr);

        // Add application identifier (GTIN)
        Code_P := '01' + Code_P;

        EncodeCode128(Code_P, IncludeLabel_P, Size_P, TempBlob_PC);
    end;

    procedure EncodeCode39(Code_P: Text; IncludeLabel_P: Boolean; Size_P: Integer; var TempBlob_PC: Codeunit "Temp Blob")
    var
        TempBarcodeHelper_LTT: Record "BET FN Barcode Helper" temporary;
        OutStream_L: OutStream;
        I_L: Integer;
        Cols_L: Integer;
        Rows_L: Integer;
    begin
        Clear(BarcodeBinary_G);
        Clear(TempBarcodeHelper_LTT);

        // check size
        if not (Size_P in [1, 2, 3, 4, 5]) then
            Error(SizeMustBeBetweenOneAndFiveErr);

        if IncludeLabel_P then
            Error(LabelIsCurrentlyNotSupportedErr);

        InitCode39(TempBarcodeHelper_LTT);

        // check digit
        // TODO

        // start sign
        TempBarcodeHelper_LTT.Get('*');
        BarcodeBinary_G.AddText(TempBarcodeHelper_LTT.Encoding);

        // separator
        BarcodeBinary_G.AddText('0');

        for I_L := 1 to StrLen(Code_P) do begin
            TempBarcodeHelper_LTT.Get(Code_P[I_L]);
            BarcodeBinary_G.AddText(TempBarcodeHelper_LTT.Encoding);

            // separator
            BarcodeBinary_G.AddText('0');
        end;

        // stop sign
        TempBarcodeHelper_LTT.Get('*');
        BarcodeBinary_G.AddText(TempBarcodeHelper_LTT.Encoding);

        Cols_L := BarcodeBinary_G.Length();
        Rows_L := Round(BarcodeBinary_G.Length() * 0.25, 1, '>');

        TempBlob_PC.CreateOutStream(OutStream_L);
        CreateHeader(OutStream_L, Cols_L, Rows_L, Size_P, IncludeLabel_P);
        CreateBarcode(OutStream_L, Cols_L, Rows_L, Size_P);
    end;

    procedure EncodeCode128(Code_P: Text; IncludeLabel_P: Boolean; Size_P: Integer; var TempBlob_PC: Codeunit "Temp Blob")
    var
        TempBarcodeHelper_LTT: Record "BET FN Barcode Helper" temporary;
        OutStream_L: OutStream;
        Cols_L: Integer;
        Rows_L: Integer;
        I_L: Integer;
        J_L: Integer;
        Charset_L: Char;
        Checksum_L: Integer;
        CodeNumber_L: Integer;
        CurrentCodeNumber_L: Integer;
        NextCodeNumber_L: Integer;
        CheckDigit_L: Integer;
        CodeIsNumber_L: Boolean;
        IsEAN14_L: Boolean;
    begin
        Clear(BarcodeBinary_G);
        Clear(TempBarcodeHelper_LTT);
        TempBarcodeHelper_LTT.DeleteAll();
        Clear(Charset_L);

        // check size
        if not (Size_P in [1, 2, 3, 4, 5]) then
            Error(SizeMustBeBetweenOneAndFiveErr);

        if IncludeLabel_P then
            Error(LabelIsCurrentlyNotSupportedErr);

        // initialize encoding table
        InitCode128(TempBarcodeHelper_LTT);

        // check for EAN-14
        IsEAN14_L := (StrLen(Code_P) = 16) and (Format(Code_P[1]) + Format(Code_P[2]) = '01');

        // starting quiet zone
        BarcodeBinary_G.AddText('0000000000');

        for I_L := 1 to StrLen(Code_P) do begin
            TempBarcodeHelper_LTT.Reset();
            CodeIsNumber_L := false;
            J_L += 1;

            // check consecutive numbers
            if Evaluate(CurrentCodeNumber_L, Format(Code_P[I_L])) then
                CodeIsNumber_L := Evaluate(NextCodeNumber_L, Format(Code_P[I_L + 1]));

            // . is evaluated as 0
            if (Format(Code_P[I_L]) = '.') or (Format(Code_P[I_L + 1]) = '.') then
                CodeIsNumber_L := false;

            if CodeIsNumber_L and (CurrentCodeNumber_L in [0, 1, 2, 3, 4, 5, 6, 7, 8, 9])
              and (NextCodeNumber_L in [0, 1, 2, 3, 4, 5, 6, 7, 8, 9]) then begin

                // consecutive numbers use Charset C
                if (Charset_L <> 'C') then begin
                    if (I_L = 1) then begin
                        TempBarcodeHelper_LTT.Get('STARTC');
                        Evaluate(CodeNumber_L, TempBarcodeHelper_LTT.Value);
                        Checksum_L := CodeNumber_L;
                    end else begin
                        TempBarcodeHelper_LTT.Get('CODEC');
                        Evaluate(CodeNumber_L, TempBarcodeHelper_LTT.Value);
                        Checksum_L += CodeNumber_L * J_L;
                        J_L += 1;
                    end;

                    BarcodeBinary_G.AddText(TempBarcodeHelper_LTT.Encoding);
                    Charset_L := 'C';
                end;
            end else begin
                // case insensitive uses Charset A
                if UpperCase(Code_P) = Code_P then begin
                    if (Charset_L <> 'A') then begin
                        if (I_L = 1) then begin
                            TempBarcodeHelper_LTT.Get('STARTA');
                            Evaluate(CodeNumber_L, TempBarcodeHelper_LTT.Value);
                            Checksum_L := CodeNumber_L;
                        end else begin
                            TempBarcodeHelper_LTT.Get('FNC4');
                            Evaluate(CodeNumber_L, TempBarcodeHelper_LTT.Value);
                            Checksum_L += CodeNumber_L * J_L;
                            J_L += 1;
                        end;

                        BarcodeBinary_G.AddText(TempBarcodeHelper_LTT.Encoding);
                        Charset_L := 'A';
                    end;
                end else begin
                    // case sensitive uses Charset B
                    if (Charset_L <> 'B') then begin
                        if (I_L = 1) then begin
                            TempBarcodeHelper_LTT.Get('STARTB');
                            Evaluate(CodeNumber_L, TempBarcodeHelper_LTT.Value);
                            Checksum_L := CodeNumber_L;
                        end else begin
                            TempBarcodeHelper_LTT.Get('CODEB');
                            Evaluate(CodeNumber_L, TempBarcodeHelper_LTT.Value);
                            Checksum_L += CodeNumber_L * J_L;
                            J_L += 1;
                        end;

                        BarcodeBinary_G.AddText(TempBarcodeHelper_LTT.Encoding);
                        Charset_L := 'B';
                    end;
                end;
            end;

            TempBarcodeHelper_LTT.Reset();

            case Charset_L of
                'A':
                    begin
                        TempBarcodeHelper_LTT.Get(Format(Code_P[I_L]));
                        Evaluate(CodeNumber_L, TempBarcodeHelper_LTT.Value);

                        Checksum_L += CodeNumber_L * J_L;
                        BarcodeBinary_G.AddText(TempBarcodeHelper_LTT.Encoding);
                    end;
                'B':
                    begin
                        TempBarcodeHelper_LTT.SetCurrentKey(CharB);
                        TempBarcodeHelper_LTT.SetRange(CharB, Format(Code_P[I_L]));
                        TempBarcodeHelper_LTT.FindFirst();

                        Evaluate(CodeNumber_L, TempBarcodeHelper_LTT.Value);
                        Checksum_L += CodeNumber_L * J_L;

                        BarcodeBinary_G.AddText(TempBarcodeHelper_LTT.Encoding);
                    end;
                'C':
                    begin
                        // EAN-14 application identifier needs FNC1
                        if (I_L = 1) and (IsEAN14_L) then begin
                            TempBarcodeHelper_LTT.Get('FNC1');
                            Evaluate(CodeNumber_L, TempBarcodeHelper_LTT.Value);
                            Checksum_L += CodeNumber_L;
                            BarcodeBinary_G.AddText(TempBarcodeHelper_LTT.Encoding);
                            J_L += 1;
                        end;

                        TempBarcodeHelper_LTT.SetCurrentKey(Value);
                        TempBarcodeHelper_LTT.SetRange(Value, (Format(Code_P[I_L]) + Format(Code_P[I_L + 1])));
                        TempBarcodeHelper_LTT.FindFirst();

                        Evaluate(CodeNumber_L, TempBarcodeHelper_LTT.Value);
                        Checksum_L += CodeNumber_L * J_L;

                        BarcodeBinary_G.AddText(TempBarcodeHelper_LTT.Encoding);
                        I_L += 1;
                    end;
            end;
        end;

        CheckDigit_L := Checksum_L mod 103;

        TempBarcodeHelper_LTT.Reset();
        TempBarcodeHelper_LTT.SetCurrentKey(Value);

        if CheckDigit_L <= 9 then
            TempBarcodeHelper_LTT.SetRange(Value, '0' + Format(CheckDigit_L))
        else
            TempBarcodeHelper_LTT.SetRange(Value, Format(CheckDigit_L));

        TempBarcodeHelper_LTT.FindFirst();
        BarcodeBinary_G.AddText(TempBarcodeHelper_LTT.Encoding);

        // stop sign
        TempBarcodeHelper_LTT.Get('STOP');
        BarcodeBinary_G.AddText(TempBarcodeHelper_LTT.Encoding);

        // termination bar
        BarcodeBinary_G.AddText('11');

        // end quiet zone
        BarcodeBinary_G.AddText('0000000000');

        Cols_L := BarcodeBinary_G.Length();
        Rows_L := Round(BarcodeBinary_G.Length() * 0.25, 1, '>');

        TempBlob_PC.CreateOutStream(OutStream_L);
        CreateHeader(OutStream_L, Cols_L, Rows_L, Size_P, IncludeLabel_P);
        CreateBarcode(OutStream_L, Cols_L, Rows_L, Size_P);
    end;

    procedure Encode2Of5(Code_P: Text; IncludeLabel_P: Boolean; Size_P: Integer; var TempBlob_PC: Codeunit "Temp Blob")
    var
        OutStream_L: OutStream;
        Encoding_L: array[10] of Text;
        I_L: Integer;
        Pos_L: Integer;
        ChecksumEven_L: Integer;
        ChecksumOdd_L: Integer;
        NumericDataOnlyErr: Label 'ES25-1: Numeric data only.';
    begin
        Clear(BarcodeBinary_G);

        // check numeric
        Pos_L := 1;
        repeat
            if not TypeHelper_GC.IsNumeric(CopyStr(Code_P, Pos_L, 8)) then
                Error(NumericDataOnlyErr);
            Pos_L += 8;
        until Pos_L >= StrLen(Code_P);

        // check size
        if not (Size_P in [1, 2, 3, 4, 5]) then
            Error(SizeMustBeBetweenOneAndFiveErr);

        if IncludeLabel_P then
            Error(LabelIsCurrentlyNotSupportedErr);

        // initialize encoding table
        Encoding_L[1] := '10101110111010';
        Encoding_L[2] := '11101010101110';
        Encoding_L[3] := '10111010101110';
        Encoding_L[4] := '11101110101010';
        Encoding_L[5] := '10101110101110';
        Encoding_L[6] := '11101011101010';
        Encoding_L[7] := '10111011101010';
        Encoding_L[8] := '10101011101110';
        Encoding_L[9] := '11101010111010';
        Encoding_L[10] := '10111010111010';

        // start guard
        BarcodeBinary_G.AddText('1110111010');

        Clear(Pos_L);
        for I_L := 1 to StrLen(Code_P) do begin
            Evaluate(Pos_L, Format(Code_P[I_L]));
            if I_L mod 2 = 0 then begin
                ChecksumEven_L += Pos_L
            end else begin
                ChecksumOdd_L += Pos_L;
            end;
            BarcodeBinary_G.AddText(Encoding_L[Pos_L + 1]);
        end;

        // checksum
        if StrLen(Code_P) mod 2 <> 0 then begin
            BarcodeBinary_G.AddText(Encoding_L[(((3 * ChecksumOdd_L) + ChecksumEven_L) mod 10) + 1]);
        end;

        // end guard
        BarcodeBinary_G.AddText('111010111');

        TempBlob_PC.CreateOutStream(OutStream_L);
        CreateHeader(OutStream_L, BarcodeBinary_G.Length(), Round(BarcodeBinary_G.Length() * 0.25, 1, '>'), Size_P, IncludeLabel_P);
        CreateBarcode(OutStream_L, BarcodeBinary_G.Length(), Round(BarcodeBinary_G.Length() * 0.25, 1, '>'), Size_P);
    end;

    procedure Encode2Of5Interleaved(Code_P: Text; IncludeLabel_P: Boolean; Size_P: Integer; var TempBlob_PC: Codeunit "Temp Blob")
    var
        Encoding_L: array[10] of Text;
        I_L: Integer;
        J_L: Integer;
        Big_L: Integer;
        Small_L: Integer;
        EncodingBig_L: Text[5];
        EncodingSmall_L: Text[5];
        OutStream_L: OutStream;
        Cols_L: Integer;
        Rows_L: Integer;
        Pos_L: Integer;
        ChecksumEven_L: Integer;
        ChecksumOdd_L: Integer;
        DataLengthInvalidErr: Label 'EI25-1: Data length invalid.';
    begin
        Clear(BarcodeBinary_G);

        // check numeric
        Pos_L := 1;
        repeat
            if not TypeHelper_GC.IsNumeric(CopyStr(Code_P, Pos_L, 8)) then
                Error(DataLengthInvalidErr);
            Pos_L += 8;
        until Pos_L >= StrLen(Code_P);

        // check size
        if not (Size_P in [1, 2, 3, 4, 5]) then
            Error(SizeMustBeBetweenOneAndFiveErr);

        if IncludeLabel_P then
            Error(LabelIsCurrentlyNotSupportedErr);

        // initialize encoding table
        // narrow (0) and wide (1) line/bar
        Encoding_L[1] := '00110';
        Encoding_L[2] := '10001';
        Encoding_L[3] := '01001';
        Encoding_L[4] := '11000';
        Encoding_L[5] := '00101';
        Encoding_L[6] := '10100';
        Encoding_L[7] := '01100';
        Encoding_L[8] := '00011';
        Encoding_L[9] := '10010';
        Encoding_L[10] := '01010';

        // left guard
        BarcodeBinary_G.AddText('1010');

        for I_L := 1 to StrLen(Code_P) do begin
            if I_L mod 2 = 0 then begin
                Evaluate(Small_L, Format(Code_P[I_L]));
                ChecksumEven_L += Small_L;
                Small_L += 1;
                EncodingBig_L := Encoding_L[Big_L];
                EncodingSmall_L := Encoding_L[Small_L];

                for J_L := 1 to 5 do begin
                    if Format(EncodingBig_L[J_L]) = '1' then
                        BarcodeBinary_G.AddText('11')
                    else
                        BarcodeBinary_G.AddText('1');

                    if Format(EncodingSmall_L[J_L]) = '1' then
                        BarcodeBinary_G.AddText('00')
                    else
                        BarcodeBinary_G.AddText('0');
                end;
            end else begin
                Evaluate(Big_L, Format(Code_P[I_L]));
                ChecksumOdd_L += Big_L;
                Big_L += 1;
            end;
        end;

        // checksum
        if StrLen(Code_P) mod 2 <> 0 then begin
            Evaluate(Small_L, Format((((3 * ChecksumOdd_L) + ChecksumEven_L) mod 10)));
            Small_L += 1;
            EncodingBig_L := Encoding_L[Big_L];
            EncodingSmall_L := Encoding_L[Small_L];

            for J_L := 1 to 5 do begin
                if Format(EncodingBig_L[J_L]) = '1' then
                    BarcodeBinary_G.AddText('11')
                else
                    BarcodeBinary_G.AddText('1');

                if Format(EncodingSmall_L[J_L]) = '1' then
                    BarcodeBinary_G.AddText('00')
                else
                    BarcodeBinary_G.AddText('0');
            end;
        end;

        // right guard
        BarcodeBinary_G.AddText('1101');

        Cols_L := BarcodeBinary_G.Length();
        Rows_L := Round(BarcodeBinary_G.Length() * 0.25, 1, '>');

        TempBlob_PC.CreateOutStream(OutStream_L);
        CreateHeader(OutStream_L, Cols_L, Rows_L, Size_P, IncludeLabel_P);
        CreateBarcode(OutStream_L, Cols_L, Rows_L, Size_P);
    end;

    procedure EncodePharmacode(Code_P: Text; IncludeLabel_P: Boolean; Size_P: Integer; var TempBlob_PC: Codeunit "Temp Blob")
    var
        OutStream_L: OutStream;
        Code_L: Integer;
        I_L: Integer;
        StartIndex_L: Integer;
        Sum_L: Integer;
        Power_L: Integer;
        Cols_L: Integer;
        Rows_L: Integer;
        NumericDataOnlyErr: Label 'EPHARM-1: Numeric data only.';
        DataCannotBeLongerThanErr: Label 'EPHARM-2: Data cannot be longer than 6 digits.';
        DataInvalidErr: Label 'EPHARM-3: Data invalid.';
        DataMustBeBetweenErr: Label 'EPHARM-4: Data must be between 3 and 131070.';
    begin
        Clear(BarcodeBinary_G);

        // check numeric
        if not TypeHelper_GC.IsNumeric(Code_P) then
            Error(NumericDataOnlyErr);

        // check length
        if StrLen(Code_P) > 6 then
            Error(DataCannotBeLongerThanErr);

        // check value
        if not Evaluate(Code_L, Code_P) then
            Error(DataInvalidErr);

        // check value range
        if (Code_L < 3) or (Code_L > 131070) then
            Error(DataMustBeBetweenErr);

        // check size
        if not (Size_P in [1, 2, 3, 4, 5]) then
            Error(SizeMustBeBetweenOneAndFiveErr);

        if IncludeLabel_P then
            Error(LabelIsCurrentlyNotSupportedErr);

        for I_L := 16 downto 1 do begin
            if Power(2, I_L) < (Code_L / 2) then begin
                StartIndex_L := I_L;
                break;
            end;
        end;

        Sum_L := Power(2, StartIndex_L + 1) - 2;

        for I_L := StartIndex_L downto 0 do begin
            // add gap
            if I_L <> StartIndex_L then
                BarcodeBinary_G.AddText('00');

            Power_L := Power(2, I_L);

            if (Code_L - Sum_L) > Power_L then begin
                // add thick bar
                Sum_L += Power_L;
                BarcodeBinary_G.AddText('111');
            end else
                // add thin bar
                BarcodeBinary_G.AddText('1');
        end;

        Cols_L := BarcodeBinary_G.Length();
        Rows_L := Round(BarcodeBinary_G.Length() * 0.25, 1, '>');

        TempBlob_PC.CreateOutStream(OutStream_L);
        CreateHeader(OutStream_L, Cols_L, Rows_L, Size_P, IncludeLabel_P);

        CreateBarcode(OutStream_L, Cols_L, Rows_L, Size_P);
    end;

    local procedure CreateHeader(var OutStream_P: OutStream; Cols_P: Integer; Rows_P: Integer; Size_P: Integer; IncludeLabel_P: Boolean)
    var
        Resolution_L: Integer;
        Width_L: Integer;
        Height_L: Integer;
        FileSize_L: Integer;
        Char_L: Char;
    begin
        // pixel per metre
        Resolution_L := Round(2835 / Size_P, 1, '=');

        Width_L := Cols_P * Size_P;
        Height_L := Rows_P * Size_P;

        // ############################
        // bitmap file header (14 byte) ...
        // ############################

        // magic numbers
        Char_L := 'B';
        OutStream_P.Write(Char_L, 1);
        Char_L := 'M';
        OutStream_P.Write(Char_L, 1);

        if IncludeLabel_P then begin
            // EAN-8/-13 Label
            Height_L := Height_L + (Height_L / 4);
        end;

        // bitmap file size
        if Width_L mod 32 > 0 then
            FileSize_L := Width_L + (32 - (Width_L mod 32));
        FileSize_L := 62 + (Height_L * FileSize_L) / 8;
        OutStream_P.Write(FileSize_L, 4);

        // application specific (unused)
        OutStream_P.Write(0, 4);

        // start of first data byte
        OutStream_P.Write(62, 4);

        // ############################
        // ... bitmap file header (14 byte)
        // ############################

        // ############################
        // DIB (device independent bitmap) header (40 byte) ...
        // ############################

        // number of bytes in DIB header
        OutStream_P.Write(40, 4);

        // width in px
        OutStream_P.Write(Width_L, 4);

        // height in px
        OutStream_P.Write(Height_L, 4);

        //number of colour planes
        Char_L := 1;
        OutStream_P.Write(Char_L, 1);

        // padding for colour planes
        Char_L := 0;
        OutStream_P.Write(Char_L, 1);

        // number of bits per pixel
        Char_L := 1;
        OutStream_P.Write(Char_L, 1);

        // padding for bits per pixel
        Char_L := 0;
        OutStream_P.Write(Char_L, 1);

        // compression algorithm
        OutStream_P.Write(0, 4);

        // size of bitmap data (optional)
        OutStream_P.Write(0, 4);

        // horizontal resolution
        OutStream_P.Write(Resolution_L, 4);

        // vertical resolution
        OutStream_P.Write(Resolution_L, 4);

        // number of colours in the palette
        OutStream_P.Write(0, 4);

        // important colours (0: all important)
        OutStream_P.Write(0, 4);

        // ############################
        // ... DIB header (40 byte)
        // ############################

        // ############################
        // Colour Table (only for <= 8bit bit depth) ...
        // ############################

        // An unset bit will refer to the first colour table entry
        // and a set bit will refer to the last (second) colour table entry
        // --> BarcodeBinary_G bits are "coloured" that way (0=white,1=black)

        // first colour (white)
        Char_L := 160;
        OutStream_P.Write(Char_L, 1);
        OutStream_P.Write(Char_L, 1);
        OutStream_P.Write(Char_L, 1);
        Char_L := 0;
        OutStream_P.Write(Char_L, 1);

        // last colour (black)
        OutStream_P.Write(0, 4);

        // ############################
        // ... Color Table (only for <= 8bit bit depth)
        // ############################
    end;

    local procedure CreateBarcode(var OutStream_P: OutStream; Cols_P: Integer; Rows_P: Integer; Size_P: Integer)
    var
        Int_L: array[500] of Integer;
        Byte_L: Byte;
        Width_L: Integer;
        Height_L: Integer;
        Rows_L: Integer;
        I_L: Integer;
    begin
        Width_L := Cols_P * Size_P;
        Height_L := Rows_P * Size_P;

        // get data of the first row
        GetBarcodeData(Int_L, Cols_P, Size_P);

        for Rows_L := 1 to Height_L do begin
            for I_L := 1 to ArrayLen(Int_L) do begin
                if Int_L[I_L] = -1 then
                    break;

                Byte_L := Int_L[I_L];
                OutStream_P.Write(Byte_L, 1);
            end;
        end;
    end;

    local procedure GetBarcodeData(var Int_P: array[500] of Integer; Cols_P: Integer; Size_P: Integer)
    var
        Cols_L: Integer;
        BitText_L: Text[1];
        I_L: Integer;
        ByteText_L: Text[8];
        Width_L: Integer;
        Counter_L: Integer;
    begin
        Clear(Int_P);

        Width_L := Cols_P * Size_P;

        // create byte array
        for Cols_L := 1 to Cols_P do begin
            BarcodeBinary_G.GetSubText(BitText_L, Cols_L, 1);
            for I_L := 1 to Size_P do begin
                ByteText_L += BitText_L;
                if StrLen(ByteText_L) = 8 then begin
                    Counter_L += 1;
                    Int_P[Counter_L] := BinaryToInteger(ByteText_L);
                    ByteText_L := '';
                end;
            end;
        end;

        // padding for single byte
        if ByteText_L <> '' then begin
            Counter_L += 1;
            for I_L := StrLen(ByteText_L) to 7 do
                ByteText_L += '0';
            Int_P[Counter_L] := BinaryToInteger(ByteText_L);
            ByteText_L := '';
        end;

        // padding for dword
        if (Width_L mod 32) > 0 then begin
            I_L := 8;
            while I_L <= (32 - (Width_L mod 32)) do begin
                I_L += 8;
                Counter_L += 1;
                Int_P[Counter_L] := 0;
            end;
        end;

        // block unused array entries
        for I_L := Counter_L + 1 to ArrayLen(Int_P) do
            Int_P[I_L] := -1;
    end;

    local procedure CreateLabel(var OutStream_P: OutStream; LabelText_P: BigText; Cols_P: Integer; Rows_P: Integer; Size_P: Integer)
    var
        Int_L: array[10000] of Integer;
        Byte_L: Byte;
        I_L: Integer;
    begin
        GetLabelData(LabelText_P, Int_L, Cols_P, Rows_P / 4, Size_P);

        for I_L := 1 to ArrayLen(Int_L) do begin
            if Int_L[I_L] = -1 then
                break;

            Byte_L := Int_L[I_L];
            OutStream_P.Write(Byte_L, 1);
        end;
    end;

    local procedure GetLabelData(BigText_P: BigText; var Int_P: array[10000] of Integer; Cols_P: Integer; Rows_P: Integer; Size_P: Integer)
    var
        Cols_L: Integer;
        BitText_L: Text[1];
        I_L: Integer;
        J_L: Integer;
        ByteText_L: Text[8];
        Width_L: Integer;
        Height_L: Integer;
        Counter_L: Integer;
        Rows_L: Integer;
    begin
        Clear(Int_P);

        Width_L := Cols_P * Size_P;
        Height_L := Rows_P * Size_P;

        for Rows_L := Rows_P downto 1 do begin
            for J_L := 1 to Size_P do begin
                for Cols_L := 1 to Cols_P do begin
                    BigText_P.GetSubText(BitText_L, ((Cols_P * Rows_L) - (Cols_P - Cols_L)), 1);
                    for I_L := 1 to Size_P do begin
                        if StrLen(ByteText_L) = 8 then begin
                            Counter_L += 1;
                            Int_P[Counter_L] := BinaryToInteger(ByteText_L);
                            ByteText_L := '';
                        end;
                        ByteText_L += BitText_L;
                    end;
                end;

                // padding for single byte
                if ByteText_L <> '' then begin
                    Counter_L += 1;
                    for I_L := StrLen(ByteText_L) to 7 do begin
                        ByteText_L += '0';
                    end;
                    Int_P[Counter_L] := BinaryToInteger(ByteText_L);
                    ByteText_L := '';
                end;

                // padding for dword
                if (Width_L mod 32) > 0 then begin
                    I_L := 8;
                    while I_L <= (32 - (Width_L mod 32)) do begin
                        I_L += 8;
                        Counter_L += 1;
                        Int_P[Counter_L] := 0;
                    end;
                end;
            end;
        end;

        for I_L := Counter_L + 1 to ArrayLen(Int_P) do
            Int_P[I_L] := -1;
    end;

    [Scope('OnPrem')]
    procedure BinaryToInteger(Binary_P: Text): Integer
    var
        Length_L: Integer;
        I_L: Integer;
        Result_L: Integer;
    begin
        Length_L := StrLen(Binary_P);
        for I_L := 1 to Length_L do
            if Binary_P[I_L] = '1' then
                Result_L += Power(2, Length_L - I_L);
        exit(Result_L);
    end;

    local procedure InitCode39(var BarcodeHelper_PTT: Record "BET FN Barcode Helper" temporary)
    begin
        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := '0';
        BarcodeHelper_PTT.Value := '0';
        BarcodeHelper_PTT.Encoding := '110101001011';
        BarcodeHelper_PTT.Insert();

        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := '1';
        BarcodeHelper_PTT.Value := '1';
        BarcodeHelper_PTT.Encoding := '110100101011';
        BarcodeHelper_PTT.Insert();

        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := '2';
        BarcodeHelper_PTT.Value := '2';
        BarcodeHelper_PTT.Encoding := '101100101011';
        BarcodeHelper_PTT.Insert();

        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := '3';
        BarcodeHelper_PTT.Value := '3';
        BarcodeHelper_PTT.Encoding := '110110010101';
        BarcodeHelper_PTT.Insert();

        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := '4';
        BarcodeHelper_PTT.Value := '4';
        BarcodeHelper_PTT.Encoding := '101001101011';
        BarcodeHelper_PTT.Insert();

        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := '5';
        BarcodeHelper_PTT.Value := '5';
        BarcodeHelper_PTT.Encoding := '110100110101';
        BarcodeHelper_PTT.Insert();

        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := '6';
        BarcodeHelper_PTT.Value := '6';
        BarcodeHelper_PTT.Encoding := '101100110101';
        BarcodeHelper_PTT.Insert();

        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := '7';
        BarcodeHelper_PTT.Value := '7';
        BarcodeHelper_PTT.Encoding := '101001011011';
        BarcodeHelper_PTT.Insert();

        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := '8';
        BarcodeHelper_PTT.Value := '8';
        BarcodeHelper_PTT.Encoding := '110100101101';
        BarcodeHelper_PTT.Insert();

        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := '9';
        BarcodeHelper_PTT.Value := '9';
        BarcodeHelper_PTT.Encoding := '101100101101';
        BarcodeHelper_PTT.Insert();

        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := 'A';
        BarcodeHelper_PTT.Value := '10';
        BarcodeHelper_PTT.Encoding := '110101001011';
        BarcodeHelper_PTT.Insert();

        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := 'B';
        BarcodeHelper_PTT.Value := '11';
        BarcodeHelper_PTT.Encoding := '101101001011';
        BarcodeHelper_PTT.Insert();

        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := 'C';
        BarcodeHelper_PTT.Value := '12';
        BarcodeHelper_PTT.Encoding := '110110100101';
        BarcodeHelper_PTT.Insert();

        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := 'D';
        BarcodeHelper_PTT.Value := '13';
        BarcodeHelper_PTT.Encoding := '101011001011';
        BarcodeHelper_PTT.Insert();

        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := 'E';
        BarcodeHelper_PTT.Value := '14';
        BarcodeHelper_PTT.Encoding := '110101100101';
        BarcodeHelper_PTT.Insert();

        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := 'F';
        BarcodeHelper_PTT.Value := '15';
        BarcodeHelper_PTT.Encoding := '101101100101';
        BarcodeHelper_PTT.Insert();

        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := 'G';
        BarcodeHelper_PTT.Value := '16';
        BarcodeHelper_PTT.Encoding := '101010011011';
        BarcodeHelper_PTT.Insert();

        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := 'H';
        BarcodeHelper_PTT.Value := '17';
        BarcodeHelper_PTT.Encoding := '110101001101';
        BarcodeHelper_PTT.Insert();

        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := 'I';
        BarcodeHelper_PTT.Value := '18';
        BarcodeHelper_PTT.Encoding := '101101001101';
        BarcodeHelper_PTT.Insert();

        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := 'J';
        BarcodeHelper_PTT.Value := '19';
        BarcodeHelper_PTT.Encoding := '101011001101';
        BarcodeHelper_PTT.Insert();

        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := 'K';
        BarcodeHelper_PTT.Value := '20';
        BarcodeHelper_PTT.Encoding := '110101010011';
        BarcodeHelper_PTT.Insert();

        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := 'L';
        BarcodeHelper_PTT.Value := '21';
        BarcodeHelper_PTT.Encoding := '101101010011';
        BarcodeHelper_PTT.Insert();

        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := 'M';
        BarcodeHelper_PTT.Value := '22';
        BarcodeHelper_PTT.Encoding := '110110101001';
        BarcodeHelper_PTT.Insert();

        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := 'N';
        BarcodeHelper_PTT.Value := '23';
        BarcodeHelper_PTT.Encoding := '101011010011';
        BarcodeHelper_PTT.Insert();

        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := 'O';
        BarcodeHelper_PTT.Value := '24';
        BarcodeHelper_PTT.Encoding := '110101101001';
        BarcodeHelper_PTT.Insert();

        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := 'P';
        BarcodeHelper_PTT.Value := '25';
        BarcodeHelper_PTT.Encoding := '101101101001';
        BarcodeHelper_PTT.Insert();

        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := 'Q';
        BarcodeHelper_PTT.Value := '26';
        BarcodeHelper_PTT.Encoding := '101010110011';
        BarcodeHelper_PTT.Insert();

        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := 'R';
        BarcodeHelper_PTT.Value := '27';
        BarcodeHelper_PTT.Encoding := '110101011001';
        BarcodeHelper_PTT.Insert();

        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := 'S';
        BarcodeHelper_PTT.Value := '28';
        BarcodeHelper_PTT.Encoding := '101101011001';
        BarcodeHelper_PTT.Insert();

        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := 'T';
        BarcodeHelper_PTT.Value := '29';
        BarcodeHelper_PTT.Encoding := '101011011001';
        BarcodeHelper_PTT.Insert();

        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := 'U';
        BarcodeHelper_PTT.Value := '30';
        BarcodeHelper_PTT.Encoding := '110010101011';
        BarcodeHelper_PTT.Insert();

        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := 'V';
        BarcodeHelper_PTT.Value := '31';
        BarcodeHelper_PTT.Encoding := '100110101011';
        BarcodeHelper_PTT.Insert();

        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := 'W';
        BarcodeHelper_PTT.Value := '32';
        BarcodeHelper_PTT.Encoding := '110011010101';
        BarcodeHelper_PTT.Insert();

        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := 'X';
        BarcodeHelper_PTT.Value := '33';
        BarcodeHelper_PTT.Encoding := '100101101011';
        BarcodeHelper_PTT.Insert();

        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := 'Y';
        BarcodeHelper_PTT.Value := '34';
        BarcodeHelper_PTT.Encoding := '110010110101';
        BarcodeHelper_PTT.Insert();

        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := 'Z';
        BarcodeHelper_PTT.Value := '35';
        BarcodeHelper_PTT.Encoding := '100110110101';
        BarcodeHelper_PTT.Insert();

        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := '-';
        BarcodeHelper_PTT.Value := '36';
        BarcodeHelper_PTT.Encoding := '100101011011';
        BarcodeHelper_PTT.Insert();

        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := '.';
        BarcodeHelper_PTT.Value := '37';
        BarcodeHelper_PTT.Encoding := '110010101101';
        BarcodeHelper_PTT.Insert();

        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := ' ';
        BarcodeHelper_PTT.Value := '38';
        BarcodeHelper_PTT.Encoding := '100110101101';
        BarcodeHelper_PTT.Insert();

        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := '$';
        BarcodeHelper_PTT.Value := '39';
        BarcodeHelper_PTT.Encoding := '100100100101';
        BarcodeHelper_PTT.Insert();

        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := '/';
        BarcodeHelper_PTT.Value := '40';
        BarcodeHelper_PTT.Encoding := '100100101001';
        BarcodeHelper_PTT.Insert();

        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := '+';
        BarcodeHelper_PTT.Value := '41';
        BarcodeHelper_PTT.Encoding := '100101001001';
        BarcodeHelper_PTT.Insert();

        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := '%';
        BarcodeHelper_PTT.Value := '42';
        BarcodeHelper_PTT.Encoding := '101001001001';
        BarcodeHelper_PTT.Insert();

        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := '*';
        BarcodeHelper_PTT.Value := '';
        BarcodeHelper_PTT.Encoding := '100101101101';
        BarcodeHelper_PTT.Insert();
    end;

    local procedure InitCode128(var BarcodeHelper_PTT: Record "BET FN Barcode Helper" temporary)
    begin
        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := ' ';
        BarcodeHelper_PTT.CharB := ' ';
        BarcodeHelper_PTT.CharC := ' ';
        BarcodeHelper_PTT.Value := '00';
        BarcodeHelper_PTT.Encoding := '11011001100';
        BarcodeHelper_PTT.Insert();

        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := '!';
        BarcodeHelper_PTT.CharB := '!';
        BarcodeHelper_PTT.CharC := '01';
        BarcodeHelper_PTT.Value := '01';
        BarcodeHelper_PTT.Encoding := '11001101100';
        BarcodeHelper_PTT.Insert();

        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := '"';
        BarcodeHelper_PTT.CharB := '"';
        BarcodeHelper_PTT.CharC := '02';
        BarcodeHelper_PTT.Value := '02';
        BarcodeHelper_PTT.Encoding := '11001100110';
        BarcodeHelper_PTT.Insert();

        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := '#';
        BarcodeHelper_PTT.CharB := '#';
        BarcodeHelper_PTT.CharC := '03';
        BarcodeHelper_PTT.Value := '03';
        BarcodeHelper_PTT.Encoding := '10010011000';
        BarcodeHelper_PTT.Insert();

        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := '$';
        BarcodeHelper_PTT.CharB := '$';
        BarcodeHelper_PTT.CharC := '04';
        BarcodeHelper_PTT.Value := '04';
        BarcodeHelper_PTT.Encoding := '10010001100';
        BarcodeHelper_PTT.Insert();

        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := '%';
        BarcodeHelper_PTT.CharB := '%';
        BarcodeHelper_PTT.CharC := '05';
        BarcodeHelper_PTT.Value := '05';
        BarcodeHelper_PTT.Encoding := '10001001100';
        BarcodeHelper_PTT.Insert();

        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := '&';
        BarcodeHelper_PTT.CharB := '&';
        BarcodeHelper_PTT.CharC := '06';
        BarcodeHelper_PTT.Value := '06';
        BarcodeHelper_PTT.Encoding := '10011001000';
        BarcodeHelper_PTT.Insert();

        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := '''';
        BarcodeHelper_PTT.CharB := '''';
        BarcodeHelper_PTT.CharC := '07';
        BarcodeHelper_PTT.Value := '07';
        BarcodeHelper_PTT.Encoding := '10011000100';
        BarcodeHelper_PTT.Insert();

        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := '(';
        BarcodeHelper_PTT.CharB := '(';
        BarcodeHelper_PTT.CharC := '08';
        BarcodeHelper_PTT.Value := '08';
        BarcodeHelper_PTT.Encoding := '10001100100';
        BarcodeHelper_PTT.Insert();

        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := ')';
        BarcodeHelper_PTT.CharB := ')';
        BarcodeHelper_PTT.CharC := '09';
        BarcodeHelper_PTT.Value := '09';
        BarcodeHelper_PTT.Encoding := '11001001000';
        BarcodeHelper_PTT.Insert();

        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := '*';
        BarcodeHelper_PTT.CharB := '*';
        BarcodeHelper_PTT.CharC := '10';
        BarcodeHelper_PTT.Value := '10';
        BarcodeHelper_PTT.Encoding := '11001000100';
        BarcodeHelper_PTT.Insert();

        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := '+';
        BarcodeHelper_PTT.CharB := '+';
        BarcodeHelper_PTT.CharC := '11';
        BarcodeHelper_PTT.Value := '11';
        BarcodeHelper_PTT.Encoding := '11000100100';
        BarcodeHelper_PTT.Insert();

        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := ',';
        BarcodeHelper_PTT.CharB := ',';
        BarcodeHelper_PTT.CharC := '12';
        BarcodeHelper_PTT.Value := '12';
        BarcodeHelper_PTT.Encoding := '10110011100';
        BarcodeHelper_PTT.Insert();

        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := '-';
        BarcodeHelper_PTT.CharB := '-';
        BarcodeHelper_PTT.CharC := '13';
        BarcodeHelper_PTT.Value := '13';
        BarcodeHelper_PTT.Encoding := '10011011100';
        BarcodeHelper_PTT.Insert();

        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := '.';
        BarcodeHelper_PTT.CharB := '.';
        BarcodeHelper_PTT.CharC := '14';
        BarcodeHelper_PTT.Value := '14';
        BarcodeHelper_PTT.Encoding := '10011001110';
        BarcodeHelper_PTT.Insert();

        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := '/';
        BarcodeHelper_PTT.CharB := '/';
        BarcodeHelper_PTT.CharC := '15';
        BarcodeHelper_PTT.Value := '15';
        BarcodeHelper_PTT.Encoding := '10111001100';
        BarcodeHelper_PTT.Insert();

        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := '0';
        BarcodeHelper_PTT.CharB := '0';
        BarcodeHelper_PTT.CharC := '16';
        BarcodeHelper_PTT.Value := '16';
        BarcodeHelper_PTT.Encoding := '10011101100';
        BarcodeHelper_PTT.Insert();

        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := '1';
        BarcodeHelper_PTT.CharB := '1';
        BarcodeHelper_PTT.CharC := '17';
        BarcodeHelper_PTT.Value := '17';
        BarcodeHelper_PTT.Encoding := '10011100110';
        BarcodeHelper_PTT.Insert();

        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := '2';
        BarcodeHelper_PTT.CharB := '2';
        BarcodeHelper_PTT.CharC := '18';
        BarcodeHelper_PTT.Value := '18';
        BarcodeHelper_PTT.Encoding := '11001110010';
        BarcodeHelper_PTT.Insert();

        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := '3';
        BarcodeHelper_PTT.CharB := '3';
        BarcodeHelper_PTT.CharC := '19';
        BarcodeHelper_PTT.Value := '19';
        BarcodeHelper_PTT.Encoding := '11001011100';
        BarcodeHelper_PTT.Insert();

        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := '4';
        BarcodeHelper_PTT.CharB := '4';
        BarcodeHelper_PTT.CharC := '20';
        BarcodeHelper_PTT.Value := '20';
        BarcodeHelper_PTT.Encoding := '11001001110';
        BarcodeHelper_PTT.Insert();

        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := '5';
        BarcodeHelper_PTT.CharB := '5';
        BarcodeHelper_PTT.CharC := '21';
        BarcodeHelper_PTT.Value := '21';
        BarcodeHelper_PTT.Encoding := '11011100100';
        BarcodeHelper_PTT.Insert();

        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := '6';
        BarcodeHelper_PTT.CharB := '6';
        BarcodeHelper_PTT.CharC := '22';
        BarcodeHelper_PTT.Value := '22';
        BarcodeHelper_PTT.Encoding := '11001110100';
        BarcodeHelper_PTT.Insert();

        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := '7';
        BarcodeHelper_PTT.CharB := '7';
        BarcodeHelper_PTT.CharC := '23';
        BarcodeHelper_PTT.Value := '23';
        BarcodeHelper_PTT.Encoding := '11101101110';
        BarcodeHelper_PTT.Insert();

        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := '8';
        BarcodeHelper_PTT.CharB := '8';
        BarcodeHelper_PTT.CharC := '24';
        BarcodeHelper_PTT.Value := '24';
        BarcodeHelper_PTT.Encoding := '11101001100';
        BarcodeHelper_PTT.Insert();

        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := '9';
        BarcodeHelper_PTT.CharB := '9';
        BarcodeHelper_PTT.CharC := '25';
        BarcodeHelper_PTT.Value := '25';
        BarcodeHelper_PTT.Encoding := '11100101100';
        BarcodeHelper_PTT.Insert();

        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := ':';
        BarcodeHelper_PTT.CharB := ':';
        BarcodeHelper_PTT.CharC := '26';
        BarcodeHelper_PTT.Value := '26';
        BarcodeHelper_PTT.Encoding := '11100100110';
        BarcodeHelper_PTT.Insert();

        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := ';';
        BarcodeHelper_PTT.CharB := ';';
        BarcodeHelper_PTT.CharC := '27';
        BarcodeHelper_PTT.Value := '27';
        BarcodeHelper_PTT.Encoding := '11101100100';
        BarcodeHelper_PTT.Insert();

        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := '<';
        BarcodeHelper_PTT.CharB := '<';
        BarcodeHelper_PTT.CharC := '28';
        BarcodeHelper_PTT.Value := '28';
        BarcodeHelper_PTT.Encoding := '11100110100';
        BarcodeHelper_PTT.Insert();

        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := '=';
        BarcodeHelper_PTT.CharB := '=';
        BarcodeHelper_PTT.CharC := '29';
        BarcodeHelper_PTT.Value := '29';
        BarcodeHelper_PTT.Encoding := '11100110010';
        BarcodeHelper_PTT.Insert();

        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := '>';
        BarcodeHelper_PTT.CharB := '>';
        BarcodeHelper_PTT.CharC := '30';
        BarcodeHelper_PTT.Value := '30';
        BarcodeHelper_PTT.Encoding := '11011011000';
        BarcodeHelper_PTT.Insert();

        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := '?';
        BarcodeHelper_PTT.CharB := '?';
        BarcodeHelper_PTT.CharC := '31';
        BarcodeHelper_PTT.Value := '31';
        BarcodeHelper_PTT.Encoding := '11011000110';
        BarcodeHelper_PTT.Insert();

        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := '@';
        BarcodeHelper_PTT.CharB := '@';
        BarcodeHelper_PTT.CharC := '32';
        BarcodeHelper_PTT.Value := '32';
        BarcodeHelper_PTT.Encoding := '11000110110';
        BarcodeHelper_PTT.Insert();

        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := 'A';
        BarcodeHelper_PTT.CharB := 'A';
        BarcodeHelper_PTT.CharC := '33';
        BarcodeHelper_PTT.Value := '33';
        BarcodeHelper_PTT.Encoding := '10100011000';
        BarcodeHelper_PTT.Insert();

        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := 'B';
        BarcodeHelper_PTT.CharB := 'B';
        BarcodeHelper_PTT.CharC := '34';
        BarcodeHelper_PTT.Value := '34';
        BarcodeHelper_PTT.Encoding := '10001011000';
        BarcodeHelper_PTT.Insert();

        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := 'C';
        BarcodeHelper_PTT.CharB := 'C';
        BarcodeHelper_PTT.CharC := '35';
        BarcodeHelper_PTT.Value := '35';
        BarcodeHelper_PTT.Encoding := '10001000110';
        BarcodeHelper_PTT.Insert();

        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := 'D';
        BarcodeHelper_PTT.CharB := 'D';
        BarcodeHelper_PTT.CharC := '36';
        BarcodeHelper_PTT.Value := '36';
        BarcodeHelper_PTT.Encoding := '10110001000';
        BarcodeHelper_PTT.Insert();

        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := 'E';
        BarcodeHelper_PTT.CharB := 'E';
        BarcodeHelper_PTT.CharC := '37';
        BarcodeHelper_PTT.Value := '37';
        BarcodeHelper_PTT.Encoding := '10001101000';
        BarcodeHelper_PTT.Insert();

        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := 'F';
        BarcodeHelper_PTT.CharB := 'F';
        BarcodeHelper_PTT.CharC := '38';
        BarcodeHelper_PTT.Value := '38';
        BarcodeHelper_PTT.Encoding := '10001100010';
        BarcodeHelper_PTT.Insert();

        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := 'G';
        BarcodeHelper_PTT.CharB := 'G';
        BarcodeHelper_PTT.CharC := '39';
        BarcodeHelper_PTT.Value := '39';
        BarcodeHelper_PTT.Encoding := '11010001000';
        BarcodeHelper_PTT.Insert();

        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := 'H';
        BarcodeHelper_PTT.CharB := 'H';
        BarcodeHelper_PTT.CharC := '40';
        BarcodeHelper_PTT.Value := '40';
        BarcodeHelper_PTT.Encoding := '11000101000';
        BarcodeHelper_PTT.Insert();

        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := 'I';
        BarcodeHelper_PTT.CharB := 'I';
        BarcodeHelper_PTT.CharC := '41';
        BarcodeHelper_PTT.Value := '41';
        BarcodeHelper_PTT.Encoding := '11000100010';
        BarcodeHelper_PTT.Insert();

        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := 'J';
        BarcodeHelper_PTT.CharB := 'J';
        BarcodeHelper_PTT.CharC := '42';
        BarcodeHelper_PTT.Value := '42';
        BarcodeHelper_PTT.Encoding := '10110111000';
        BarcodeHelper_PTT.Insert();

        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := 'K';
        BarcodeHelper_PTT.CharB := 'K';
        BarcodeHelper_PTT.CharC := '43';
        BarcodeHelper_PTT.Value := '43';
        BarcodeHelper_PTT.Encoding := '10110001110';
        BarcodeHelper_PTT.Insert();

        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := 'L';
        BarcodeHelper_PTT.CharB := 'L';
        BarcodeHelper_PTT.CharC := '44';
        BarcodeHelper_PTT.Value := '44';
        BarcodeHelper_PTT.Encoding := '10001101110';
        BarcodeHelper_PTT.Insert();

        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := 'M';
        BarcodeHelper_PTT.CharB := 'M';
        BarcodeHelper_PTT.CharC := '45';
        BarcodeHelper_PTT.Value := '45';
        BarcodeHelper_PTT.Encoding := '10111011000';
        BarcodeHelper_PTT.Insert();

        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := 'N';
        BarcodeHelper_PTT.CharB := 'N';
        BarcodeHelper_PTT.CharC := '46';
        BarcodeHelper_PTT.Value := '46';
        BarcodeHelper_PTT.Encoding := '10111000110';
        BarcodeHelper_PTT.Insert();

        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := 'O';
        BarcodeHelper_PTT.CharB := 'O';
        BarcodeHelper_PTT.CharC := '47';
        BarcodeHelper_PTT.Value := '47';
        BarcodeHelper_PTT.Encoding := '10001110110';
        BarcodeHelper_PTT.Insert();

        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := 'P';
        BarcodeHelper_PTT.CharB := 'P';
        BarcodeHelper_PTT.CharC := '48';
        BarcodeHelper_PTT.Value := '48';
        BarcodeHelper_PTT.Encoding := '11101110110';
        BarcodeHelper_PTT.Insert();

        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := 'Q';
        BarcodeHelper_PTT.CharB := 'Q';
        BarcodeHelper_PTT.CharC := '49';
        BarcodeHelper_PTT.Value := '49';
        BarcodeHelper_PTT.Encoding := '11010001110';
        BarcodeHelper_PTT.Insert();

        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := 'R';
        BarcodeHelper_PTT.CharB := 'R';
        BarcodeHelper_PTT.CharC := '50';
        BarcodeHelper_PTT.Value := '50';
        BarcodeHelper_PTT.Encoding := '11000101110';
        BarcodeHelper_PTT.Insert();

        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := 'S';
        BarcodeHelper_PTT.CharB := 'S';
        BarcodeHelper_PTT.CharC := '51';
        BarcodeHelper_PTT.Value := '51';
        BarcodeHelper_PTT.Encoding := '11011101000';
        BarcodeHelper_PTT.Insert();

        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := 'T';
        BarcodeHelper_PTT.CharB := 'T';
        BarcodeHelper_PTT.CharC := '52';
        BarcodeHelper_PTT.Value := '52';
        BarcodeHelper_PTT.Encoding := '11011100010';
        BarcodeHelper_PTT.Insert();

        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := 'U';
        BarcodeHelper_PTT.CharB := 'U';
        BarcodeHelper_PTT.CharC := '53';
        BarcodeHelper_PTT.Value := '53';
        BarcodeHelper_PTT.Encoding := '11011101110';
        BarcodeHelper_PTT.Insert();

        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := 'V';
        BarcodeHelper_PTT.CharB := 'V';
        BarcodeHelper_PTT.CharC := '54';
        BarcodeHelper_PTT.Value := '54';
        BarcodeHelper_PTT.Encoding := '11101011000';
        BarcodeHelper_PTT.Insert();

        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := 'W';
        BarcodeHelper_PTT.CharB := 'W';
        BarcodeHelper_PTT.CharC := '55';
        BarcodeHelper_PTT.Value := '55';
        BarcodeHelper_PTT.Encoding := '11101000110';
        BarcodeHelper_PTT.Insert();

        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := 'X';
        BarcodeHelper_PTT.CharB := 'X';
        BarcodeHelper_PTT.CharC := '56';
        BarcodeHelper_PTT.Value := '56';
        BarcodeHelper_PTT.Encoding := '11100010110';
        BarcodeHelper_PTT.Insert();

        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := 'Y';
        BarcodeHelper_PTT.CharB := 'Y';
        BarcodeHelper_PTT.CharC := '57';
        BarcodeHelper_PTT.Value := '57';
        BarcodeHelper_PTT.Encoding := '11101101000';
        BarcodeHelper_PTT.Insert();

        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := 'Z';
        BarcodeHelper_PTT.CharB := 'Z';
        BarcodeHelper_PTT.CharC := '58';
        BarcodeHelper_PTT.Value := '58';
        BarcodeHelper_PTT.Encoding := '11101100010';
        BarcodeHelper_PTT.Insert();

        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := '[';
        BarcodeHelper_PTT.CharB := '[';
        BarcodeHelper_PTT.CharC := '59';
        BarcodeHelper_PTT.Value := '59';
        BarcodeHelper_PTT.Encoding := '11100011010';
        BarcodeHelper_PTT.Insert();

        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := '\';
        BarcodeHelper_PTT.CharB := '\';
        BarcodeHelper_PTT.CharC := '60';
        BarcodeHelper_PTT.Value := '60';
        BarcodeHelper_PTT.Encoding := '11101111010';
        BarcodeHelper_PTT.Insert();

        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := ']';
        BarcodeHelper_PTT.CharB := ']';
        BarcodeHelper_PTT.CharC := '61';
        BarcodeHelper_PTT.Value := '61';
        BarcodeHelper_PTT.Encoding := '11001000010';
        BarcodeHelper_PTT.Insert();

        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := '^';
        BarcodeHelper_PTT.CharB := '^';
        BarcodeHelper_PTT.CharC := '62';
        BarcodeHelper_PTT.Value := '62';
        BarcodeHelper_PTT.Encoding := '11110001010';
        BarcodeHelper_PTT.Insert();

        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := '_';
        BarcodeHelper_PTT.CharB := '_';
        BarcodeHelper_PTT.CharC := '63';
        BarcodeHelper_PTT.Value := '63';
        BarcodeHelper_PTT.Encoding := '10100110000';
        BarcodeHelper_PTT.Insert();

        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := 'NUL';
        BarcodeHelper_PTT.CharB := '`';
        BarcodeHelper_PTT.CharC := '64';
        BarcodeHelper_PTT.Value := '64';
        BarcodeHelper_PTT.Encoding := '10100001100';
        BarcodeHelper_PTT.Insert();

        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := 'SOH';
        BarcodeHelper_PTT.CharB := 'a';
        BarcodeHelper_PTT.CharC := '65';
        BarcodeHelper_PTT.Value := '65';
        BarcodeHelper_PTT.Encoding := '10010110000';
        BarcodeHelper_PTT.Insert();

        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := 'STX';
        BarcodeHelper_PTT.CharB := 'b';
        BarcodeHelper_PTT.CharC := '66';
        BarcodeHelper_PTT.Value := '66';
        BarcodeHelper_PTT.Encoding := '10010000110';
        BarcodeHelper_PTT.Insert();

        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := 'ETX';
        BarcodeHelper_PTT.CharB := 'c';
        BarcodeHelper_PTT.CharC := '67';
        BarcodeHelper_PTT.Value := '67';
        BarcodeHelper_PTT.Encoding := '10000101100';
        BarcodeHelper_PTT.Insert();

        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := 'EOT';
        BarcodeHelper_PTT.CharB := 'd';
        BarcodeHelper_PTT.CharC := '68';
        BarcodeHelper_PTT.Value := '68';
        BarcodeHelper_PTT.Encoding := '10000100110';
        BarcodeHelper_PTT.Insert();

        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := 'ENQ';
        BarcodeHelper_PTT.CharB := 'e';
        BarcodeHelper_PTT.CharC := '69';
        BarcodeHelper_PTT.Value := '69';
        BarcodeHelper_PTT.Encoding := '10110010000';
        BarcodeHelper_PTT.Insert();

        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := 'ACK';
        BarcodeHelper_PTT.CharB := 'f';
        BarcodeHelper_PTT.CharC := '70';
        BarcodeHelper_PTT.Value := '70';
        BarcodeHelper_PTT.Encoding := '10110000100';
        BarcodeHelper_PTT.Insert();

        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := 'BEL';
        BarcodeHelper_PTT.CharB := 'g';
        BarcodeHelper_PTT.CharC := '71';
        BarcodeHelper_PTT.Value := '71';
        BarcodeHelper_PTT.Encoding := '10011010000';
        BarcodeHelper_PTT.Insert();

        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := 'BS';
        BarcodeHelper_PTT.CharB := 'h';
        BarcodeHelper_PTT.CharC := '72';
        BarcodeHelper_PTT.Value := '72';
        BarcodeHelper_PTT.Encoding := '10011000010';
        BarcodeHelper_PTT.Insert();

        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := 'HT';
        BarcodeHelper_PTT.CharB := 'i';
        BarcodeHelper_PTT.CharC := '73';
        BarcodeHelper_PTT.Value := '73';
        BarcodeHelper_PTT.Encoding := '10000110100';
        BarcodeHelper_PTT.Insert();

        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := 'LF';
        BarcodeHelper_PTT.CharB := 'j';
        BarcodeHelper_PTT.CharC := '74';
        BarcodeHelper_PTT.Value := '74';
        BarcodeHelper_PTT.Encoding := '10000110010';
        BarcodeHelper_PTT.Insert();

        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := 'VT';
        BarcodeHelper_PTT.CharB := 'k';
        BarcodeHelper_PTT.CharC := '75';
        BarcodeHelper_PTT.Value := '75';
        BarcodeHelper_PTT.Encoding := '11000010010';
        BarcodeHelper_PTT.Insert();

        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := 'FF';
        BarcodeHelper_PTT.CharB := 'l';
        BarcodeHelper_PTT.CharC := '76';
        BarcodeHelper_PTT.Value := '76';
        BarcodeHelper_PTT.Encoding := '11001010000';
        BarcodeHelper_PTT.Insert();

        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := 'CR';
        BarcodeHelper_PTT.CharB := 'm';
        BarcodeHelper_PTT.CharC := '77';
        BarcodeHelper_PTT.Value := '77';
        BarcodeHelper_PTT.Encoding := '11110111010';
        BarcodeHelper_PTT.Insert();

        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := 'SO';
        BarcodeHelper_PTT.CharB := 'n';
        BarcodeHelper_PTT.CharC := '78';
        BarcodeHelper_PTT.Value := '78';
        BarcodeHelper_PTT.Encoding := '11000010100';
        BarcodeHelper_PTT.Insert();

        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := 'SI';
        BarcodeHelper_PTT.CharB := 'o';
        BarcodeHelper_PTT.CharC := '79';
        BarcodeHelper_PTT.Value := '79';
        BarcodeHelper_PTT.Encoding := '10001111010';
        BarcodeHelper_PTT.Insert();

        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := 'DLE';
        BarcodeHelper_PTT.CharB := 'p';
        BarcodeHelper_PTT.CharC := '80';
        BarcodeHelper_PTT.Value := '80';
        BarcodeHelper_PTT.Encoding := '10100111100';
        BarcodeHelper_PTT.Insert();

        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := 'DC1';
        BarcodeHelper_PTT.CharB := 'q';
        BarcodeHelper_PTT.CharC := '81';
        BarcodeHelper_PTT.Value := '81';
        BarcodeHelper_PTT.Encoding := '10010111100';
        BarcodeHelper_PTT.Insert();

        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := 'DC2';
        BarcodeHelper_PTT.CharB := 'r';
        BarcodeHelper_PTT.CharC := '82';
        BarcodeHelper_PTT.Value := '82';
        BarcodeHelper_PTT.Encoding := '10010011110';
        BarcodeHelper_PTT.Insert();

        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := 'DC3';
        BarcodeHelper_PTT.CharB := 's';
        BarcodeHelper_PTT.CharC := '83';
        BarcodeHelper_PTT.Value := '83';
        BarcodeHelper_PTT.Encoding := '10111100100';
        BarcodeHelper_PTT.Insert();

        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := 'DC4';
        BarcodeHelper_PTT.CharB := 't';
        BarcodeHelper_PTT.CharC := '84';
        BarcodeHelper_PTT.Value := '84';
        BarcodeHelper_PTT.Encoding := '10011110100';
        BarcodeHelper_PTT.Insert();

        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := 'NAK';
        BarcodeHelper_PTT.CharB := 'u';
        BarcodeHelper_PTT.CharC := '85';
        BarcodeHelper_PTT.Value := '85';
        BarcodeHelper_PTT.Encoding := '10011110010';
        BarcodeHelper_PTT.Insert();

        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := 'SYN';
        BarcodeHelper_PTT.CharB := 'v';
        BarcodeHelper_PTT.CharC := '86';
        BarcodeHelper_PTT.Value := '86';
        BarcodeHelper_PTT.Encoding := '11110100100';
        BarcodeHelper_PTT.Insert();

        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := 'ETB';
        BarcodeHelper_PTT.CharB := 'w';
        BarcodeHelper_PTT.CharC := '87';
        BarcodeHelper_PTT.Value := '87';
        BarcodeHelper_PTT.Encoding := '11110010100';
        BarcodeHelper_PTT.Insert();

        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := 'CAN';
        BarcodeHelper_PTT.CharB := 'x';
        BarcodeHelper_PTT.CharC := '88';
        BarcodeHelper_PTT.Value := '88';
        BarcodeHelper_PTT.Encoding := '11110010010';
        BarcodeHelper_PTT.Insert();

        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := 'EM';
        BarcodeHelper_PTT.CharB := 'y';
        BarcodeHelper_PTT.CharC := '89';
        BarcodeHelper_PTT.Value := '89';
        BarcodeHelper_PTT.Encoding := '11011011110';
        BarcodeHelper_PTT.Insert();

        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := 'SUB';
        BarcodeHelper_PTT.CharB := 'z';
        BarcodeHelper_PTT.CharC := '90';
        BarcodeHelper_PTT.Value := '90';
        BarcodeHelper_PTT.Encoding := '11011110110';
        BarcodeHelper_PTT.Insert();

        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := 'ESC';
        BarcodeHelper_PTT.CharB := '{';
        BarcodeHelper_PTT.CharC := '91';
        BarcodeHelper_PTT.Value := '91';
        BarcodeHelper_PTT.Encoding := '11110110110';
        BarcodeHelper_PTT.Insert();

        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := 'FS';
        BarcodeHelper_PTT.CharB := '|';
        BarcodeHelper_PTT.CharC := '92';
        BarcodeHelper_PTT.Value := '92';
        BarcodeHelper_PTT.Encoding := '10101111000';
        BarcodeHelper_PTT.Insert();

        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := 'GS';
        BarcodeHelper_PTT.CharB := '}';
        BarcodeHelper_PTT.CharC := '93';
        BarcodeHelper_PTT.Value := '93';
        BarcodeHelper_PTT.Encoding := '10100011110';
        BarcodeHelper_PTT.Insert();

        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := 'RS';
        BarcodeHelper_PTT.CharB := '~';
        BarcodeHelper_PTT.CharC := '94';
        BarcodeHelper_PTT.Value := '94';
        BarcodeHelper_PTT.Encoding := '10001011110';
        BarcodeHelper_PTT.Insert();

        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := 'US';
        BarcodeHelper_PTT.CharB := 'DEL';
        BarcodeHelper_PTT.CharC := '95';
        BarcodeHelper_PTT.Value := '95';
        BarcodeHelper_PTT.Encoding := '10111101000';
        BarcodeHelper_PTT.Insert();

        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := 'FNC3';
        BarcodeHelper_PTT.CharB := 'FNC3';
        BarcodeHelper_PTT.CharC := '96';
        BarcodeHelper_PTT.Value := '96';
        BarcodeHelper_PTT.Encoding := '10111100010';
        BarcodeHelper_PTT.Insert();

        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := 'FNC2';
        BarcodeHelper_PTT.CharB := 'FNC2';
        BarcodeHelper_PTT.CharC := '97';
        BarcodeHelper_PTT.Value := '97';
        BarcodeHelper_PTT.Encoding := '11110101000';
        BarcodeHelper_PTT.Insert();

        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := 'SHIFT';
        BarcodeHelper_PTT.CharB := 'SHIFT';
        BarcodeHelper_PTT.CharC := '98';
        BarcodeHelper_PTT.Value := '98';
        BarcodeHelper_PTT.Encoding := '11110100010';
        BarcodeHelper_PTT.Insert();

        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := 'CODEC';
        BarcodeHelper_PTT.CharB := 'CODEC';
        BarcodeHelper_PTT.CharC := '99';
        BarcodeHelper_PTT.Value := '99';
        BarcodeHelper_PTT.Encoding := '10111011110';
        BarcodeHelper_PTT.Insert();

        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := 'CODEB';
        BarcodeHelper_PTT.CharB := 'FNC4';
        BarcodeHelper_PTT.CharC := 'CODEB';
        BarcodeHelper_PTT.Value := '100';
        BarcodeHelper_PTT.Encoding := '10111101110';
        BarcodeHelper_PTT.Insert();

        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := 'FNC4';
        BarcodeHelper_PTT.CharB := 'CODEA';
        BarcodeHelper_PTT.CharC := 'CODEA';
        BarcodeHelper_PTT.Value := '101';
        BarcodeHelper_PTT.Encoding := '11101011110';
        BarcodeHelper_PTT.Insert();

        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := 'FNC1';
        BarcodeHelper_PTT.CharB := 'FNC1';
        BarcodeHelper_PTT.CharC := 'FNC1';
        BarcodeHelper_PTT.Value := '102';
        BarcodeHelper_PTT.Encoding := '11110101110';
        BarcodeHelper_PTT.Insert();

        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := 'STARTA';
        BarcodeHelper_PTT.CharB := 'STARTA';
        BarcodeHelper_PTT.CharC := 'STARTA';
        BarcodeHelper_PTT.Value := '103';
        BarcodeHelper_PTT.Encoding := '11010000100';
        BarcodeHelper_PTT.Insert();

        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := 'STARTB';
        BarcodeHelper_PTT.CharB := 'STARTB';
        BarcodeHelper_PTT.CharC := 'STARTB';
        BarcodeHelper_PTT.Value := '104';
        BarcodeHelper_PTT.Encoding := '11010010000';
        BarcodeHelper_PTT.Insert();

        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := 'STARTC';
        BarcodeHelper_PTT.CharB := 'STARTC';
        BarcodeHelper_PTT.CharC := 'STARTC';
        BarcodeHelper_PTT.Value := '105';
        BarcodeHelper_PTT.Encoding := '11010011100';
        BarcodeHelper_PTT.Insert();

        BarcodeHelper_PTT.Init();
        BarcodeHelper_PTT.CharA := 'STOP';
        BarcodeHelper_PTT.CharB := 'STOP';
        BarcodeHelper_PTT.CharC := 'STOP';
        BarcodeHelper_PTT.Value := '106';
        BarcodeHelper_PTT.Encoding := '11000111010';
        BarcodeHelper_PTT.Insert();
    end;

    local procedure InitEAN813(var Parity_P: array[10] of Text[6]; var Encoding_P: array[10, 3] of Text[7])
    begin
        // 1: odd parity | 0: even parity
        Parity_P[1] := '111111';
        Parity_P[2] := '110100';
        Parity_P[3] := '110010';
        Parity_P[4] := '110001';
        Parity_P[5] := '101100';
        Parity_P[6] := '100110';
        Parity_P[7] := '100011';
        Parity_P[8] := '101010';
        Parity_P[9] := '101001';
        Parity_P[10] := '100101';

        // left odd digit sum
        Encoding_P[1] [1] := '0001101';
        Encoding_P[2] [1] := '0011001';
        Encoding_P[3] [1] := '0010011';
        Encoding_P[4] [1] := '0111101';
        Encoding_P[5] [1] := '0100011';
        Encoding_P[6] [1] := '0110001';
        Encoding_P[7] [1] := '0101111';
        Encoding_P[8] [1] := '0111011';
        Encoding_P[9] [1] := '0110111';
        Encoding_P[10] [1] := '0001011';

        // left even digit sum
        Encoding_P[1] [2] := '0100111';
        Encoding_P[2] [2] := '0110011';
        Encoding_P[3] [2] := '0011011';
        Encoding_P[4] [2] := '0100001';
        Encoding_P[5] [2] := '0011101';
        Encoding_P[6] [2] := '0111001';
        Encoding_P[7] [2] := '0000101';
        Encoding_P[8] [2] := '0010001';
        Encoding_P[9] [2] := '0001001';
        Encoding_P[10] [2] := '0010111';

        // right even digit sum
        Encoding_P[1] [3] := '1110010';
        Encoding_P[2] [3] := '1100110';
        Encoding_P[3] [3] := '1101100';
        Encoding_P[4] [3] := '1000010';
        Encoding_P[5] [3] := '1011100';
        Encoding_P[6] [3] := '1001110';
        Encoding_P[7] [3] := '1010000';
        Encoding_P[8] [3] := '1000100';
        Encoding_P[9] [3] := '1001000';
        Encoding_P[10] [3] := '1110100';
    end;

    local procedure InitLabel(var Encoding_P: array[10, 12] of Text[7])
    begin
        // the label is always 7x12

        // 0
        Encoding_P[1] [1] := '0000000';
        Encoding_P[1] [2] := '0111110';
        Encoding_P[1] [3] := '0100010';
        Encoding_P[1] [4] := '0100010';
        Encoding_P[1] [5] := '0100010';
        Encoding_P[1] [6] := '0100010';
        Encoding_P[1] [7] := '0100010';
        Encoding_P[1] [8] := '0100010';
        Encoding_P[1] [9] := '0100010';
        Encoding_P[1] [10] := '0111110';
        Encoding_P[1] [11] := '0000000';
        Encoding_P[1] [12] := '0000000';

        // 1
        Encoding_P[2] [1] := '0000000';
        Encoding_P[2] [2] := '0111000';
        Encoding_P[2] [3] := '0001000';
        Encoding_P[2] [4] := '0001000';
        Encoding_P[2] [5] := '0001000';
        Encoding_P[2] [6] := '0001000';
        Encoding_P[2] [7] := '0001000';
        Encoding_P[2] [8] := '0001000';
        Encoding_P[2] [9] := '0001000';
        Encoding_P[2] [10] := '0111110';
        Encoding_P[2] [11] := '0000000';
        Encoding_P[2] [12] := '0000000';

        // 2
        Encoding_P[3] [1] := '0000000';
        Encoding_P[3] [2] := '0111110';
        Encoding_P[3] [3] := '0000010';
        Encoding_P[3] [4] := '0000010';
        Encoding_P[3] [5] := '0000010';
        Encoding_P[3] [6] := '0111110';
        Encoding_P[3] [7] := '0100000';
        Encoding_P[3] [8] := '0100000';
        Encoding_P[3] [9] := '0100000';
        Encoding_P[3] [10] := '0111110';
        Encoding_P[3] [11] := '0000000';
        Encoding_P[3] [12] := '0000000';

        // 3
        Encoding_P[4] [1] := '0000000';
        Encoding_P[4] [2] := '0111110';
        Encoding_P[4] [3] := '0000010';
        Encoding_P[4] [4] := '0000010';
        Encoding_P[4] [5] := '0000010';
        Encoding_P[4] [6] := '0111110';
        Encoding_P[4] [7] := '0000010';
        Encoding_P[4] [8] := '0000010';
        Encoding_P[4] [9] := '0000010';
        Encoding_P[4] [10] := '0111110';
        Encoding_P[4] [11] := '0000000';
        Encoding_P[4] [12] := '0000000';

        // 4
        Encoding_P[5] [1] := '0000000';
        Encoding_P[5] [2] := '0100010';
        Encoding_P[5] [3] := '0100010';
        Encoding_P[5] [4] := '0100010';
        Encoding_P[5] [5] := '0100010';
        Encoding_P[5] [6] := '0111110';
        Encoding_P[5] [7] := '0000010';
        Encoding_P[5] [8] := '0000010';
        Encoding_P[5] [9] := '0000010';
        Encoding_P[5] [10] := '0000010';
        Encoding_P[5] [11] := '0000000';
        Encoding_P[5] [12] := '0000000';

        // 5
        Encoding_P[6] [1] := '0000000';
        Encoding_P[6] [2] := '0111110';
        Encoding_P[6] [3] := '0100000';
        Encoding_P[6] [4] := '0100000';
        Encoding_P[6] [5] := '0100000';
        Encoding_P[6] [6] := '0111110';
        Encoding_P[6] [7] := '0000010';
        Encoding_P[6] [8] := '0000010';
        Encoding_P[6] [9] := '0000010';
        Encoding_P[6] [10] := '0111110';
        Encoding_P[6] [11] := '0000000';
        Encoding_P[6] [12] := '0000000';

        // 6
        Encoding_P[7] [1] := '0000000';
        Encoding_P[7] [2] := '0111110';
        Encoding_P[7] [3] := '0100000';
        Encoding_P[7] [4] := '0100000';
        Encoding_P[7] [5] := '0100000';
        Encoding_P[7] [6] := '0111110';
        Encoding_P[7] [7] := '0100010';
        Encoding_P[7] [8] := '0100010';
        Encoding_P[7] [9] := '0100010';
        Encoding_P[7] [10] := '0111110';
        Encoding_P[7] [11] := '0000000';
        Encoding_P[7] [12] := '0000000';

        // 7
        Encoding_P[8] [1] := '0000000';
        Encoding_P[8] [2] := '0111110';
        Encoding_P[8] [3] := '0100010';
        Encoding_P[8] [4] := '0100010';
        Encoding_P[8] [5] := '0100010';
        Encoding_P[8] [6] := '0000010';
        Encoding_P[8] [7] := '0000010';
        Encoding_P[8] [8] := '0000010';
        Encoding_P[8] [9] := '0000010';
        Encoding_P[8] [10] := '0000010';
        Encoding_P[8] [11] := '0000000';
        Encoding_P[8] [12] := '0000000';

        // 8
        Encoding_P[9] [1] := '0000000';
        Encoding_P[9] [2] := '0111110';
        Encoding_P[9] [3] := '0100010';
        Encoding_P[9] [4] := '0100010';
        Encoding_P[9] [5] := '0100010';
        Encoding_P[9] [6] := '0111110';
        Encoding_P[9] [7] := '0100010';
        Encoding_P[9] [8] := '0100010';
        Encoding_P[9] [9] := '0100010';
        Encoding_P[9] [10] := '0111110';
        Encoding_P[9] [11] := '0000000';
        Encoding_P[9] [12] := '0000000';

        // 9
        Encoding_P[10] [1] := '0000000';
        Encoding_P[10] [2] := '0111110';
        Encoding_P[10] [3] := '0100010';
        Encoding_P[10] [4] := '0100010';
        Encoding_P[10] [5] := '0100010';
        Encoding_P[10] [6] := '0111110';
        Encoding_P[10] [7] := '0000010';
        Encoding_P[10] [8] := '0000010';
        Encoding_P[10] [9] := '0000010';
        Encoding_P[10] [10] := '0111110';
        Encoding_P[10] [11] := '0000000';
        Encoding_P[10] [12] := '0000000';
    end;
}

