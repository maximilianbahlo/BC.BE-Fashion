/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5079429 "BET FN Caption Mgt Funcs"
{

    // Codeunit contains functions from COD42, COD343 (C/AL)

    trigger OnRun()
    begin
    end;

    /// <summary>
    /// Get shortcut/ global dimension as caption
    /// </summary>
    /// <param name="CaptionArea"></param>
    /// <param name="CaptionExpr"></param>
    /// <param name="Language"></param>
    /// <param name="Caption"></param>
    /// <param name="Resolved"></param>
    procedure CallDimCaptionClassTranslate(CaptionArea: Text; CaptionExpr: Text; Language: Integer; var Caption: Text; var Resolved: Boolean)
    begin
        if CaptionArea = '5079200' then begin
            Caption := DimCaptionClassTranslate(Language, CaptionExpr);
            Resolved := true;
        end;
    end;

    /// <summary>
    /// Get FN dimension description as caption
    /// </summary>
    /// <param name="CaptionArea"></param>
    /// <param name="CaptionExpr"></param>
    /// <param name="Language"></param>
    /// <param name="Caption"></param>
    /// <param name="Resolved"></param>
    procedure CallDimTranslate(CaptionArea: Text; CaptionExpr: Text; Language: Integer; var Caption: Text; var Resolved: Boolean)
    begin
        if CaptionArea = '12' then begin
            Caption := DimTranslate(CaptionExpr);
            Resolved := true;
        end;
    end;

    /// <summary>
    /// Get planning document caption
    /// </summary>
    /// <param name="CaptionArea"></param>
    /// <param name="CaptionExpr"></param>
    /// <param name="Language"></param>
    /// <param name="Caption"></param>
    /// <param name="Resolved"></param>
    procedure CallGetPlanningIndexAndTran(CaptionArea: Text; CaptionExpr: Text; Language: Integer; var Caption: Text; var Resolved: Boolean)
    begin
        // beterna CLI 16.05.19
        if CaptionArea = '13' then begin
            Caption := GetPlanningIndexAndTran(CaptionExpr);
            Resolved := true;
        end;
    end;

    /// <summary>
    /// Get sizes of size run as caption.
    /// </summary>
    /// <param name="CaptionArea"></param>
    /// <param name="CaptionExpr"></param>
    /// <param name="Language"></param>
    /// <param name="Caption"></param>
    /// <param name="Resolved"></param>
    procedure CallGetSizeAndTranslate(CaptionArea: Text; CaptionExpr: Text; Language: Integer; var Caption: Text; var Resolved: Boolean)
    begin
        if CaptionArea = '10' then begin
            Caption := GetSizeAndTranslate(CaptionExpr);
            Resolved := true;
        end;
    end;

    /// <summary>
    /// Get size as caption
    /// </summary>
    /// <param name="CaptionArea"></param>
    /// <param name="CaptionExpr"></param>
    /// <param name="Language"></param>
    /// <param name="Caption"></param>
    /// <param name="Resolved"></param>
    procedure CallSizeTranslate(CaptionArea: Text; CaptionExpr: Text; Language: Integer; var Caption: Text; var Resolved: Boolean)
    begin
        if CaptionArea = '11' then begin
            Caption := SizeTranslate_FN(CaptionExpr);
            Resolved := true;
        end;
    end;

    [Scope('OnPrem')]
    procedure FDimCodeCaption_FN(DimCode: Code[20]; DimFieldCaption: Text[1024]): Text[80]
    var
        Dim: Record "BET FN Fashion Dimensions";
    begin
        if Dim.Get(DimCode) then
            exit(Dim."Code Caption");
        exit(DimFieldCaption);
    end;

    [Scope('OnPrem')]
    procedure FDimDescription_FN(DimCode: Code[20]; DimFieldCaption: Text[1024]): Text[80]
    var
        Dim: Record "BET FN Fashion Dimensions";
    begin
        if Dim.Get(DimCode) then
            exit(Dim.Name);
        exit(DimFieldCaption);
    end;

    [Scope('OnPrem')]
    procedure FDimFilterCaption_FN(DimCode: Code[20]; DimFieldCaption: Text[1024]): Text[80]
    var
        Dim: Record "BET FN Fashion Dimensions";
    begin
        if Dim.Get(DimCode) then
            exit(Dim."Filter Caption");
        exit(DimFieldCaption);
    end;

    local procedure OnResolveCaptionClassGetPlanningIndexAndTran_FN(CaptionArea: Text; CaptionExpr: Text; Language: Integer; var Caption: Text; var Resolved: Boolean)
    begin
        if CaptionArea = '13' then begin
            Caption := GetPlanningIndexAndTran(CaptionExpr);
            Resolved := true;
        end;
    end;

    [Scope('OnPrem')]
    local procedure GetSizeAndTranslate(CaptionExpr_P: Text[80]): Text[30]
    var
        Size_LT: Record "BET FN Sizes Assigned";
        SizeRunType_L: Text[80];
        SizeFieldRef_L: Text[80];
        CommaPosition_L: Integer;
        k_L: Integer;
        i_L: Integer;
    begin
        CommaPosition_L := StrPos(CaptionExpr_P, ',');
        if (CommaPosition_L > 0) then begin
            SizeRunType_L := CopyStr(CaptionExpr_P, 1, CommaPosition_L - 1);
            SizeFieldRef_L := CopyStr(CaptionExpr_P, CommaPosition_L + 1);

            if Evaluate(k_L, SizeFieldRef_L) then begin
                Size_LT.SetCurrentKey("Size Run", Sequence);
                Size_LT.SetRange("Size Run", SizeRunType_L);
                Size_LT.Ascending(true);
                i_L := 0;
                if Size_LT.Find('-') then
                    repeat
                        i_L := i_L + 1;
                        if (k_L = i_L) then
                            exit(CopyStr(StrSubstNo('%1', Size_LT.Size), 1, 30));
                    until (i_L > 40) or (k_L = i_L) or (Size_LT.Next() = 0);
            end;
        end;
        exit('');
    end;

    [Scope('OnPrem')]
    local procedure SizeTranslate_FN(CaptionExpr_P: Text[80]): Text[30]
    var
        SizeRunType_L: Text[80];
        SizeFieldRef_L: Text[80];
        SizeText_L: Text[80];
        CommaPosition_L: Integer;
    begin
        CommaPosition_L := StrPos(CaptionExpr_P, ',');
        if (CommaPosition_L > 0) then begin
            SizeRunType_L := CopyStr(CaptionExpr_P, 1, CommaPosition_L - 1);
            SizeFieldRef_L := CopyStr(CaptionExpr_P, CommaPosition_L + 1);
            CommaPosition_L := StrPos(SizeFieldRef_L, ',');
            if (CommaPosition_L > 0) then begin
                SizeText_L := CopyStr(SizeFieldRef_L, CommaPosition_L + 1);
                SizeFieldRef_L := CopyStr(SizeFieldRef_L, 1, CommaPosition_L - 1);
            end else
                SizeText_L := '';
            exit(CopyStr(StrSubstNo('%1', SizeText_L), 1, 30))
        end;
        exit('');
    end;

    [Scope('OnPrem')]
    local procedure DimTranslate(CaptionExpr_P: Text[80]): Text[30]
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
        DimFieldRef_L: Text[80];
        DimText_L: Text[80];
        CommaPosition_L: Integer;
    begin
        CommaPosition_L := StrPos(CaptionExpr_P, ',');
        if (CommaPosition_L > 0) then begin
            DimText_L := CopyStr(CaptionExpr_P, 1, CommaPosition_L - 1);
            DimFieldRef_L := CopyStr(CaptionExpr_P, CommaPosition_L + 1);
            CommaPosition_L := StrPos(DimFieldRef_L, ',');
            if (CommaPosition_L > 0) then
                DimFieldRef_L := CopyStr(DimFieldRef_L, 1, CommaPosition_L - 1);

            if not FashionSetup_LT.Get() then
                exit('');

            case DimFieldRef_L of
                // Code Caption
                '1':
                    begin
                        case DimText_L of
                            '1':
                                exit(
                                    FDimCodeCaption_FN(
                                    FashionSetup_LT.FDim1,
                                    FashionSetup_LT.FieldCaption(FDim1)));
                            '2':
                                exit(
                                    FDimCodeCaption_FN(
                                    FashionSetup_LT.FDim2,
                                    FashionSetup_LT.FieldCaption(FDim2)));
                            '3':
                                exit(
                                    FDimCodeCaption_FN(
                                    FashionSetup_LT.FDim3,
                                    FashionSetup_LT.FieldCaption(FDim3)));
                            '4':
                                exit(
                                    FDimCodeCaption_FN(
                                    FashionSetup_LT.FDim4,
                                    FashionSetup_LT.FieldCaption(FDim4)));
                            '5':
                                exit(
                                    FDimCodeCaption_FN(
                                    FashionSetup_LT.FDim5,
                                    FashionSetup_LT.FieldCaption(FDim5)));
                            '6':
                                exit(
                                    FDimCodeCaption_FN(
                                    FashionSetup_LT.FDim6,
                                    FashionSetup_LT.FieldCaption(FDim6)));
                            '7':
                                exit(
                                    FDimCodeCaption_FN(
                                    FashionSetup_LT.FDim7,
                                    FashionSetup_LT.FieldCaption(FDim7)));
                            '8':
                                exit(
                                    FDimCodeCaption_FN(
                                    FashionSetup_LT.FDim8,
                                    FashionSetup_LT.FieldCaption(FDim8)));
                            '9':
                                exit(
                                    FDimCodeCaption_FN(
                                    FashionSetup_LT.FDim9,
                                    FashionSetup_LT.FieldCaption(FDim9)));
                            '10':
                                exit(
                                    FDimCodeCaption_FN(
                                    FashionSetup_LT.FDim10,
                                    FashionSetup_LT.FieldCaption(FDim10)));
                        end;
                    end;
                // Filter Caption
                '4':
                    begin
                        case DimText_L of
                            '1':
                                exit(
                                    FDimFilterCaption_FN(
                                    FashionSetup_LT.FDim1,
                                    FashionSetup_LT.FieldCaption(FDim1)));
                            '2':
                                exit(
                                    FDimFilterCaption_FN(
                                    FashionSetup_LT.FDim2,
                                    FashionSetup_LT.FieldCaption(FDim2)));
                            '3':
                                exit(
                                    FDimFilterCaption_FN(
                                    FashionSetup_LT.FDim3,
                                    FashionSetup_LT.FieldCaption(FDim3)));
                            '4':
                                exit(
                                    FDimFilterCaption_FN(
                                    FashionSetup_LT.FDim4,
                                    FashionSetup_LT.FieldCaption(FDim4)));
                            '5':
                                exit(
                                    FDimFilterCaption_FN(
                                    FashionSetup_LT.FDim5,
                                    FashionSetup_LT.FieldCaption(FDim5)));
                            '6':
                                exit(
                                    FDimFilterCaption_FN(
                                    FashionSetup_LT.FDim6,
                                    FashionSetup_LT.FieldCaption(FDim6)));
                            '7':
                                exit(
                                    FDimFilterCaption_FN(
                                    FashionSetup_LT.FDim7,
                                    FashionSetup_LT.FieldCaption(FDim7)));
                            '8':
                                exit(
                                    FDimFilterCaption_FN(
                                    FashionSetup_LT.FDim8,
                                    FashionSetup_LT.FieldCaption(FDim8)));
                            '9':
                                exit(
                                    FDimFilterCaption_FN(
                                    FashionSetup_LT.FDim9,
                                    FashionSetup_LT.FieldCaption(FDim9)));
                            '10':
                                exit(
                                    FDimFilterCaption_FN(
                                    FashionSetup_LT.FDim10,
                                    FashionSetup_LT.FieldCaption(FDim10)));
                        end;
                    end;
                // Description
                '9':
                    begin
                        case DimText_L of
                            '1':
                                exit(
                                    FDimDescription_FN(
                                    FashionSetup_LT.FDim1,
                                    FashionSetup_LT.FieldCaption(FDim1)));
                            '2':
                                exit(
                                    FDimDescription_FN(
                                    FashionSetup_LT.FDim2,
                                    FashionSetup_LT.FieldCaption(FDim2)));
                            '3':
                                exit(
                                    FDimDescription_FN(
                                    FashionSetup_LT.FDim3,
                                    FashionSetup_LT.FieldCaption(FDim3)));
                            '4':
                                exit(
                                    FDimDescription_FN(
                                    FashionSetup_LT.FDim4,
                                    FashionSetup_LT.FieldCaption(FDim4)));
                            '5':
                                exit(
                                    FDimDescription_FN(
                                    FashionSetup_LT.FDim5,
                                    FashionSetup_LT.FieldCaption(FDim5)));
                            '6':
                                exit(
                                    FDimDescription_FN(
                                    FashionSetup_LT.FDim6,
                                    FashionSetup_LT.FieldCaption(FDim6)));
                            '7':
                                exit(
                                    FDimDescription_FN(
                                    FashionSetup_LT.FDim7,
                                    FashionSetup_LT.FieldCaption(FDim7)));
                            '8':
                                exit(
                                    FDimDescription_FN(
                                    FashionSetup_LT.FDim8,
                                    FashionSetup_LT.FieldCaption(FDim8)));
                            '9':
                                exit(
                                    FDimDescription_FN(
                                    FashionSetup_LT.FDim9,
                                    FashionSetup_LT.FieldCaption(FDim9)));
                            '10':
                                exit(
                                    FDimDescription_FN(
                                    FashionSetup_LT.FDim10,
                                    FashionSetup_LT.FieldCaption(FDim10)));
                        end;
                    end;
            end;

            exit(CopyStr(StrSubstNo('%1', DimText_L), 1, 30))
        end;
        exit('');
    end;

    [Scope('OnPrem')]
    local procedure GetPlanningIndexAndTran(CaptionExpr_P: Text[80]): Text[30]
    var
        PlanningDocumentLevel_LT: Record "BET FN Planning Document Level";
        RR_L: RecordRef;
        FR_L: FieldRef;
        PlanningDocumentNo_L: Code[20];
        PlanningDocumentLevelvert_L: Text[30];
        FieldCaptionText_L: array[3] of Text[50];
        Filtertext_L: Text[1024];
        PlanningDocumentIndexNo_L: Integer;
        CommaPosition_L: Integer;
    begin
        CommaPosition_L := StrPos(CaptionExpr_P, ',');
        if (CommaPosition_L > 0) then begin
            PlanningDocumentNo_L := CopyStr(CaptionExpr_P, 1, CommaPosition_L - 1);

            CaptionExpr_P := CopyStr(CaptionExpr_P, CommaPosition_L + 1, StrLen(CaptionExpr_P) - CommaPosition_L);
            CommaPosition_L := StrPos(CaptionExpr_P, ',');
            if (CommaPosition_L > 0) then begin

                PlanningDocumentLevelvert_L := CopyStr(CaptionExpr_P, 1, CommaPosition_L - 1);
                CaptionExpr_P := CopyStr(CaptionExpr_P, CommaPosition_L + 1, StrLen(CaptionExpr_P) - CommaPosition_L);

                if (StrLen(CaptionExpr_P) <> 0) and
                   (Evaluate(PlanningDocumentIndexNo_L, CaptionExpr_P)) then begin
                    PlanningDocumentLevel_LT.Reset();
                    FieldCaptionText_L[1] := PlanningDocumentLevel_LT.FieldCaption("Planning Document No.");
                    FieldCaptionText_L[2] := PlanningDocumentLevel_LT.FieldCaption("Planning Document Level Index");
                    Filtertext_L := 'WHERE(' + FieldCaptionText_L[1] + '=CONST(' + PlanningDocumentNo_L + '),' +
                                             FieldCaptionText_L[2] + '=CONST(' + PlanningDocumentLevelvert_L + '))';
                    RR_L.Open(Database::"BET FN Planning Document Level");
                    RR_L.SetView(Filtertext_L);
                    if RR_L.FindFirst() then
                        FR_L := RR_L.Field(1001 + PlanningDocumentIndexNo_L * 10)
                    else
                        Clear(FR_L);
                    RR_L.Close();
                    exit(Format(FR_L.Value()))
                end;
            end;
        end;
        exit('');
    end;

    [Scope('OnPrem')]
    local procedure DimCaptionClassTranslate(Language: Integer; CaptionExpr: Text): Text
    var
        GeneralLedgerSetup_LT: Record "General Ledger Setup";
        DimCaptionType: Text[80];
        DimCaptionRef: Text[80];
        DimOptionalParam1: Text[80];
        DimOptionalParam2: Text[80];
        CommaPosition: Integer;
    begin
        // DIMCAPTIONTYPE
        // <DataType>   := [SubString]
        // <Length>     <= 10
        // <DataValue>  := 1..6
        // 1 to retrieve Code Caption of Global Dimension
        // 2 to retrieve Code Caption of Shortcut Dimension
        // 3 to retrieve Filter Caption of Global Dimension
        // 4 to retrieve Filter Caption of Shortcut Dimension
        // 5 to retrieve Code Caption of any kind of Dimensions
        // 6 to retrieve Filter Caption of any kind of Dimensions

        // DIMCAPTIONREF
        // <DataType>   := [SubString]
        // <Length>     <= 10
        // <DataValue>  :=
        // IF (<DIMCAPTIONTYPE> = 1) 1..2,<DIMOPTIONALPARAM1>,<DIMOPTIONALPARAM2>
        // IF (<DIMCAPTIONTYPE> = 2) 1..8,<DIMOPTIONALPARAM1>,<DIMOPTIONALPARAM2>
        // IF (<DIMCAPTIONTYPE> = 3) 1..2,<DIMOPTIONALPARAM1>,<DIMOPTIONALPARAM2>
        // IF (<DIMCAPTIONTYPE> = 4) 1..8,<DIMOPTIONALPARAM1>,<DIMOPTIONALPARAM2>
        // IF (<DIMCAPTIONTYPE> = 5) [Table]Dimension.[Field]Code,<DIMOPTIONALPARAM1>,<DIMOPTIONALPARAM2>
        // IF (<DIMCAPTIONTYPE> = 6) [Table]Dimension.[Field]Code,<DIMOPTIONALPARAM1>,<DIMOPTIONALPARAM2>

        // DIMOPTIONALPARAM1
        // <DataType>   := [SubString]
        // <Length>     <= 30
        // <DataValue>  := [String]
        // a string added before the dimension name

        // DIMOPTIONALPARAM2
        // <DataType>   := [SubString]
        // <Length>     <= 30
        // <DataValue>  := [String]
        // a string added after the dimension name

        if not GeneralLedgerSetup_LT.Get() then
            exit('');

        CommaPosition := StrPos(CaptionExpr, ',');
        if CommaPosition > 0 then begin
            DimCaptionType := CopyStr(CaptionExpr, 1, CommaPosition - 1);
            DimCaptionRef := CopyStr(CaptionExpr, CommaPosition + 1);
            CommaPosition := StrPos(DimCaptionRef, ',');
            if CommaPosition > 0 then begin
                DimOptionalParam1 := CopyStr(DimCaptionRef, CommaPosition + 1);
                DimCaptionRef := CopyStr(DimCaptionRef, 1, CommaPosition - 1);
                CommaPosition := StrPos(DimOptionalParam1, ',');
                if CommaPosition > 0 then begin
                    DimOptionalParam2 := CopyStr(DimOptionalParam1, CommaPosition + 1);
                    DimOptionalParam1 := CopyStr(DimOptionalParam1, 1, CommaPosition - 1);
                end else
                    DimOptionalParam2 := '';
                DimOptionalParam1 := GetLocalisation_FN(DimOptionalParam1);
            end else begin
                DimOptionalParam1 := '';
                DimOptionalParam2 := '';
            end;
            case DimCaptionType of
                '1':  // Code Caption - Global Dimension using No. as Reference
                    case DimCaptionRef of
                        '1':
                            exit(
                              CodeCaption(
                                Language, DimOptionalParam1, DimOptionalParam2,
                                GeneralLedgerSetup_LT."Global Dimension 1 Code",
                                GeneralLedgerSetup_LT.FieldCaption("Global Dimension 1 Code")));
                        '2':
                            exit(
                              CodeCaption(
                                Language, DimOptionalParam1, DimOptionalParam2,
                                GeneralLedgerSetup_LT."Global Dimension 2 Code",
                                GeneralLedgerSetup_LT.FieldCaption("Global Dimension 2 Code")));
                    end;
                '2':  // Code Caption - Shortcut Dimension using No. as Reference
                    case DimCaptionRef of
                        '1':
                            exit(
                              CodeCaption(
                                Language, DimOptionalParam1, DimOptionalParam2,
                                GeneralLedgerSetup_LT."Shortcut Dimension 1 Code",
                                GeneralLedgerSetup_LT.FieldCaption("Shortcut Dimension 1 Code")));
                        '2':
                            exit(
                              CodeCaption(
                                Language, DimOptionalParam1, DimOptionalParam2,
                                GeneralLedgerSetup_LT."Shortcut Dimension 2 Code",
                                GeneralLedgerSetup_LT.FieldCaption("Shortcut Dimension 2 Code")));
                    end;
            end;
        end;
        exit('');
    end;

    local procedure CodeCaption(Language: Integer; DimOptionalParam1: Text; DimOptionalParam2: Text; DimCode: Code[20]; DimFieldCaption: Text[1024]): Text
    var
        Dim: Record Dimension;
    begin
        if Dim.Get(DimCode) then
            exit(DimOptionalParam1 + Dim.GetMLCodeCaption(Language) + DimOptionalParam2);
        exit(
          DimOptionalParam1 +
          DimFieldCaption +
          DimOptionalParam2);
    end;

    local procedure FilterCaption(Language: Integer; DimOptionalParam1: Text; DimOptionalParam2: Text; DimCode: Code[20]; DimFieldCaption: Text[1024]): Text
    var
        Dim: Record Dimension;
    begin
        if Dim.Get(DimCode) then
            exit(DimOptionalParam1 + Dim.GetMLFilterCaption(Language) + DimOptionalParam2);
        exit(
          DimOptionalParam1 +
          DimFieldCaption +
          DimOptionalParam2);
    end;

    local procedure GetLocalisation_FN(DimOptionalParam_P: Text): Text
    var
        NewTxt: Label 'New ';
        TransitTxt: Label 'Transit ';
    begin
        case DimOptionalParam_P of
            'New':
                begin
                    DimOptionalParam_P := NewTxt;
                end;
            'Transit':
                begin
                    DimOptionalParam_P := TransitTxt;
                end;
        end;

        exit(DimOptionalParam_P);
    end;
}

