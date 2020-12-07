/// <summary>
/// [calculation]
/// Modules: 
/// </summary>
page 5138674 "BET FN Calculation Lines Subp"
{
    // BEDAV SF 18.07.16 #682 Felder eingeblendet

    AutoSplitKey = true;
    Caption = 'Lines';
    DeleteAllowed = false;
    PageType = ListPart;
    SourceTable = "BET FN Calculation Line";

    layout
    {
        area(content)
        {
            repeater(Control1000000000)
            {
                ShowCaption = false;
                field("Row No."; "Row No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Row No.';
                    Caption = 'Line no.';
                    Style = Strong;
                    StyleExpr = "Row No.Emphasize";
                }
                field("Row Description"; "Row Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Row Description.';
                    Caption = 'Line Description';
                    Style = Strong;
                    StyleExpr = "Row DescriptionEmphasize";
                }
                field(Totaling; Totaling)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Totaling.';
                    Caption = 'Summary';
                    Style = Strong;
                    StyleExpr = TotalingEmphasize;
                }
                field("Comment from Template"; "Comment from Template")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Comment from Template.';
                    Caption = 'Comment from template';
                    Visible = false;
                }
                field("Calculation 1"; "Calculation 1")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Calculation 1.';
                    BlankZero = true;
                    CaptionClass = CalculationCaption[1];
                    Editable = "Calculation 1Editable";
                    Style = Attention;
                    StyleExpr = "Calculation 1Attention";

                    trigger OnValidate()
                    begin
                        Calculation1OnAfterValidate();
                    end;
                }
                field("Calculation 2"; "Calculation 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Calculation 2.';
                    BlankZero = true;
                    CaptionClass = CalculationCaption[2];
                    Editable = "Calculation 2Editable";
                    Style = Attention;
                    StyleExpr = "Calculation 2Attention";

                    trigger OnValidate()
                    begin
                        Calculation2OnAfterValidate();
                    end;
                }
                field("Calculation 3"; "Calculation 3")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Calculation 3.';
                    BlankZero = true;
                    CaptionClass = CalculationCaption[3];
                    Editable = "Calculation 3Editable";
                    Style = Attention;
                    StyleExpr = "Calculation 3Attention";

                    trigger OnValidate()
                    begin
                        Calculation3OnAfterValidate();
                    end;
                }
                field("Calculation 4"; "Calculation 4")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Calculation 4.';
                    BlankZero = true;
                    CaptionClass = CalculationCaption[4];
                    Editable = "Calculation 4Editable";
                    Style = Attention;
                    StyleExpr = "Calculation 4Attention";
                    Visible = false;

                    trigger OnValidate()
                    begin
                        Calculation4OnAfterValidate();
                    end;
                }
                field("Calculation 5"; "Calculation 5")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Calculation 5.';
                    BlankZero = true;
                    CaptionClass = CalculationCaption[5];
                    Editable = "Calculation 5Editable";
                    Style = Attention;
                    StyleExpr = "Calculation 5Attention";
                    Visible = false;

                    trigger OnValidate()
                    begin
                        Calculation5OnAfterValidate();
                    end;
                }
                field(Uncalculated; Uncalculated)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Uncalculated.';
                    Caption = 'Warning';
                    Editable = false;
                }
                field("Line Type"; "Line Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Line Type.';
                    Style = Strong;
                    StyleExpr = "Line TypeEmphasize";
                }
                field("Amount / %"; "Amount / %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Amount / %.';
                    BlankZero = true;
                    Caption = 'Amount / %';
                    Style = Strong;
                    StyleExpr = "Amount / %Emphasize";
                }
                field(Currency; Currency)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Currency.';
                    Caption = 'Currency';

                    trigger OnValidate()
                    begin
                        CurrencyOnAfterValidate();
                    end;
                }
                field("Currency Factor"; "Currency Factor")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Currency Factor.';
                    BlankZero = true;
                    Caption = 'Currency rate';

                    trigger OnValidate()
                    begin
                        CurrencyFactorOnAfterValidate();
                    end;
                }
                field("Target Value"; "Target Value")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Target Value.';
                    BlankZero = true;
                }
                field("Target Value Comment"; "Target Value Comment")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Target Value Comment.';
                    Style = Strong;
                    StyleExpr = "Target Value CommentEmphasize";
                }
                field("Sales Type"; "Sales Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sales Type.';
                }
                field("Sales Code"; "Sales Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sales Code.';
                }
                field("For Calc.List is Purch Price"; "For Calc.List is Purch Price")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the For Calc.List is Purch Price.';
                }
                field("For Calc.List is Sales Price"; "For Calc.List is Sales Price")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the For Calc.List is Sales Price.';
                }
                field("For Calc.List is GrSales Price"; "For Calc.List is GrSales Price")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the For Calc.List is GrSales Price.';
                }
                field("For Calc.List is Margin"; "For Calc.List is Margin")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the For Calc.List is Margin.';
                }
            }
        }
    }

    actions
    {
    }

    trigger OnAfterGetRecord()
    begin
        if "Line Type" in ["Line Type"::"Manueller Betrag",
          "Line Type"::"Manuelle %",
          "Line Type"::Ausgangswert]
        then begin
            "Calculation 1Editable" := true;
            "Calculation 2Editable" := true;
            "Calculation 3Editable" := true;
            "Calculation 4Editable" := true;
            "Calculation 5Editable" := true;
        end else begin
            "Calculation 1Editable" := false;
            "Calculation 2Editable" := false;
            "Calculation 3Editable" := false;
            "Calculation 4Editable" := false;
            "Calculation 5Editable" := false;
        end;
        ShowCaption();
        SetEditable();
        RowNoOnFormat();
        RowDescriptionOnFormat();
        TotalingOnFormat();
        Calculation1OnFormat();
        Calculation2OnFormat();
        Calculation3OnFormat();
        Calculation4OnFormat();
        Calculation5OnFormat();
        LineTypeOnFormat();
        Amount37OnFormat();
        TargetValueCommentOnFormat();
    end;

    trigger OnInit()
    begin
        "Calculation 5Editable" := true;
        "Calculation 4Editable" := true;
        "Calculation 3Editable" := true;
        "Calculation 2Editable" := true;
        "Calculation 1Editable" := true;
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        SetEditable();
    end;

    var
        CalculationCaption: array[5] of Text[30];
        [InDataSet]
        "Calculation 1Editable": Boolean;
        [InDataSet]
        "Calculation 2Editable": Boolean;
        [InDataSet]
        "Calculation 3Editable": Boolean;
        [InDataSet]
        "Calculation 4Editable": Boolean;
        [InDataSet]
        "Calculation 5Editable": Boolean;
        [InDataSet]
        "Row No.Attention": Boolean;
        [InDataSet]
        "Row No.Emphasize": Boolean;
        [InDataSet]
        "Row DescriptionAttention": Boolean;
        [InDataSet]
        "Row DescriptionEmphasize": Boolean;
        [InDataSet]
        TotalingAttention: Boolean;
        [InDataSet]
        TotalingEmphasize: Boolean;
        [InDataSet]
        "Calculation 1Attention": Boolean;
        [InDataSet]
        "Calculation 2Attention": Boolean;
        [InDataSet]
        "Calculation 3Attention": Boolean;
        [InDataSet]
        "Calculation 4Attention": Boolean;
        [InDataSet]
        "Calculation 5Attention": Boolean;
        [InDataSet]
        "Line TypeAttention": Boolean;
        [InDataSet]
        "Line TypeEmphasize": Boolean;
        [InDataSet]
        "Amount / %Attention": Boolean;
        [InDataSet]
        "Amount / %Emphasize": Boolean;
        [InDataSet]
        "Target Value CommentAttention": Boolean;
        [InDataSet]
        "Target Value CommentEmphasize": Boolean;

    procedure ShowCaption()
    var
        CalcHeader_LT: Record "BET FN Calculation Header";
    begin
        if CalcHeader_LT.Get("No.") then begin
            CalculationCaption[1] := '12,' + CalcHeader_LT."Description Calculation 1" + ',1';
            CalculationCaption[2] := '12,' + CalcHeader_LT."Description Calculation 2" + ',1';
            CalculationCaption[3] := '12,' + CalcHeader_LT."Description Calculation 3" + ',1';
            CalculationCaption[4] := '12,' + CalcHeader_LT."Description Calculation 4" + ',1';
            CalculationCaption[5] := '12,' + CalcHeader_LT."Description Calculation 5" + ',1';
        end;
    end;

    procedure SetUncalculatedFromForm()
    var
        CalculationMgt_LC: Codeunit "BET FN Calculation Mgt";
    begin
        Get("No.", "Line No.");
        CalculationMgt_LC.SetUncalculated(Rec, false);
    end;

    local procedure SetEditable()
    var
        CalculationHeader_LT: Record "BET FN Calculation Header";
    begin
        xRec := Rec;
        if CalculationHeader_LT.Get("No.") then
            if CalculationHeader_LT.Status = CalculationHeader_LT.Status::Preparation then
                CurrPage.Editable(true)
            else
                CurrPage.Editable(false);
    end;

    local procedure Calculation1OnAfterValidate()
    begin
        CurrPage.Update();
    end;

    local procedure Calculation2OnAfterValidate()
    begin
        CurrPage.Update();
    end;

    local procedure Calculation3OnAfterValidate()
    begin
        CurrPage.Update();
    end;

    local procedure Calculation4OnAfterValidate()
    begin
        CurrPage.Update();
    end;

    local procedure Calculation5OnAfterValidate()
    begin
        CurrPage.Update();
    end;

    local procedure CurrencyOnAfterValidate()
    begin
        CurrPage.Update();
    end;

    local procedure CurrencyFactorOnAfterValidate()
    begin
        CurrPage.Update();
    end;

    local procedure RowNoOnFormat()
    begin
        if "Line Type" in ["Line Type"::"Ergebnis Betrag", "Line Type"::"Ergebnis %"] then
            "Row No.Emphasize" := true
        else
            "Row No.Emphasize" := false;

        case "Line Type" of
            "Line Type"::"Manueller Betrag":
                "Row No.Attention" := true;
            "Line Type"::"Manuelle %":
                "Row No.Attention" := true;
            "Line Type"::Ausgangswert:
                ;
            else
                "Row No.Attention" := false;
        end;
    end;

    local procedure RowDescriptionOnFormat()
    begin
        if "Line Type" in ["Line Type"::"Ergebnis Betrag", "Line Type"::"Ergebnis %"] then
            "Row DescriptionEmphasize" := true
        else
            "Row DescriptionEmphasize" := false;

        case "Line Type" of
            "Line Type"::"Manueller Betrag":
                "Row DescriptionAttention" := true;
            "Line Type"::"Manuelle %":
                "Row DescriptionAttention" := true;
            "Line Type"::Ausgangswert:
                ;
            else
                "Row DescriptionAttention" := false;
        end;
    end;

    local procedure TotalingOnFormat()
    begin
        if "Line Type" in ["Line Type"::"Ergebnis Betrag", "Line Type"::"Ergebnis %"] then
            TotalingEmphasize := true
        else
            TotalingEmphasize := false;

        if "Line Type" in ["Line Type"::"Manueller Betrag", "Line Type"::"Manuelle %"] then
            TotalingAttention := true
        else
            TotalingAttention := false;
    end;

    local procedure Calculation1OnFormat()
    begin
        case "Line Type" of
            "Line Type"::"Manueller Betrag":
                "Calculation 1Attention" := true;
            "Line Type"::"Manuelle %":
                "Calculation 1Attention" := true;
            "Line Type"::Ausgangswert:
                ;
            else
                "Calculation 1Attention" := false;
        end;
    end;

    local procedure Calculation2OnFormat()
    begin
        case "Line Type" of
            "Line Type"::"Manueller Betrag":
                "Calculation 2Attention" := true;
            "Line Type"::"Manuelle %":
                "Calculation 2Attention" := true;
            "Line Type"::Ausgangswert:
                ;
            else
                "Calculation 2Attention" := false;
        end;
    end;

    local procedure Calculation3OnFormat()
    begin
        case "Line Type" of
            "Line Type"::"Manueller Betrag":
                "Calculation 3Attention" := true;
            "Line Type"::"Manuelle %":
                "Calculation 3Attention" := true;
            "Line Type"::Ausgangswert:
                ;
            else
                "Calculation 3Attention" := false;
        end;
    end;

    local procedure Calculation4OnFormat()
    begin
        case "Line Type" of
            "Line Type"::"Manueller Betrag":
                "Calculation 4Attention" := true;
            "Line Type"::"Manuelle %":
                "Calculation 4Attention" := true;
            "Line Type"::Ausgangswert:
                ;
            else
                "Calculation 4Attention" := false;
        end;
    end;

    local procedure Calculation5OnFormat()
    begin
        case "Line Type" of
            "Line Type"::"Manueller Betrag":
                "Calculation 5Attention" := true;
            "Line Type"::"Manuelle %":
                "Calculation 5Attention" := true;
            "Line Type"::Ausgangswert:
                ;
            else
                "Calculation 5Attention" := false;
        end;
    end;

    local procedure LineTypeOnFormat()
    begin
        if "Line Type" in ["Line Type"::"Ergebnis Betrag", "Line Type"::"Ergebnis %"] then
            "Line TypeEmphasize" := true
        else
            "Line TypeEmphasize" := false;

        case "Line Type" of
            "Line Type"::"Manueller Betrag":
                "Line TypeAttention" := true;
            "Line Type"::"Manuelle %":
                "Line TypeAttention" := true;
            "Line Type"::Ausgangswert:
                ;
            else
                "Line TypeAttention" := false;
        end;
    end;

    local procedure Amount37OnFormat()
    begin
        if "Line Type" in ["Line Type"::"Ergebnis Betrag", "Line Type"::"Ergebnis %"] then
            "Amount / %Emphasize" := true
        else
            "Amount / %Emphasize" := false;

        case "Line Type" of
            "Line Type"::"Manueller Betrag":
                "Amount / %Attention" := true;
            "Line Type"::"Manuelle %":
                "Amount / %Attention" := true;
            "Line Type"::Ausgangswert:
                ;
            else
                "Amount / %Attention" := false;
        end;
    end;

    local procedure TargetValueCommentOnFormat()
    begin
        "Target Value CommentEmphasize" := true;
        "Target Value CommentAttention" := true;
    end;
}

