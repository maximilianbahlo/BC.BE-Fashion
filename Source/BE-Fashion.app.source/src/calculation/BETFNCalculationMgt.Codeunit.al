/// <summary>
/// [calculation]
/// Modules: 
/// </summary>
codeunit 5138651 "BET FN Calculation Mgt"
{
    // BEDAV SF 18.07.16 - #682 Fehler zuweisen von Template. new fkt. CreateSalesPrice, CreatePurchasePrice.
    // SKe 23.08.2021 - #15228 V16 Price Calculation.

    trigger OnRun()
    begin
    end;

    var
        CallLevel: Integer;
        NoLinesFoundErr: Label 'Found no lines for calculation.';
        CalculationTemplateStructureChangedErr: Label 'Structure of Calculation Template %1 has changed.', Comment = '%1';
        FinishedUpdatingMsg: Label 'Finished updating.';
        NoLinesForCalculationTemplateFoundErr: Label 'No lines found for calculation template %1.', Comment = '%1';
        TargetValueInFollowingRowsNotReceivedErr: Label 'Target value in following rows not received:';

    procedure CalculateTemplImpToCalculation(var CalcHead_PT: Record "BET FN Calculation Header"; CalcTempl_PT: Record "BET FN Calculation Tmplt Hdr")
    var
        CalcLine_LT: Record "BET FN Calculation Line";
        CalcLineTemplate_LT: Record "BET FN Calculation Template Ln";
    begin
        CalcHead_PT.TestField(Status, CalcHead_PT.Status::Preparation);

        CalcLine_LT.Reset();
        CalcLine_LT.SetRange("No.", CalcHead_PT."No.");
        CalcLine_LT.DeleteAll(true);

        CalcLineTemplate_LT.Reset();
        CalcLineTemplate_LT.SetRange(Code, CalcTempl_PT.Code);
        if CalcLineTemplate_LT.Find('-') then begin
            repeat
                CalcLine_LT.Init();
                CalcLine_LT."No." := CalcHead_PT."No.";
                CalcLine_LT."Line No." := CalcLineTemplate_LT."Line No.";
                CalcLine_LT."Row No." := CalcLineTemplate_LT."Row No.";
                CalcLine_LT."Row Description" := CalcLineTemplate_LT."Row Description";
                CalcLine_LT."Line Type" := CalcLineTemplate_LT."Line Type";
                CalcLine_LT."Amount / %" := CalcLineTemplate_LT."Amount / %";
                CalcLine_LT.Currency := CalcLineTemplate_LT.Currency;
                CalcLine_LT."Currency Factor" := CalcLineTemplate_LT."Currency Factor";
                CalcLine_LT.Totaling := CalcLineTemplate_LT.Totaling;
                CalcLine_LT."Target Value" := CalcLineTemplate_LT."Target Value";
                CalcLine_LT."Calculation 1" := CalcLineTemplate_LT."Template Amount 1";
                CalcLine_LT."Calculation 2" := CalcLineTemplate_LT."Template Amount 2";
                CalcLine_LT."Calculation 3" := CalcLineTemplate_LT."Template Amount 3";
                CalcLine_LT."Calculation 4" := CalcLineTemplate_LT."Template Amount 4";
                CalcLine_LT."Calculation 5" := CalcLineTemplate_LT."Template Amount 5";
                CalcLine_LT."Comment from Template" := CalcLineTemplate_LT.Comment;

                //BEDAV SF 18.07.16...
                CalcLine_LT."Sales Type" := CalcLineTemplate_LT."Sales Type";
                CalcLine_LT."Sales Code" := CalcLineTemplate_LT."Sales Code";
                CalcLine_LT."For Calc.List is Purch Price" := CalcLineTemplate_LT."For Calc.List is Purch Price";
                CalcLine_LT."For Calc.List is Sales Price" := CalcLineTemplate_LT."For Calc.List is Sales Price";
                CalcLine_LT."For Calc.List is GrSales Price" := CalcLineTemplate_LT."For Calc.List is GrSales Price";
                CalcLine_LT."For Calc.List is Margin" := CalcLineTemplate_LT."For Calc.List is Margin";
                //...BEDAV SF 18.07.16

                CalcLine_LT.Insert(true);
            until CalcLineTemplate_LT.Next() = 0;
        end else begin
            Message(NoLinesForCalculationTemplateFoundErr, CalcTempl_PT.Code);
        end;


        CalcHead_PT."Compare Type" := CalcTempl_PT."Compare Type";
        CalcHead_PT."Description Calculation 1" := CalcTempl_PT."Description Calculation 1";
        CalcHead_PT."Compare Code 1" := CalcTempl_PT."Compare Code 1";

        CalcHead_PT."Description Calculation 2" := CalcTempl_PT."Description Calculation 2";
        CalcHead_PT."Compare Code 2" := CalcTempl_PT."Compare Code 2";

        CalcHead_PT."Description Calculation 3" := CalcTempl_PT."Description Calculation 3";
        CalcHead_PT."Compare Code 3" := CalcTempl_PT."Compare Code 3";

        CalcHead_PT."Description Calculation 4" := CalcTempl_PT."Description Calculation 4";
        CalcHead_PT."Compare Code 4" := CalcTempl_PT."Compare Code 4";

        CalcHead_PT."Description Calculation 5" := CalcTempl_PT."Description Calculation 5";
        CalcHead_PT."Compare Code 5" := CalcTempl_PT."Compare Code 5";

        CalcHead_PT."Calculation from Template" := CalcTempl_PT.Code;
        CalcHead_PT."Calculation Templ. Descr." := CalcTempl_PT.Description;
        CalcHead_PT.Modify();
    end;

    procedure ActualizeTemplateAtItem(var CalcHeader_PT: Record "BET FN Calculation Header")
    var
        CalcTempl_LT: Record "BET FN Calculation Tmplt Hdr";
        CalcTemplLine_LT: Record "BET FN Calculation Template Ln";
        CalcLine_LT: Record "BET FN Calculation Line";
        TempSourceCalcLine_LTT: Record "BET FN Calculation Line" temporary;
        CalcLineNew_LT: Record "BET FN Calculation Line";
        F_L: Dialog;
        I_L: Integer;
        Ges_L: Integer;
        CalculationLbl: Label 'Calculation #1####################\', Comment = '%1';
    begin
        if CalcHeader_PT.Find('-') then begin
            F_L.Open(CalculationLbl +
                     '@2@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@');

            Ges_L := CalcHeader_PT.Count();
            repeat
                I_L := I_L + 1;
                F_L.Update(1, CalcHeader_PT."No.");
                F_L.Update(2, Round(I_L / Ges_L * 10000, 1));


                CalcHeader_PT.TestField(Status, CalcHeader_PT.Status::Preparation);
                CalcHeader_PT.TestField("Calculation from Template");
                CalcTempl_LT.Get(CalcHeader_PT."Calculation from Template");

                TempSourceCalcLine_LTT.DeleteAll();

                CalcLine_LT.Reset();
                CalcLine_LT.SetRange("No.", CalcHeader_PT."No.");
                if CalcLine_LT.Find('-') then begin
                    repeat
                        if (CalcLine_LT."Line Type" <> CalcLine_LT."Line Type"::Text) then begin
                            // prüfen, d. Struktur gleich ist
                            // Zeilen mit Rubrik, Zeilenart, Zusammenszählung müssen gleich sein mit Vorlage
                            CalcTemplLine_LT.Reset();
                            CalcTemplLine_LT.SetRange(Code, CalcHeader_PT."Calculation from Template");
                            CalcTemplLine_LT.SetRange("Row No.", CalcLine_LT."Row No.");
                            CalcTemplLine_LT.SetRange(Totaling, CalcLine_LT.Totaling);
                            CalcTemplLine_LT.SetRange("Line Type", CalcLine_LT."Line Type");
                            if CalcTemplLine_LT.IsEmpty() then
                                Error(CalculationTemplateStructureChangedErr, CalcHeader_PT."No.");

                            // alte manuelle Eingaben merken
                            TempSourceCalcLine_LTT.Init();
                            TempSourceCalcLine_LTT.TransferFields(CalcLine_LT);
                            TempSourceCalcLine_LTT.Insert();
                        end;
                    until CalcLine_LT.Next() = 0;
                end;

                CalculateTemplImpToCalculation(CalcHeader_PT, CalcTempl_LT);

                // alte manuelle Eingaben wieder zurück holen
                TempSourceCalcLine_LTT.Reset();
                if TempSourceCalcLine_LTT.Find('-') then begin
                    repeat
                        if TempSourceCalcLine_LTT."Line Type" in [TempSourceCalcLine_LTT."Line Type"::"Manueller Betrag",
                                                                TempSourceCalcLine_LTT."Line Type"::"Manuelle %",
                                                                TempSourceCalcLine_LTT."Line Type"::Ausgangswert]
                        then begin
                            CalcLineNew_LT.Reset();
                            CalcLineNew_LT.SetRange("No.", TempSourceCalcLine_LTT."No.");
                            CalcLineNew_LT.SetRange("Row No.", TempSourceCalcLine_LTT."Row No.");
                            CalcLineNew_LT.Find('-');
                            CalcLineNew_LT."Calculation 1" := TempSourceCalcLine_LTT."Calculation 1";
                            CalcLineNew_LT."Calculation 2" := TempSourceCalcLine_LTT."Calculation 2";
                            CalcLineNew_LT."Calculation 3" := TempSourceCalcLine_LTT."Calculation 3";
                            CalcLineNew_LT."Calculation 4" := TempSourceCalcLine_LTT."Calculation 4";
                            CalcLineNew_LT."Calculation 5" := TempSourceCalcLine_LTT."Calculation 5";
                            CalcLineNew_LT.Modify();
                        end;
                    until TempSourceCalcLine_LTT.Next() = 0;
                end;

                // Kalkulation neu durchrechnen
                CalculateTopDown(CalcHeader_PT);
            until CalcHeader_PT.Next() = 0;
            F_L.Close();
            Message(FinishedUpdatingMsg);
        end;
    end;

    procedure CalculateTopDown(CalcHeader_PT: Record "BET FN Calculation Header")
    var
        CalcLine_LT: Record "BET FN Calculation Line";
        CalcLine2_LT: Record "BET FN Calculation Line";
        CurrExchangeReate_LT: Record "Currency Exchange Rate";
        RecRef_L: RecordRef;
        FieldRef_L: FieldRef;
        ValueBase_L: Decimal;
        LineAmount_L: Decimal;
        i: Integer;
        CalcColumn_L: Integer;
    begin
        CalcLine2_LT.Reset();
        CalcLine2_LT.SetRange("No.", CalcHeader_PT."No.");
        if CalcLine2_LT.Find('-') then
            ResetAmounts(CalcLine2_LT);

        TransferMatCostToLine(CalcHeader_PT);

        CalcLine_LT.Reset();
        CalcLine_LT.SetRange("No.", CalcHeader_PT."No.");
        CalcLine_LT.SetFilter(Totaling, '<>%1', '');
        CalcLine_LT.SetFilter(CalcLine_LT."Line Type", '<>%1&<>%2&<>%3', CalcLine_LT."Line Type"::"Manueller Betrag",
        CalcLine_LT."Line Type"::"Manuelle %", CalcLine_LT."Line Type"::Ausgangswert);
        if CalcLine_LT.Find('-') then begin
            repeat
                Clear(RecRef_L);
                Clear(FieldRef_L);
                Clear(LineAmount_L);
                Clear(CalcColumn_L);
                RecRef_L.GetTable(CalcLine_LT);

                for i := 200 to 204 do begin
                    Clear(ValueBase_L);
                    CalcColumn_L := CalcColumn_L + 1;
                    ValueBase_L := EvaluateExpression(CalcLine_LT.Totaling, CalcLine_LT, CalcColumn_L);
                    case CalcLine_LT."Line Type" of
                        CalcLine_LT."Line Type"::"Zuschlag Betrag":  // "Zuschlag Betrag"
                            begin
                                if (CalcLine_LT.Currency <> '') and (CalcLine_LT."Currency Factor" <> 0) then begin
                                    LineAmount_L := CurrExchangeReate_LT.ExchangeAmtFCYToLCY(WorkDate(),
                                                                                                CalcLine_LT.Currency,
                                                                                                CalcLine_LT."Amount / %",
                                                                                                CalcLine_LT."Currency Factor");
                                end else begin
                                    LineAmount_L := CalcLine_LT."Amount / %";
                                end;
                            end;

                        CalcLine_LT."Line Type"::"Zuschlag %":       // "Zuschlag %"
                            LineAmount_L := Round(ValueBase_L * CalcLine_LT."Amount / %" / 100);
                        CalcLine_LT."Line Type"::"Ergebnis Betrag":  // "Ergebnis Betrag"
                            LineAmount_L := ValueBase_L;
                        CalcLine_LT."Line Type"::"Ergebnis %":       // "Ergebnis %"
                            LineAmount_L := ValueBase_L * 100;
                    end;

                    FieldRef_L := RecRef_L.Field(i);
                    FieldRef_L.Value(LineAmount_L);
                    RecRef_L.Modify();
                end;
            until CalcLine_LT.Next() = 0;
            TargetComment(CalcHeader_PT);
        end else begin
            Message(NoLinesFoundErr);
        end;
    end;

    local procedure EvaluateExpression(Expression: Text[80]; CalcLine_PT: Record "BET FN Calculation Line"; CalculationRow: Integer): Decimal
    var
        CalcLine_LT: Record "BET FN Calculation Line";
        Result: Decimal;
        Parantheses: Integer;
        Operator: Char;
        LeftOperand: Text[80];
        RightOperand: Text[80];
        LeftResult: Decimal;
        RightResult: Decimal;
        i: Integer;
        IsExpression: Boolean;
        IsFilter: Boolean;
        Operators: Text[8];
        OperatorNo: Integer;
    begin
        Result := 0;

        CallLevel := CallLevel + 1;
        Expression := DelChr(Expression, '<>', ' ');
        if StrLen(Expression) > 0 then begin
            Parantheses := 0;
            IsExpression := false;
            Operators := '+-*/^';
            OperatorNo := 1;
            repeat
                i := StrLen(Expression);
                repeat
                    if Expression[i] = '(' then
                        Parantheses := Parantheses + 1
                    else
                        if Expression[i] = ')' then
                            Parantheses := Parantheses - 1;
                    if (Parantheses = 0) and (Expression[i] = Operators[OperatorNo]) then
                        IsExpression := true
                    else
                        i := i - 1;
                until IsExpression or (i <= 0);
                if not IsExpression then
                    OperatorNo := OperatorNo + 1;
            until (OperatorNo > StrLen(Operators)) or IsExpression;

            if IsExpression then begin
                if i > 1 then
                    LeftOperand := CopyStr(Expression, 1, i - 1)
                else
                    LeftOperand := '';
                if i < StrLen(Expression) then
                    RightOperand := CopyStr(Expression, i + 1)
                else
                    RightOperand := '';
                Operator := Expression[i];


                LeftResult := EvaluateExpression(LeftOperand, CalcLine_PT, CalculationRow);

                RightResult := EvaluateExpression(RightOperand, CalcLine_PT, CalculationRow);

                case Operator of
                    '^':
                        Result := Power(LeftResult, RightResult);
                    '*':
                        Result := LeftResult * RightResult;
                    '/':
                        if RightResult = 0 then begin
                            Result := LeftResult;   // damit bei Währung Spalte mit 0 gefüllt werden kann
                        end else
                            Result := LeftResult / RightResult;
                    '+':
                        Result := LeftResult + RightResult;
                    '-':
                        Result := LeftResult - RightResult;
                end;
            end else
                if (Expression[1] = '(') and (Expression[StrLen(Expression)] = ')') then
                    Result :=
                      EvaluateExpression(
                        CopyStr(Expression, 2, StrLen(Expression) - 2),
                        CalcLine_PT, CalculationRow)

                else begin
                    IsFilter :=
                       (StrPos(Expression, '..') +
                        StrPos(Expression, '|') +
                        StrPos(Expression, '<') +
                        StrPos(Expression, '>') +
                        StrPos(Expression, '&') +
                        StrPos(Expression, '=') > 0);
                    if (StrLen(Expression) > 10) and (not IsFilter) then
                        Evaluate(Result, Expression)
                    else begin
                        CalcLine_LT.Reset();
                        CalcLine_LT.SetRange("No.", CalcLine_PT."No.");
                        CalcLine_LT.SetFilter("Row No.", Expression);
                        CalcLine_LT.Find('-');
                        repeat
                            if CalcLine_LT."Line Type" = CalcLine_LT."Line Type"::"Manuelle %" then begin
                                case CalculationRow of
                                    1:
                                        Result := Result * (1 + CalcLine_LT."Calculation 1" / 100);
                                    2:
                                        Result := Result * (1 + CalcLine_LT."Calculation 2" / 100);
                                    3:
                                        Result := Result * (1 + CalcLine_LT."Calculation 3" / 100);
                                    4:
                                        Result := Result * (1 + CalcLine_LT."Calculation 4" / 100);
                                    5:
                                        Result := Result * (1 + CalcLine_LT."Calculation 5" / 100);
                                end;
                            end else begin
                                case CalculationRow of
                                    1:
                                        Result := Result + CalcLine_LT."Calculation 1";
                                    2:
                                        Result := Result + CalcLine_LT."Calculation 2";
                                    3:
                                        Result := Result + CalcLine_LT."Calculation 3";
                                    4:
                                        Result := Result + CalcLine_LT."Calculation 4";
                                    5:
                                        Result := Result + CalcLine_LT."Calculation 5";
                                end;
                            end;
                        until CalcLine_LT.Next() = 0;
                    end;
                end;
        end;
        CallLevel := CallLevel - 1;
        exit(Result);
    end;

    procedure ResetAmounts(var CalculationLine_PT: Record "BET FN Calculation Line")
    var
        CalcLine_LT: Record "BET FN Calculation Line";
    begin
        if CalculationLine_PT.Modify() then; // Aufruf aus Form

        CalcLine_LT.Reset();
        CalcLine_LT.SetRange("No.", CalculationLine_PT."No.");
        CalcLine_LT.SetFilter(CalcLine_LT."Line Type", '<>%1&<>%2&<>%3', CalcLine_LT."Line Type"::"Manueller Betrag",
        CalcLine_LT."Line Type"::"Manuelle %",
        CalcLine_LT."Line Type"::Ausgangswert);
        CalcLine_LT.ModifyAll("Calculation 1", 0);
        CalcLine_LT.ModifyAll("Calculation 2", 0);
        CalcLine_LT.ModifyAll("Calculation 3", 0);
        CalcLine_LT.ModifyAll("Calculation 4", 0);
        CalcLine_LT.ModifyAll("Calculation 5", 0);
        CalcLine_LT.ModifyAll("Target Value Comment", '');

        if CalculationLine_PT.Get(CalculationLine_PT."No.", CalculationLine_PT."Line No.") then;
    end;

    procedure CreateCalculationInBatch(ItemNo: Code[20]; CalcTemplHeader: Code[20]; SeasonNewCalc: Code[10]; CopyCalcBOM: Boolean; SeasonFromCalcBOM: Code[10])
    var
        CalcTemplateHeader_LT: Record "BET FN Calculation Tmplt Hdr";
        CalcHeader_LT: Record "BET FN Calculation Header";
        CalcHeaderCopyFromBOM_LT: Record "BET FN Calculation Header";
        CalcBOM_LT: Record "BET FN Calcu BOM";
        CalcBOMNew_LT: Record "BET FN Calcu BOM";
        PDM_Production_Setup_LT: Record "BET FN PDM Setup";
        NoSeriesMgt_LC: Codeunit NoSeriesManagement;
    begin
        PDM_Production_Setup_LT.Get();

        CalcHeader_LT.Init();
        CalcHeader_LT."No." := NoSeriesMgt_LC.GetNextNo(PDM_Production_Setup_LT.Calculations, WorkDate(), true);
        CalcHeader_LT."Item No." := ItemNo;
        CalcHeader_LT.Season := SeasonNewCalc;
        CalcHeader_LT.Insert(true);

        CalcTemplateHeader_LT.Get(CalcTemplHeader);
        CalculateTemplImpToCalculation(CalcHeader_LT, CalcTemplateHeader_LT);

        if CopyCalcBOM then begin
            CalcHeaderCopyFromBOM_LT.Reset();
            CalcHeaderCopyFromBOM_LT.SetCurrentKey("Item No.", Season);
            CalcHeaderCopyFromBOM_LT.SetRange("Item No.", ItemNo);
            CalcHeaderCopyFromBOM_LT.SetRange(Season, SeasonFromCalcBOM);
            if CalcHeaderCopyFromBOM_LT.Find('-') then begin
                CalcBOM_LT.Reset();
                CalcBOM_LT.SetRange("No.", CalcHeaderCopyFromBOM_LT."No.");
                if CalcBOM_LT.Find('-') then begin
                    repeat
                        CalcBOMNew_LT.Init();
                        CalcBOMNew_LT.TransferFields(CalcBOM_LT);
                        CalcBOMNew_LT."No." := CalcHeader_LT."No.";
                        CalcBOMNew_LT.Insert(true);
                    until CalcBOM_LT.Next() = 0;
                end;
            end;

            TransferMatCostToLine(CalcHeader_LT);
        end;
    end;

    procedure TransferMatCostToLine(CalculationHeader_PT: Record "BET FN Calculation Header")
    var
        CalculationLine_LT: Record "BET FN Calculation Line";
        FashionSetup_LT: Record "BET FN Fashion Setup";
        Vend_LT: Record Vendor;
        VendNo_L: Code[20];
        Price_L: Decimal;
        i: Integer;
    begin
        CalculationLine_LT.Reset();
        CalculationLine_LT.SetRange("No.", CalculationHeader_PT."No.");
        CalculationLine_LT.SetRange("Line Type", CalculationLine_LT."Line Type"::Ausgangswert);

        // Wenn in der Kalkulation "Kreditor" eingetragen ist, kann entschieden werden,
        // ob die Ausgangswerte aus der Kalkulationstückliste oder als EK's von der "Purches Price" geholt werden
        if CalculationHeader_PT."Base Amount Source" = CalculationHeader_PT."Base Amount Source"::"Purchase Price" then begin
            if CalculationLine_LT.Find('-') then begin
                FashionSetup_LT.Get();
                CalculationHeader_PT.TestField(CalculationHeader_PT."Item No.");
                for i := 1 to 5 do begin
                    VendNo_L := '';
                    case i of
                        1:
                            begin
                                if CalculationHeader_PT."Compare Code 1" <> '' then begin
                                    Vend_LT.Get(CalculationHeader_PT."Compare Code 1");
                                    VendNo_L := Vend_LT."No.";
                                end;
                            end;
                        2:
                            begin
                                if CalculationHeader_PT."Compare Code 2" <> '' then begin
                                    Vend_LT.Get(CalculationHeader_PT."Compare Code 2");
                                    VendNo_L := Vend_LT."No.";
                                end;
                            end;
                        3:
                            begin
                                if CalculationHeader_PT."Compare Code 3" <> '' then begin
                                    Vend_LT.Get(CalculationHeader_PT."Compare Code 3");
                                    VendNo_L := Vend_LT."No.";
                                end;
                            end;
                        4:
                            begin
                                if CalculationHeader_PT."Compare Code 4" <> '' then begin
                                    Vend_LT.Get(CalculationHeader_PT."Compare Code 4");
                                    VendNo_L := Vend_LT."No.";
                                end;
                            end;
                        5:
                            begin
                                if CalculationHeader_PT."Compare Code 5" <> '' then begin
                                    Vend_LT.Get(CalculationHeader_PT."Compare Code 5");
                                    VendNo_L := Vend_LT."No.";
                                end;
                            end;
                    end;
                    Price_L := 0;
                    Price_L := FindPurchasePrice(VendNo_L, CalculationHeader_PT."Item No.", Vend_LT."Currency Code");

                    case i of
                        1:
                            begin
                                if CalculationLine_LT."Calculation 1" = 0 then
                                    CalculationLine_LT."Calculation 1" := Price_L;
                            end;
                        2:
                            begin
                                if CalculationLine_LT."Calculation 2" = 0 then
                                    CalculationLine_LT."Calculation 2" := Price_L;
                            end;
                        3:
                            begin
                                if CalculationLine_LT."Calculation 3" = 0 then
                                    CalculationLine_LT."Calculation 3" := Price_L;
                            end;
                        4:
                            begin
                                if CalculationLine_LT."Calculation 4" = 0 then
                                    CalculationLine_LT."Calculation 4" := Price_L;
                            end;
                        5:
                            begin
                                if CalculationLine_LT."Calculation 5" = 0 then
                                    CalculationLine_LT."Calculation 5" := Price_L;
                            end;
                    end;
                end;
                CalculationLine_LT.Modify();
            end;
        end else begin
            // Ausgangswert kommt aus Kalkulationstückliste
            if CalculationLine_LT.Find('-') then begin
                CalculationHeader_PT.CalcFields("Total BOM Amount (LCY) 1", "Total BOM Amount (LCY) 2", "Total BOM Amount (LCY) 3",
                                                "Total BOM Amount (LCY) 4", "Total BOM Amount (LCY) 5");
                if CalculationLine_LT."Calculation 1" = 0 then // nur, wenn nicht manuell geändert
                    CalculationLine_LT."Calculation 1" := CalculationHeader_PT."Total BOM Amount (LCY) 1";
                if CalculationLine_LT."Calculation 2" = 0 then
                    CalculationLine_LT."Calculation 2" := CalculationHeader_PT."Total BOM Amount (LCY) 2";
                if CalculationLine_LT."Calculation 3" = 0 then
                    CalculationLine_LT."Calculation 3" := CalculationHeader_PT."Total BOM Amount (LCY) 3";
                if CalculationLine_LT."Calculation 4" = 0 then
                    CalculationLine_LT."Calculation 4" := CalculationHeader_PT."Total BOM Amount (LCY) 4";
                if CalculationLine_LT."Calculation 5" = 0 then
                    CalculationLine_LT."Calculation 5" := CalculationHeader_PT."Total BOM Amount (LCY) 5";
                CalculationLine_LT.Modify();
            end;
        end;
    end;

    procedure TargetComment(CalcHeader: Record "BET FN Calculation Header")
    var
        CalcLine_LT: Record "BET FN Calculation Line";
    begin
        // prüfen des Zielwertes
        CalcLine_LT.Reset();
        CalcLine_LT.SetRange("No.", CalcHeader."No.");
        CalcLine_LT.SetFilter("Target Value", '<>%1', 0);
        if CalcLine_LT.Find('-') then begin
            repeat
                if CalcLine_LT."Target Value" <> 0 then begin
                    // Spalte 1
                    if CalcLine_LT."Target Value" > CalcLine_LT."Calculation 1" then begin
                        if CalcLine_LT."Target Value Comment" = '' then
                            CalcLine_LT."Target Value Comment" := TargetValueInFollowingRowsNotReceivedErr + ' ' + '1'
                        else
                            CalcLine_LT."Target Value Comment" := CalcLine_LT."Target Value Comment" + ' / ' + '1';

                        CalcLine_LT.Modify();
                    end;
                end;
            until CalcLine_LT.Next() = 0;
        end;
    end;

    procedure FillCalculationBOMFromBOM(CalculationHeader_PT: Record "BET FN Calculation Header")
    var
        CalculationBOM_LT: Record "BET FN Calcu BOM";
        ProductionBOMHeader_LT: Record "Production BOM Header";
        ProductionBOMLine_LT: Record "Production BOM Line";
        BOMSelector_LR: Report "BET FN BOM Selctor";
        Window_L: Dialog;
        Count1: Integer;
        Count2: Integer;
        a: Integer;
        NextCounter_L: Integer;
        Canceled_L: Boolean;
        DeleteExistingLinesQst: Label 'Lines existing. Delete these lines?';
        LineLbl: Label 'Line #1########## @2@@@@@@@@@@@@@@@@@@@@', Comment = '%1 %2';
    begin
        Clear(ProductionBOMHeader_LT);

        Canceled_L := false;

        BOMSelector_LR.RunModal();
        BOMSelector_LR.IfCanceled(Canceled_L);
        if Canceled_L then
            exit;
        BOMSelector_LR.SetRecord(ProductionBOMHeader_LT);

        CalculationBOM_LT.Reset();
        CalculationBOM_LT.SetRange("No.", CalculationHeader_PT."No.");
        if not CalculationBOM_LT.IsEmpty() then begin
            if Confirm(DeleteExistingLinesQst, false) then begin
                CalculationBOM_LT.DeleteAll(true);
                NextCounter_L := 10000;
            end else begin
                CalculationBOM_LT.FindLast();
                NextCounter_L := CalculationBOM_LT."Line No." + 10000;
            end;
        end else
            NextCounter_L := 10000;

        ProductionBOMLine_LT.Reset();
        ProductionBOMLine_LT.SetRange("Production BOM No.", ProductionBOMHeader_LT."No.");
        ProductionBOMLine_LT.SetRange(Type, ProductionBOMLine_LT.Type::Item);
        if (ProductionBOMHeader_LT.GetFilter("BET FN Model Size Run Filter") = '') and
         (ProductionBOMHeader_LT.GetFilter("BET FN Model Size Filter") = '') and
         (ProductionBOMHeader_LT.GetFilter("BET FN Model Colour Filter") = '')
        then
            ProductionBOMLine_LT.SetRange("BET FN Base BOM", true)
        else begin
            ProductionBOMLine_LT.SetRange("BET FN Base BOM", false);
            // beterna CLI 21.02.19...
            //statt:
            //  ProductionBOMLine_LT.SetFilter("Ingredient Size Run",ProductionBOMHeader_LT.GetFilter("Model Size Run Filter"));
            //  ProductionBOMLine_LT.SetFilter("Ingredient Size",ProductionBOMHeader_LT.GetFilter("Model Size Filter"));
            //  ProductionBOMLine_LT.SetFilter("Ingredient Colour",ProductionBOMHeader_LT.GetFilter("Model Colour Filter"));
            ProductionBOMLine_LT.SetFilter("BET FN Model Size Run", ProductionBOMHeader_LT.GetFilter("BET FN Model Size Run Filter"));
            ProductionBOMLine_LT.SetFilter("BET FN Model Size", ProductionBOMHeader_LT.GetFilter("BET FN Model Size Filter"));
            ProductionBOMLine_LT.SetFilter("BET FN Model Colour", ProductionBOMHeader_LT.GetFilter("BET FN Model Colour Filter"));
            // ...beterna CLI 21.02.19
        end;
        Window_L.Open(LineLbl);
        Count1 := ProductionBOMLine_LT.Count();
        Count2 := Count1 div 100;
        if Count2 = 0 then
            Count2 := 1;
        a := 0;
        if ProductionBOMLine_LT.Find('-') then
            repeat
                a += 1;
                if a mod Count2 = 0 then begin
                    Window_L.Update(1, ProductionBOMLine_LT."Line No.");
                    Window_L.Update(2, Round(a / Count1 * 9999, 1));
                end;

                Clear(CalculationBOM_LT);
                CalculationBOM_LT.Init();
                CalculationBOM_LT.Validate("No.", CalculationHeader_PT."No.");
                CalculationBOM_LT.Validate("Line No.", NextCounter_L);
                NextCounter_L += 10000;
                CalculationBOM_LT.Validate(Type, CalculationBOM_LT.Type::Item);
                CalculationBOM_LT.Validate("Component No.", ProductionBOMLine_LT."No.");
                CalculationBOM_LT.Insert();
                CalculationBOM_LT.Validate("Using 1", ProductionBOMLine_LT."Quantity per");
                CalculationBOM_LT.Validate("Price 1", ProductionBOMLine_LT."BET FN Calculate Price");
                CalculationBOM_LT.Modify();
            until ProductionBOMLine_LT.Next() = 0;
        Window_L.Close();
    end;

    procedure SetUncalculated(var CalculationLine_PT: Record "BET FN Calculation Line"; Value_P: Boolean)
    var
        CalcLine_LT: Record "BET FN Calculation Line";
    begin
        if CalculationLine_PT.Modify() then; // Aufruf aus Form
        CalcLine_LT.Reset();
        CalcLine_LT.SetRange("No.", CalculationLine_PT."No.");
        CalcLine_LT.SetFilter(CalcLine_LT."Line Type", '<>%1&<>%2&<>%3',
          CalcLine_LT."Line Type"::"Manueller Betrag",
          CalcLine_LT."Line Type"::"Manuelle %",
          CalcLine_LT."Line Type"::Ausgangswert);
        CalcLine_LT.ModifyAll(CalcLine_LT.Uncalculated, Value_P);
    end;

    procedure CreateSalesPrice(CalculationHeader_PT: Record "BET FN Calculation Header"; AskConfirm_P: Boolean)
    var
        Item_LT: Record Item;
        CalculationLine_LT: Record "BET FN Calculation Line";
        CustomerPriceGroup_LT: Record "Customer Price Group";
        CreateSalesPriceQst: Label 'Would you like to create the sales prices? Existing sales prices for the item will be set to inactive.';
        SalesPriceForTypeCreatedMsg: Label 'Sales Prices for type %1 have been created.', Comment = '%1';
        NoCalculationLinesFoundErr: Label 'No calculation lines with a customer price group were found.';
        PriceFromCalcTypeNotActivatedErr: Label 'The transfer of sales prices for costing types has not been activated.';
        NoSalesPriceFoundErr: Label 'No sales prices found for type %1.', Comment = '%1';
    begin
        //BEDAV SF 18.07.16
        if AskConfirm_P then
            if not Confirm(CreateSalesPriceQst) then
                exit;

        if (CalculationHeader_PT."Create Sales Price Calc 1" = false) and
           (CalculationHeader_PT."Create Sales Price Calc 2" = false) and
           (CalculationHeader_PT."Create Sales Price Calc 3" = false) and
           (CalculationHeader_PT."Create Sales Price Calc 4" = false) and
           (CalculationHeader_PT."Create Sales Price Calc 4" = false)
        then
            Error(PriceFromCalcTypeNotActivatedErr);

        CalculationHeader_PT.TestField("Start Date for Sales Price");
        Item_LT.Get(CalculationHeader_PT."Item No.");
        CalculationLine_LT.Reset();
        CalculationLine_LT.SetRange("No.", CalculationHeader_PT."No.");
        CalculationLine_LT.SetRange("Sales Type", CalculationLine_LT."Sales Type"::"Customer Price Group");
        CalculationLine_LT.SetFilter("Sales Code", '<>%1', '');
        if CalculationLine_LT.IsEmpty() then
            Error(NoCalculationLinesFoundErr);

        //Calculation 1
        if CalculationHeader_PT."Create Sales Price Calc 1" then begin
            CalculationLine_LT.SetFilter("Calculation 1", '>%1', 0);
            if CalculationLine_LT.FindSet(false, false) then begin
                repeat
                    CustomerPriceGroup_LT.Get(CalculationLine_LT."Sales Code");
                    InsertSalesPrice(CalculationHeader_PT."Item No.",
                                     CalculationLine_LT."Sales Type",
                                     CalculationLine_LT."Sales Code",
                                     CalculationHeader_PT."Start Date for Sales Price",
                                     CustomerPriceGroup_LT."BET FN Currency Code",
                                     CalculationLine_LT."Calculation 1",
                                     CalculationLine_LT."No.",
                                     CalculationLine_LT."Line No.",
                                     CalculationLine_LT.SystemId
                                      );
                until CalculationLine_LT.Next() = 0;
                //Message(SalesPriceForTypeCreatedMsg, CalculationHeader_PT."Description Calculation 1");
                ShowNotification(StrSubstNo(SalesPriceForTypeCreatedMsg, CalculationHeader_PT."Description Calculation 1"));
            end else
                // Message(NoSalesPriceFoundErr, CalculationHeader_PT."Description Calculation 1");
                ShowNotification(StrSubstNo(NoSalesPriceFoundErr, CalculationHeader_PT."Description Calculation 1"));
        end;

        //Calculation 2
        if CalculationHeader_PT."Create Sales Price Calc 2" then begin
            CalculationLine_LT.SetFilter("Calculation 2", '>%1', 0);
            if CalculationLine_LT.FindSet(false, false) then begin
                repeat
                    CustomerPriceGroup_LT.Get(CalculationLine_LT."Sales Code");
                    InsertSalesPrice(CalculationHeader_PT."Item No.",
                                     CalculationLine_LT."Sales Type",
                                     CalculationLine_LT."Sales Code",
                                     CalculationHeader_PT."Start Date for Sales Price",
                                     CustomerPriceGroup_LT."BET FN Currency Code",
                                     CalculationLine_LT."Calculation 2",
                                     CalculationLine_LT."No.",
                                     CalculationLine_LT."Line No.",
                                     CalculationLine_LT.SystemId
                                      );
                until CalculationLine_LT.Next() = 0;
                // Message(SalesPriceForTypeCreatedMsg, CalculationHeader_PT."Description Calculation 2");
                ShowNotification(StrSubstNo(SalesPriceForTypeCreatedMsg, CalculationHeader_PT."Description Calculation 2"));
            end else
                // Message(NoSalesPriceFoundErr, CalculationHeader_PT."Description Calculation 2");
                ShowNotification(StrSubstNo(NoSalesPriceFoundErr, CalculationHeader_PT."Description Calculation 2"));
        end;

        //Calculation 3
        if CalculationHeader_PT."Create Sales Price Calc 3" then begin
            CalculationLine_LT.SetFilter("Calculation 3", '>%1', 0);
            if CalculationLine_LT.FindSet(false, false) then begin
                repeat
                    CustomerPriceGroup_LT.Get(CalculationLine_LT."Sales Code");
                    InsertSalesPrice(CalculationHeader_PT."Item No.",
                                     CalculationLine_LT."Sales Type",
                                     CalculationLine_LT."Sales Code",
                                     CalculationHeader_PT."Start Date for Sales Price",
                                     CustomerPriceGroup_LT."BET FN Currency Code",
                                     CalculationLine_LT."Calculation 3",
                                     CalculationLine_LT."No.",
                                     CalculationLine_LT."Line No.",
                                     CalculationLine_LT.SystemId
                                      );
                until CalculationLine_LT.Next() = 0;
                // Message(SalesPriceForTypeCreatedMsg, CalculationHeader_PT."Description Calculation 3");
                ShowNotification(StrSubstNo(SalesPriceForTypeCreatedMsg, CalculationHeader_PT."Description Calculation 3"));
            end else
                // Message(NoSalesPriceFoundErr, CalculationHeader_PT."Description Calculation 3");
                ShowNotification(StrSubstNo(NoSalesPriceFoundErr, CalculationHeader_PT."Description Calculation 3"));
        end;

        //Calculation 4
        if CalculationHeader_PT."Create Sales Price Calc 4" then begin
            CalculationLine_LT.SetFilter("Calculation 4", '>%1', 0);
            if CalculationLine_LT.FindSet(false, false) then begin
                repeat
                    CustomerPriceGroup_LT.Get(CalculationLine_LT."Sales Code");
                    InsertSalesPrice(CalculationHeader_PT."Item No.",
                                     CalculationLine_LT."Sales Type",
                                     CalculationLine_LT."Sales Code",
                                     CalculationHeader_PT."Start Date for Sales Price",
                                     CustomerPriceGroup_LT."BET FN Currency Code",
                                     CalculationLine_LT."Calculation 4",
                                     CalculationLine_LT."No.",
                                     CalculationLine_LT."Line No.",
                                     CalculationLine_LT.SystemId
                                      );
                until CalculationLine_LT.Next() = 0;
                // Message(SalesPriceForTypeCreatedMsg, CalculationHeader_PT."Description Calculation 4");
                ShowNotification(StrSubstNo(SalesPriceForTypeCreatedMsg, CalculationHeader_PT."Description Calculation 4"));
            end else
                // Message(NoSalesPriceFoundErr, CalculationHeader_PT."Description Calculation 4");
                ShowNotification(StrSubstNo(NoSalesPriceFoundErr, CalculationHeader_PT."Description Calculation 4"));
        end;

        //Calculation 5
        if CalculationHeader_PT."Create Sales Price Calc 5" then begin
            CalculationLine_LT.SetFilter("Calculation 5", '>%1', 0);
            if CalculationLine_LT.FindSet(false, false) then begin
                repeat
                    CustomerPriceGroup_LT.Get(CalculationLine_LT."Sales Code");
                    InsertSalesPrice(CalculationHeader_PT."Item No.",
                                     CalculationLine_LT."Sales Type",
                                     CalculationLine_LT."Sales Code",
                                     CalculationHeader_PT."Start Date for Sales Price",
                                     CustomerPriceGroup_LT."BET FN Currency Code",
                                     CalculationLine_LT."Calculation 5",
                                     CalculationLine_LT."No.",
                                     CalculationLine_LT."Line No.",
                                     CalculationLine_LT.SystemId
                                      );
                until CalculationLine_LT.Next() = 0;
                // Message(SalesPriceForTypeCreatedMsg, CalculationHeader_PT."Description Calculation 5");
                ShowNotification(StrSubstNo(SalesPriceForTypeCreatedMsg, CalculationHeader_PT."Description Calculation 5"));
            end else
                // Message(NoSalesPriceFoundErr, CalculationHeader_PT."Description Calculation 5");
                ShowNotification(StrSubstNo(NoSalesPriceFoundErr, CalculationHeader_PT."Description Calculation 5"));
        end;
    end;

    local procedure InsertSalesPrice(ItemNo: Code[20]; SalesPriceType: Enum "Sales Price Type"; SalesCode: Code[20]; StartDate: Date; Currency: Code[10]; UnitPrice: Decimal; SourceDocumentNo: Code[20]; SourceLineNo: Integer; SourceGuid: Guid)
    var
        PriceCalculationMgt: Codeunit "Price Calculation Mgt.";
    begin
        if PriceCalculationMgt.IsExtendedPriceCalculationEnabled() then begin
            InsertSalesPriceV16(ItemNo, SalesPriceType, SalesCode, StartDate, Currency, UnitPrice, SourceDocumentNo, SourceLineNo, SourceGuid);
        end else begin
            InsertSalesPriceV15(ItemNo, SalesPriceType, SalesCode, StartDate, Currency, UnitPrice);
        end;
    end;

    local procedure InsertSalesPriceV16(ItemNo: Code[20]; SalesPriceType: Enum "Sales Price Type"; SalesCode: Code[20];
                                                                              StartDate: Date;
                                                                              Currency: Code[10];
                                                                              UnitPrice: Decimal; SourceDocumentNo: Code[20]; SourceLineNo: Integer; SourceGuid: Guid)
    var
        PriceListHeader: Record "Price List Header";
        PriceListLine: Record "Price List Line";
        BETFNHelpersPriceCalc: Codeunit "BET FN Helpers - Price Calc";
        NullGuid: Guid;
        NextLineNo: Integer;
        Description: Text[250];
        PriceSourceType: Enum "Price Source Type";
    begin
        PriceSourceType := BETFNHelpersPriceCalc.SalesTypeToPriceSourceType(SalesPriceType);

        PriceListLine.Reset();
        PriceListLine.SetRange("Price Type", PriceListLine."Price Type"::Sale);
        PriceListLine.SetRange("Source Type", PriceSourceType);
        PriceListLine.SetRange("Source No.", SalesCode);
        PriceListLine.SetRange("Asset Type", PriceListLine."Asset Type"::Item);
        PriceListLine.SetRange("Asset No.", ItemNo);
        PriceListLine.SetRange("Starting Date", StartDate);
        PriceListLine.SetRange("Currency Code", Currency);
        PriceListLine.SetRange(Status, PriceListLine.Status::Active);
        PriceListLine.LockTable();
        if PriceListLine.FindFirst() then begin
            PriceListLine.Delete(true);
        end;

        CreateSalesPriceListHeader(PriceListHeader);
        CreateSalesPriceListLine(PriceListHeader, ItemNo, '', '', Currency, PriceSourceType, SalesCode, StartDate, UnitPrice, UnitPrice, Enum::"BET FN Price List Source Type"::Calculation, SourceDocumentNo, SourceLineNo, SourceGuid);

    end;

    local procedure CreateSalesPriceListHeader(var PriceListHeader: Record "Price List Header")
    var
        PriceListManagement: Codeunit "Price List Management";
        IsHandled: Boolean;
        DefaultPriceListCode: Code[20];
        PriceListMissingErr: Label 'Price List %1 does not exist. Please update the default code in %2.', Comment = '%1 price list no., %2 setup table name.';
    begin
        IsHandled := false;
        OnBeforeCreateSalesPriceListHeader(PriceListHeader, IsHandled);
        if IsHandled then
            exit;

        // Get default price header
        DefaultPriceListCode := PriceListManagement.GetDefaultPriceListCode(PriceListHeader."Price Type"::Sale, PriceListHeader."Source Group"::Customer, true);
        if not PriceListHeader.Get(DefaultPriceListCode) then
            Error(PriceListMissingErr);
    end;

    local procedure CreateSalesPriceListLine(PriceListHeader: Record "Price List Header"; ItemNo: Code[20]; VariantCode: Code[10]; UOMCode: Code[10]; CurrencyCode: Code[10]; PriceSourceType: Enum "Price Source Type"; SourceNo: Code[20];
                                                                                                                                                                                                   StartingDate: Date;
                                                                                                                                                                                                   GrSalesPrice: Decimal;
                                                                                                                                                                                                   SuggestedRetailPrice: Decimal;
                                                                                                                                                                                                   BETFNSourceType: Enum "BET FN Price List Source Type";
                                                                                                                                                                                                   BETFNSourceNo: Code[20];
                                                                                                                                                                                                   BETFNSourceLineNo: Integer;
                                                                                                                                                                                                   BETFNSourceId: Guid)
    var
        CustomerPriceGroup: Record "Customer Price Group";
        Customer: Record Customer;
        PriceListLine: Record "Price List Line";
        BETFNHelpersPriceCalc: Codeunit "BET FN Helpers - Price Calc";
        IsHandled: Boolean;
        PriceIncludesVAT: Boolean;
        NextLineNo: Integer;
        Description: Text[250];
    begin
        IsHandled := false;
        OnBeforeCreateSalesPriceListLine(PriceListHeader, ItemNo, VariantCode, UOMCode, CurrencyCode, PriceSourceType, SourceNo, StartingDate, GrSalesPrice, SuggestedRetailPrice);
        if IsHandled then
            exit;

        case PriceSourceType of
            PriceSourceType::"Customer Price Group":
                begin
                    CustomerPriceGroup.Get(PriceListHeader."Source No.");
                    PriceIncludesVAT := CustomerPriceGroup."Price Includes VAT";
                end;
            PriceSourceType::Customer:
                begin
                    Customer.Get(PriceListHeader."Source No.");
                    PriceIncludesVAT := Customer."Prices Including VAT";
                end;
        end;

        BETFNHelpersPriceCalc.CreatePriceListLine(PriceListLine,
                                NextLineNo, // LineNo = 0
                                PriceListHeader.Code, // PriceListCode
                                PriceListHeader."Price Type", // PriceType
                                PriceSourceType, // SourceType
                                '', // ParentSourceNo
                                SourceNo, // SourceNo
                                PriceListLine."Amount Type"::Price, // AmountType
                                PriceListLine."Asset Type"::Item, // AssetType
                                ItemNo, // AssetNo
                                VariantCode, // VariantCode
                                StartingDate, // StartingDate
                                0D, // EndingDate
                                GrSalesPrice, // PriceValue
                                0, // DiscountValue
                                PriceListHeader.Status,
                                CurrencyCode, // CurrencyCode
                                UOMCode, // Unit of Measure Code
                                SuggestedRetailPrice, // Suggested Retail Price
                                PriceIncludesVAT, // Price Including VAT
                                BETFNSourceType, // BET FN Source Type
                                BETFNSourceNo, // BET FN Source No
                                BETFNSourceLineNo, // BET FN Source Line No
                                BETFNSourceId // BET FN Source ID
                                );
    end;

    local procedure InsertSalesPriceV15(ItemNo_P: Code[20]; SalesType_P: Enum "Sales Price Type"; SalesCode_P: Code[20];
                                                                             Start_P: Date;
                                                                             Currency_P: Code[10];
                                                                             UnitPrice_P: Decimal)
    var
        SalesPrice_LT: Record "Sales Price";
    begin

        if SalesPrice_LT.Get(ItemNo_P,
                             SalesType_P,
                             SalesCode_P,
                             Start_P,
                             Currency_P,
                             '',
                             '',
                             0)
        then
            SalesPrice_LT.Delete(true);

        SalesPrice_LT.Init();
        SalesPrice_LT.Validate("Item No.", ItemNo_P);
        SalesPrice_LT."Sales Type" := SalesType_P;
        SalesPrice_LT.Validate("Sales Code", SalesCode_P);
        SalesPrice_LT."Starting Date" := Start_P;
        SalesPrice_LT."Currency Code" := Currency_P;
        SalesPrice_LT."Variant Code" := '';
        SalesPrice_LT."Unit of Measure Code" := '';
        SalesPrice_LT."Minimum Quantity" := 0;
        SalesPrice_LT."Unit Price" := UnitPrice_P;
        SalesPrice_LT.Insert(true);
    end;

    local procedure FindPurchasePrice(VendorNo: Code[20]; ItemNo: Code[20]; CurrencyCode: Code[10]): Decimal
    var
        PriceCalculationMgt: Codeunit "Price Calculation Mgt.";
    begin
        if PriceCalculationMgt.IsExtendedPriceCalculationEnabled() then begin
            exit(FindPurchasePriceV16(VendorNo, ItemNo, CurrencyCode));
        end else begin
            exit(FindPurchasePriceV15(VendorNo, ItemNo, CurrencyCode));
        end;
    end;

    [Obsolete('Replaced by the new implementation (V16) of price calculation.', '24.08.2021 BE-Fashion 18.3')]
    local procedure FindPurchasePriceV15(VendorNo: Code[20]; ItemNo: Code[20]; CurrencyCode: Code[10]): Decimal
    var
        PurchPriceFind_CT: Codeunit "Purch. Price Calc. Mgt.";
        TempPurchPrice_LT: Record "Purchase Price" temporary;
    begin
        PurchPriceFind_CT.FindPurchPrice(TempPurchPrice_LT,
          VendorNo,                         // VendorNo
         ItemNo,  // ItemNo
          '',                               // VariantCode
          '',                               // UOM
          CurrencyCode,          // CurrencyCode
          WorkDate(),                         // StartingDate
          true);                            // ShowAll
        if TempPurchPrice_LT.FindFirst() then begin
            exit(TempPurchPrice_LT."Direct Unit Cost");
        end;
    end;

    local procedure FindPurchasePriceV16(VendorNo: Code[20]; ItemNo: Code[20]; CurrencyCode: Code[10]): Decimal
    var
        BETFNPurchasePrCalcFuncs: Codeunit "BET FN Purchase Pr Calc Funcs";
    begin
        exit(BETFNPurchasePrCalcFuncs.GetPurchasePriceV16(VendorNo, ItemNo, '', CurrencyCode, WorkDate(), '', ''));
    end;

    local procedure ShowNotification(Message: Text)
    var
        MyNotification: Notification;
    begin
        MyNotification.Message := Message;
        MyNotification.Scope := NotificationScope::LocalScope;
        MyNotification.Send();
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreateSalesPriceListLine(PriceListHeader: Record "Price List Header"; ItemNo: Code[20]; VariantCode: Code[10]; UOMCode: Code[10]; CurrencyCode: Code[10]; PriceSourceType: Enum "Price Source Type"; SourceNo: Code[20];
                                                                                                                                                                                                           StartingDate: Date;
                                                                                                                                                                                                           GrSalesPrice: Decimal;
                                                                                                                                                                                                           SuggestedRetailPrice: Decimal);
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreateSalesPriceListHeader(var PriceListHeader: Record "Price List Header"; var IsHandled: Boolean);
    begin
    end;
}

