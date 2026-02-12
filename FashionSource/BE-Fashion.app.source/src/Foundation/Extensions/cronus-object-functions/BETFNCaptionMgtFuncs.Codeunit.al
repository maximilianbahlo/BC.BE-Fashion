/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5079429 "BET FN Caption Mgt Funcs"
{
    Access = Public;
    Permissions = tabledata "BET FN Fashion Dimensions" = r,
                      tabledata "BET FN Fashion Setup" = r,
                      tabledata "BET FN Planning Document Level" = r,
                      tabledata "BET FN Sizes Assigned" = r,
                      tabledata "General Ledger Setup" = r,
                      tabledata Dimension = r;

    var
        BETFNSizeCaptionLbl: Label 'BETFNSize,', Locked = true;

    procedure GetCaptionFromCaptionArea(CaptionArea: Text; CaptionExpr: Text; Language: Integer; var Caption: Text; var Resolved: Boolean)
    begin
        case CaptionArea of
            '10':
                Caption := GetSizeAndTranslate(CaptionExpr);
            '11':
                Caption := SizeTranslate_FN(CaptionExpr);
            '12':
                Caption := DimTranslate(CaptionExpr);
            '13':
                Caption := GetPlanningIndexAndTran(CaptionExpr);
            '5079200':
                Caption := DimCaptionClassTranslate(Language, CaptionExpr);
            'BETFNSize':
                Caption := GetSizeCaption(CaptionExpr);
        end;

        if CaptionArea in ['10', '11', '12', '13', '5079200', 'BETFNSize'] then
            Resolved := true;
    end;

    /// <summary>
    /// Get shortcut/ global dimension as caption
    /// </summary>
    /// <param name="CaptionArea"></param>
    /// <param name="CaptionExpr"></param>
    /// <param name="Language"></param>
    /// <param name="Caption"></param>
    /// <param name="Resolved"></param>
    [Obsolete('#35167 Pending removal - Grouped in Fct. GetCaptionFromCaptionArea()', '25.1')]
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
    [Obsolete('#35167 Pending removal - Grouped in Fct. GetCaptionFromCaptionArea()', '25.1')]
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
    [Obsolete('#35167 Pending removal - Grouped in Fct. GetCaptionFromCaptionArea()', '25.1')]
    procedure CallGetPlanningIndexAndTran(CaptionArea: Text; CaptionExpr: Text; Language: Integer; var Caption: Text; var Resolved: Boolean)
    begin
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
    [Obsolete('#35167 Pending removal - Grouped in Fct. GetCaptionFromCaptionArea()', '25.1')]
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
    [Obsolete('#35167 Pending removal - Grouped in Fct. GetCaptionFromCaptionArea()', '25.1')]
    procedure CallSizeTranslate(CaptionArea: Text; CaptionExpr: Text; Language: Integer; var Caption: Text; var Resolved: Boolean)
    begin
        if CaptionArea = '11' then begin
            Caption := SizeTranslate_FN(CaptionExpr);
            Resolved := true;
        end;
    end;

    /// <summary>
    /// FDimCodeCaption_FN.
    /// </summary>
    /// <param name="DimCode">Code[20].</param>
    /// <param name="DimFieldCaption">Text[1024].</param>
    /// <returns>Return value of type Text[80].</returns>
    procedure FDimCodeCaption_FN(DimCode: Code[20]; DimFieldCaption: Text[1024]): Text[80]
    var
        Dim: Record "BET FN Fashion Dimensions";
    begin
        if Dim.Get(DimCode) then
            exit(Dim."Code Caption");
        exit(CopyStr(DimFieldCaption, 1, 80));
    end;

    /// <summary>
    /// FDimDescription_FN.
    /// </summary>
    /// <param name="DimCode">Code[20].</param>
    /// <param name="DimFieldCaption">Text[1024].</param>
    /// <returns>Return value of type Text[80].</returns>
    procedure FDimDescription_FN(DimCode: Code[20]; DimFieldCaption: Text[1024]): Text[80]
    var
        Dim: Record "BET FN Fashion Dimensions";
    begin
        if Dim.Get(DimCode) then
            exit(Dim.Name);
        exit(CopyStr(DimFieldCaption, 1, 80));
    end;

    /// <summary>
    /// FDimFilterCaption_FN.
    /// </summary>
    /// <param name="DimCode">Code[20].</param>
    /// <param name="DimFieldCaption">Text[1024].</param>
    /// <returns>Return value of type Text[80].</returns>
    procedure FDimFilterCaption_FN(DimCode: Code[20]; DimFieldCaption: Text[1024]): Text[80]
    var
        Dim: Record "BET FN Fashion Dimensions";
    begin
        if Dim.Get(DimCode) then
            exit(Dim."Filter Caption");
        exit(CopyStr(DimFieldCaption, 1, 80));
    end;

    local procedure GetSizeAndTranslate(CaptionExpr_P: Text): Text[30]
    var
        Size_LT: Record "BET FN Sizes Assigned";
        CommaPosition_L: Integer;
        i_L: Integer;
        k_L: Integer;
        SizeFieldRef_L: Text[80];
        SizeRunType_L: Text[80];
    begin
        CommaPosition_L := StrPos(CaptionExpr_P, ',');
        if (CommaPosition_L > 0) then begin
            SizeRunType_L := CopyStr(CopyStr(CaptionExpr_P, 1, CommaPosition_L - 1), 1, MaxStrLen(SizeRunType_L));
            SizeFieldRef_L := CopyStr(CopyStr(CaptionExpr_P, CommaPosition_L + 1), 1, MaxStrLen(SizeFieldRef_L));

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

    local procedure SizeTranslate_FN(CaptionExpr_P: Text): Text[30]
    var
        CommaPosition_L: Integer;
        SizeFieldRef_L: Text[80];
        SizeRunType_L: Text[80];
        SizeText_L: Text[80];
    begin
        CommaPosition_L := StrPos(CaptionExpr_P, ',');
        if (CommaPosition_L > 0) then begin
            SizeRunType_L := CopyStr(CopyStr(CaptionExpr_P, 1, CommaPosition_L - 1), 1, MaxStrLen(SizeRunType_L));
            SizeFieldRef_L := CopyStr(CopyStr(CaptionExpr_P, CommaPosition_L + 1), 1, MaxStrLen(SizeFieldRef_L));
            CommaPosition_L := StrPos(SizeFieldRef_L, ',');
            if (CommaPosition_L > 0) then begin
                SizeText_L := CopyStr(CopyStr(SizeFieldRef_L, CommaPosition_L + 1), 1, MaxStrLen(SizeText_L));
                SizeFieldRef_L := CopyStr(CopyStr(SizeFieldRef_L, 1, CommaPosition_L - 1), 1, MaxStrLen(SizeFieldRef_L));
            end else
                SizeText_L := '';
            exit(CopyStr(StrSubstNo('%1', SizeText_L), 1, 30))
        end;
        exit('');
    end;

    local procedure DimTranslate(CaptionExpr_P: Text): Text[80]
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
        CommaPosition_L: Integer;
        DimFieldRef_L: Text[80];
        DimText_L: Text[80];
    begin
        CommaPosition_L := StrPos(CaptionExpr_P, ',');
        if (CommaPosition_L > 0) then begin
            DimText_L := CopyStr(CopyStr(CaptionExpr_P, 1, CommaPosition_L - 1), 1, MaxStrLen(DimText_L));
            DimFieldRef_L := CopyStr(CopyStr(CaptionExpr_P, CommaPosition_L + 1), 1, MaxStrLen(DimFieldRef_L));
            CommaPosition_L := StrPos(DimFieldRef_L, ',');
            if (CommaPosition_L > 0) then
                DimFieldRef_L := CopyStr(CopyStr(DimFieldRef_L, 1, CommaPosition_L - 1), 1, MaxStrLen(DimFieldRef_L));

            if not FashionSetup_LT.Get() then
                exit('');

            case DimFieldRef_L of
                // Code Caption
                '1':
                    case DimText_L of
                        '1':
                            exit(
                                FDimCodeCaption_FN(
                                FashionSetup_LT.FDim1,
                                CopyStr(FashionSetup_LT.FieldCaption(FDim1), 1, 1024)));
                        '2':
                            exit(
                                FDimCodeCaption_FN(
                                FashionSetup_LT.FDim2,
                                CopyStr(FashionSetup_LT.FieldCaption(FDim2), 1, 1024)));
                        '3':
                            exit(
                                FDimCodeCaption_FN(
                                FashionSetup_LT.FDim3,
                                CopyStr(FashionSetup_LT.FieldCaption(FDim3), 1, 1024)));
                        '4':
                            exit(
                                FDimCodeCaption_FN(
                                FashionSetup_LT.FDim4,
                                CopyStr(FashionSetup_LT.FieldCaption(FDim4), 1, 1024)));
                        '5':
                            exit(
                                FDimCodeCaption_FN(
                                FashionSetup_LT.FDim5,
                                CopyStr(FashionSetup_LT.FieldCaption(FDim5), 1, 1024)));
                        '6':
                            exit(
                                FDimCodeCaption_FN(
                                FashionSetup_LT.FDim6,
                                CopyStr(FashionSetup_LT.FieldCaption(FDim6), 1, 1024)));
                        '7':
                            exit(
                                FDimCodeCaption_FN(
                                FashionSetup_LT.FDim7,
                                CopyStr(FashionSetup_LT.FieldCaption(FDim7), 1, 1024)));
                        '8':
                            exit(
                                FDimCodeCaption_FN(
                                FashionSetup_LT.FDim8,
                                CopyStr(FashionSetup_LT.FieldCaption(FDim8), 1, 1024)));
                        '9':
                            exit(
                                FDimCodeCaption_FN(
                                FashionSetup_LT.FDim9,
                                CopyStr(FashionSetup_LT.FieldCaption(FDim9), 1, 1024)));
                        '10':
                            exit(
                                FDimCodeCaption_FN(
                                FashionSetup_LT.FDim10,
                                CopyStr(FashionSetup_LT.FieldCaption(FDim10), 1, 1024)));
                    end;
                // Filter Caption
                '4':
                    case DimText_L of
                        '1':
                            exit(
                                FDimFilterCaption_FN(
                                FashionSetup_LT.FDim1,
                                CopyStr(FashionSetup_LT.FieldCaption(FDim1), 1, 1024)));
                        '2':
                            exit(
                                FDimFilterCaption_FN(
                                FashionSetup_LT.FDim2,
                                CopyStr(FashionSetup_LT.FieldCaption(FDim2), 1, 1024)));
                        '3':
                            exit(
                                FDimFilterCaption_FN(
                                FashionSetup_LT.FDim3,
                                CopyStr(FashionSetup_LT.FieldCaption(FDim3), 1, 1024)));
                        '4':
                            exit(
                                FDimFilterCaption_FN(
                                FashionSetup_LT.FDim4,
                                CopyStr(FashionSetup_LT.FieldCaption(FDim4), 1, 1024)));
                        '5':
                            exit(
                                FDimFilterCaption_FN(
                                FashionSetup_LT.FDim5,
                                CopyStr(FashionSetup_LT.FieldCaption(FDim5), 1, 1024)));
                        '6':
                            exit(
                                FDimFilterCaption_FN(
                                FashionSetup_LT.FDim6,
                                CopyStr(FashionSetup_LT.FieldCaption(FDim6), 1, 1024)));
                        '7':
                            exit(
                                FDimFilterCaption_FN(
                                FashionSetup_LT.FDim7,
                                CopyStr(FashionSetup_LT.FieldCaption(FDim7), 1, 1024)));
                        '8':
                            exit(
                                FDimFilterCaption_FN(
                                FashionSetup_LT.FDim8,
                                CopyStr(FashionSetup_LT.FieldCaption(FDim8), 1, 1024)));
                        '9':
                            exit(
                                FDimFilterCaption_FN(
                                FashionSetup_LT.FDim9,
                                CopyStr(FashionSetup_LT.FieldCaption(FDim9), 1, 1024)));
                        '10':
                            exit(
                                FDimFilterCaption_FN(
                                FashionSetup_LT.FDim10,
                                CopyStr(FashionSetup_LT.FieldCaption(FDim10), 1, 1024)));
                    end;
                // Description
                '9':
                    case DimText_L of
                        '1':
                            exit(
                                FDimDescription_FN(
                                FashionSetup_LT.FDim1,
                                CopyStr(FashionSetup_LT.FieldCaption(FDim1), 1, 1024)));
                        '2':
                            exit(
                                FDimDescription_FN(
                                FashionSetup_LT.FDim2,
                                CopyStr(FashionSetup_LT.FieldCaption(FDim2), 1, 1024)));
                        '3':
                            exit(
                                FDimDescription_FN(
                                FashionSetup_LT.FDim3,
                                CopyStr(FashionSetup_LT.FieldCaption(FDim3), 1, 1024)));
                        '4':
                            exit(
                                FDimDescription_FN(
                                FashionSetup_LT.FDim4,
                                CopyStr(FashionSetup_LT.FieldCaption(FDim4), 1, 1024)));
                        '5':
                            exit(
                                FDimDescription_FN(
                                FashionSetup_LT.FDim5,
                                CopyStr(FashionSetup_LT.FieldCaption(FDim5), 1, 1024)));
                        '6':
                            exit(
                                FDimDescription_FN(
                                FashionSetup_LT.FDim6,
                                CopyStr(FashionSetup_LT.FieldCaption(FDim6), 1, 1024)));
                        '7':
                            exit(
                                FDimDescription_FN(
                                FashionSetup_LT.FDim7,
                                CopyStr(FashionSetup_LT.FieldCaption(FDim7), 1, 1024)));
                        '8':
                            exit(
                                FDimDescription_FN(
                                FashionSetup_LT.FDim8,
                                CopyStr(FashionSetup_LT.FieldCaption(FDim8), 1, 1024)));
                        '9':
                            exit(
                                FDimDescription_FN(
                                FashionSetup_LT.FDim9,
                                CopyStr(FashionSetup_LT.FieldCaption(FDim9), 1, 1024)));
                        '10':
                            exit(
                                FDimDescription_FN(
                                FashionSetup_LT.FDim10,
                                CopyStr(FashionSetup_LT.FieldCaption(FDim10), 1, 1024)));
                    end;
            end;

            exit(CopyStr(StrSubstNo('%1', DimText_L), 1, 30))
        end;
        exit('');
    end;

    local procedure GetPlanningIndexAndTran(CaptionExpr_P: Text): Text[30]
    var
        PlanningDocumentLevel_LT: Record "BET FN Planning Document Level";
        RR_L: RecordRef;
        FR_L: FieldRef;
        PlanningDocumentNo_L: Code[20];
        CommaPosition_L: Integer;
        PlanningDocumentIndexNo_L: Integer;
        PlanningDocumentLevelvert_L: Text[30];
        FieldCaptionText_L: array[3] of Text[50];
        Filtertext_L: Text[1024];
    begin
        CommaPosition_L := StrPos(CaptionExpr_P, ',');
        if (CommaPosition_L > 0) then begin
            PlanningDocumentNo_L := CopyStr(CopyStr(CaptionExpr_P, 1, CommaPosition_L - 1), 1, MaxStrLen(PlanningDocumentNo_L));

            CaptionExpr_P := CopyStr(CaptionExpr_P, CommaPosition_L + 1, StrLen(CaptionExpr_P) - CommaPosition_L);
            CommaPosition_L := StrPos(CaptionExpr_P, ',');
            if (CommaPosition_L > 0) then begin

                PlanningDocumentLevelvert_L := CopyStr(CopyStr(CaptionExpr_P, 1, CommaPosition_L - 1), 1, MaxStrLen(PlanningDocumentLevelvert_L));
                CaptionExpr_P := CopyStr(CaptionExpr_P, CommaPosition_L + 1, StrLen(CaptionExpr_P) - CommaPosition_L);

                if (StrLen(CaptionExpr_P) <> 0) and
                   (Evaluate(PlanningDocumentIndexNo_L, CaptionExpr_P)) then begin
                    PlanningDocumentLevel_LT.Reset();
                    FieldCaptionText_L[1] := CopyStr(PlanningDocumentLevel_LT.FieldCaption("Planning Document No."), 1, MaxStrLen(FieldCaptionText_L[1]));
                    FieldCaptionText_L[2] := CopyStr(PlanningDocumentLevel_LT.FieldCaption("Planning Document Level Index"), 1, MaxStrLen(FieldCaptionText_L[2]));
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

    local procedure DimCaptionClassTranslate(Language: Integer; CaptionExpr: Text): Text
    var
        GeneralLedgerSetup_LT: Record "General Ledger Setup";
        CommaPosition: Integer;
        DimCaptionRef: Text[80];
        DimCaptionType: Text[80];
        DimOptionalParam1: Text[80];
        DimOptionalParam2: Text[80];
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
        // if (<DIMCAPTIONTYPE> = 1) 1..2,<DIMOPTIONALPARAM1>,<DIMOPTIONALPARAM2>
        // if (<DIMCAPTIONTYPE> = 2) 1..8,<DIMOPTIONALPARAM1>,<DIMOPTIONALPARAM2>
        // if (<DIMCAPTIONTYPE> = 3) 1..2,<DIMOPTIONALPARAM1>,<DIMOPTIONALPARAM2>
        // if (<DIMCAPTIONTYPE> = 4) 1..8,<DIMOPTIONALPARAM1>,<DIMOPTIONALPARAM2>
        // if (<DIMCAPTIONTYPE> = 5) [Table]Dimension.[Field]Code,<DIMOPTIONALPARAM1>,<DIMOPTIONALPARAM2>
        // if (<DIMCAPTIONTYPE> = 6) [Table]Dimension.[Field]Code,<DIMOPTIONALPARAM1>,<DIMOPTIONALPARAM2>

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
            DimCaptionType := CopyStr(CopyStr(CaptionExpr, 1, CommaPosition - 1), 1, MaxStrLen(DimCaptionType));
            DimCaptionRef := CopyStr(CopyStr(CaptionExpr, CommaPosition + 1), 1, MaxStrLen(DimCaptionRef));
            CommaPosition := StrPos(DimCaptionRef, ',');
            if CommaPosition > 0 then begin
                DimOptionalParam1 := CopyStr(CopyStr(DimCaptionRef, CommaPosition + 1), 1, MaxStrLen(DimOptionalParam1));
                DimCaptionRef := CopyStr(CopyStr(DimCaptionRef, 1, CommaPosition - 1), 1, MaxStrLen(DimCaptionRef));
                CommaPosition := StrPos(DimOptionalParam1, ',');
                if CommaPosition > 0 then begin
                    DimOptionalParam2 := CopyStr(CopyStr(DimOptionalParam1, CommaPosition + 1), 1, MaxStrLen(DimOptionalParam2));
                    DimOptionalParam1 := CopyStr(CopyStr(DimOptionalParam1, 1, CommaPosition - 1), 1, MaxStrLen(DimOptionalParam1));
                end else
                    DimOptionalParam2 := '';
                DimOptionalParam1 := CopyStr(GetLocalisation_FN(DimOptionalParam1), 1, MaxStrLen(DimOptionalParam1));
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

    local procedure CodeCaption(Language: Integer; DimOptionalParam1: Text; DimOptionalParam2: Text; DimCode: Code[20]; DimFieldCaption: Text): Text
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

    local procedure GetLocalisation_FN(DimOptionalParam_P: Text): Text
    var
        NewTxt: Label 'New ';
        TransitTxt: Label 'Transit ';
    begin
        case DimOptionalParam_P of
            'New':
                DimOptionalParam_P := NewTxt;
            'Transit':
                DimOptionalParam_P := TransitTxt;
        end;

        exit(DimOptionalParam_P);
    end;

    local procedure GetSizeCaption(CaptionExpr: Text): Text
    begin
        exit(CaptionExpr.Replace(BETFNSizeCaptionLbl, ''));
    end;

    internal procedure GetSizeCaptionList(Variant: Variant; StartFieldNo: Integer; EndFieldNo: Integer; SizeCaptionList: List of [Text]): Boolean
    var
        DataTypeManagement: Codeunit "Data Type Management";
        RecordRef: RecordRef;
        FieldRef: FieldRef;
        i: Integer;
        ListEntry: Text;
    begin
        if not DataTypeManagement.GetRecordRef(Variant, RecordRef) then
            for i := StartFieldNo to EndFieldNo do begin
                SizeCaptionList.Add('');
                exit(false);
            end;

        for i := StartFieldNo to EndFieldNo do begin
            FieldRef := RecordRef.Field(i);
            if Format(FieldRef.Value()) <> '' then
                ListEntry := BETFNSizeCaptionLbl + Format(FieldRef.Value())
            else
                ListEntry := BETFNSizeCaptionLbl + ' ';

            SizeCaptionList.Add(ListEntry);
        end;
        exit(true);
    end;
}

