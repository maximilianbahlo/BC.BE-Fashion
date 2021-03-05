/// <summary>
/// [helper]
/// Modules: 
/// </summary>
codeunit 5232540 "BET FN Dialog Mgt"
{
    // BEDAV AxS 07.11.11 - Multiline Dialog
    // ML AxS 19.11.12 - Fkt. UpdateDialogToIndexValue
    // BEDAV SF 22.04.15 new fkt. OpenQueryDialog,UpdateQueryDialog,UpdateQueryDialogAsDonut


    trigger OnRun()
    begin
    end;

    var
        Window_G: Dialog;
        Index_G: Integer;
        Count_G: Integer;
        PeriodCount_G: Integer;
        IndexArray_G: array[5] of Integer;
        CountArray_G: array[5] of Integer;
        PeriodCountArray_G: array[5] of Integer;
        MultiLineDialog_G: Boolean;
        LastUpdate_G: DateTime;
        Donut_G: Option "-","\","|","/";

    [Scope('OnPrem')]
    procedure OpenDialog(Count_P: Integer; Text_P: Text[100])
    begin
        Count_G := Count_P;
        if not GuiAllowed() or (Count_G = 0) then
            exit;

        PeriodCount_G := Count_G div 100;
        if PeriodCount_G = 0 then
            PeriodCount_G := 1;

        Window_G.Open(Text_P + ' ' + '@1@@@@@@@@@@@@@@@@@@@@');
    end;

    [Scope('OnPrem')]
    procedure UpdateDialog(Period_P: Integer)
    begin
        if not GuiAllowed() or (Count_G = 0) then
            exit;

        Index_G := Index_G + 1;

        if Period_P <> 0 then begin
            if Index_G mod Period_P = 0 then
                Window_G.Update(1, Round(Index_G / Count_G * 10000, 1));
        end else begin
            if Index_G mod PeriodCount_G = 0 then
                Window_G.Update(1, Round(Index_G / Count_G * 10000, 1));
        end;
    end;

    [Scope('OnPrem')]
    procedure UpdateDialogToIndexValue(NewIndexValue_P: Integer)
    begin
        //ML AxS 19.11.12
        if not GuiAllowed() or (Count_G = 0) then
            exit;

        Index_G := NewIndexValue_P;
        Window_G.Update(1, Round(Index_G / Count_G * 10000, 1));
    end;

    [Scope('OnPrem')]
    procedure CloseDialog()
    begin
        if not GuiAllowed() or ((Count_G = 0) and not MultiLineDialog_G) then //BEDAV AxS 07.11.11 MultiLineDialog_G
            exit;

        Window_G.Close();
    end;

    [Scope('OnPrem')]
    procedure OpenDialogMultiLine(NoOfLines_P: Integer; TextArray_P: array[5] of Text[100]; CaptionText_P: Text[100])
    var
        DialogText_L: Text[1024];
        Index_L: Integer;
        MaxTextLength_L: Integer;
        PlaceHolderText_L: Text[100];
    begin
        //BEDAV AxS 07.11.11
        if not GuiAllowed() then
            exit;

        MultiLineDialog_G := true;

        Clear(DialogText_L);

        if CaptionText_P <> '' then
            DialogText_L := CaptionText_P + '\';

        for Index_L := 1 to NoOfLines_P do begin
            if MaxTextLength_L < StrLen(TextArray_P[Index_L]) then
                MaxTextLength_L := StrLen(TextArray_P[Index_L]);
        end;
        Clear(PlaceHolderText_L);

        for Index_L := 1 to NoOfLines_P do begin
            if MaxTextLength_L > 0 then begin
                if MaxTextLength_L > 3 then begin
                    PlaceHolderText_L := PadStr('#' + Format(Index_L + 5) + '#', MaxTextLength_L, '#') + ' ';
                end else begin
                    PlaceHolderText_L := '#' + Format(Index_L + 5) + '# ';
                end;
            end;
            DialogText_L := DialogText_L + PlaceHolderText_L + '@' + Format(Index_L) + '@@@@@@@@@@@@@@@@@@@@\';
        end;

        Window_G.Open(DialogText_L);
        for Index_L := 1 to NoOfLines_P do begin
            Window_G.Update(Index_L + 5, TextArray_P[Index_L]);
        end;
    end;

    [Scope('OnPrem')]
    procedure UpdateDialogMultiLine(NoOfLine_P: Integer; Period_P: Integer)
    begin
        //BEDAV AxS 07.11.11
        if not GuiAllowed() or (CountArray_G[NoOfLine_P] = 0) then
            exit;

        IndexArray_G[NoOfLine_P] := IndexArray_G[NoOfLine_P] + 1;

        if Period_P <> 0 then begin
            if IndexArray_G[NoOfLine_P] mod Period_P = 0 then
                Window_G.Update(NoOfLine_P, Round(IndexArray_G[NoOfLine_P] / CountArray_G[NoOfLine_P] * 10000, 1))
        end else begin
            if IndexArray_G[NoOfLine_P] mod PeriodCountArray_G[NoOfLine_P] = 0 then
                Window_G.Update(NoOfLine_P, Round(IndexArray_G[NoOfLine_P] / CountArray_G[NoOfLine_P] * 10000, 1));
        end;
    end;

    [Scope('OnPrem')]
    procedure SetCountArray(NoOfLines_P: Integer; CountArray_P: array[5] of Integer)
    var
        Index_L: Integer;
    begin
        //BEDAV AxS 07.11.11
        if not GuiAllowed() then
            exit;

        CopyArray(CountArray_G, CountArray_P, 1);

        for Index_L := 1 to NoOfLines_P do begin
            PeriodCountArray_G[Index_L] := CountArray_G[Index_L] div 100;
            if PeriodCountArray_G[Index_L] = 0 then
                PeriodCountArray_G[Index_L] := 1;
        end;
    end;

    [Scope('OnPrem')]
    procedure UpdateCountArray(NoOfLine_P: Integer; Count_P: Integer; UpdateDialog_P: Boolean)
    begin
        //BEDAV AxS 07.11.11
        if not GuiAllowed() then
            exit;

        CountArray_G[NoOfLine_P] := Count_P;
        IndexArray_G[NoOfLine_P] := 0;
        PeriodCountArray_G[NoOfLine_P] := Count_P div 100;
        if PeriodCountArray_G[NoOfLine_P] = 0 then
            PeriodCountArray_G[NoOfLine_P] := 1;

        if UpdateDialog_P then
            Window_G.Update(NoOfLine_P, 0);
    end;

    [Scope('OnPrem')]
    procedure OpenQueryDialog(Text_P: Text[100])
    begin
        //BEDAV SF 22.04.15
        // Dialog für eine Query..
        if not GuiAllowed() then
            exit;

        Window_G.Open(Text_P + ' #1#');
        LastUpdate_G := CurrentDateTime();

        Clear(Donut_G);
    end;

    [Scope('OnPrem')]
    procedure UpdateQueryDialog(Period_P: Integer; UpdateText_P: Text)
    begin
        //BEDAV SF 22.04.15
        // Period gibt die Anzahl in Millisekunden an
        if not GuiAllowed() then
            exit;

        if Period_P <> 0 then begin
            if CurrentDateTime() - LastUpdate_G < Period_P then
                exit;
        end;

        Window_G.Update(1, UpdateText_P);
        LastUpdate_G := CurrentDateTime();
    end;

    [Scope('OnPrem')]
    procedure UpdateQueryDialogAsDonut(PeriodInMilliSeconds_P: Integer)
    begin
        //BEDAV SF 22.04.15
        // Period gibt die Anzahl in Millisekunden an
        if not GuiAllowed() then
            exit;

        if PeriodInMilliSeconds_P <> 0 then begin
            if CurrentDateTime() - LastUpdate_G < PeriodInMilliSeconds_P then
                exit;
        end;

        if Donut_G < 3 then
            Donut_G := Donut_G + 1
        else
            Donut_G := 0;


        Window_G.Update(1, Donut_G);
        LastUpdate_G := CurrentDateTime();
    end;

    [Scope('OnPrem')]
    procedure CloseQueryDialog()
    begin
        CloseDialog();
    end;
}

