/// <summary>
/// [calculation]
/// Modules: 
/// </summary>
page 5138677 "BET FN Calculation Template Ln"
{
    // BEDAV SF 18.07.16 #682 Felder eingeblendet

    AutoSplitKey = true;
    Caption = 'Calculation Template Line';
    PageType = ListPart;
    SourceTable = "BET FN Calculation Template Ln";

    layout
    {
        area(content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field("Row No."; Rec."Row No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Row No.';
                    Style = Strong;
                    StyleExpr = "Row No.Emphasize";
                }
                field("Row Description"; Rec."Row Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Row Description.';
                    Style = Strong;
                    StyleExpr = "Row DescriptionEmphasize";
                }
                field(Totaling; Rec.Totaling)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Totaling.';
                    Style = Strong;
                    StyleExpr = TotalingEmphasize;
                }
                field("Template Amount 1"; Rec."Template Amount 1")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Template Amount 1.';
                    BlankZero = true;
                    CaptionClass = CalculationCaption[1];
                    Editable = "Template Amount 1Editable";
                    Style = Attention;
                    StyleExpr = "Template Amount 1Attention";
                }
                field("Template Amount 2"; Rec."Template Amount 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Template Amount 2.';
                    BlankZero = true;
                    CaptionClass = CalculationCaption[2];
                    Editable = "Template Amount 2Editable";
                    Style = Attention;
                    StyleExpr = "Template Amount 2Attention";
                }
                field("Template Amount 3"; Rec."Template Amount 3")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Template Amount 3.';
                    BlankZero = true;
                    CaptionClass = CalculationCaption[3];
                    Editable = "Template Amount 3Editable";
                    Style = Attention;
                    StyleExpr = "Template Amount 3Attention";
                }
                field("Template Amount 4"; Rec."Template Amount 4")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Template Amount 4.';
                    Editable = "Template Amount 4Editable";
                    Style = Attention;
                    StyleExpr = "Template Amount 4Attention";
                    Visible = false;
                }
                field("Template Amount 5"; Rec."Template Amount 5")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Template Amount 5.';
                    Editable = "Template Amount 5Editable";
                    Style = Attention;
                    StyleExpr = "Template Amount 5Attention";
                    Visible = false;
                }
                field("Line Type"; Rec."Line Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Line Type.';
                    Style = Strong;
                    StyleExpr = "Line TypeEmphasize";
                }
                field("Amount / %"; Rec."Amount / %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Amount / %.';
                    BlankZero = true;
                    Editable = "Amount / %Editable";
                    Style = Strong;
                    StyleExpr = "Amount / %Emphasize";
                }
                field(Currency; Rec.Currency)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Currency.';
                    Editable = CurrencyEditable;
                }
                field("Currency Factor"; Rec."Currency Factor")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Currency Factor.';
                    BlankZero = true;
                    Editable = "Currency FactorEditable";
                }
                field("Target Value"; Rec."Target Value")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Target Value.';
                }
                field(Comment; Rec.Comment)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Comment.';
                    MultiLine = true;
                }
                field("Sales Type"; Rec."Sales Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sales Type.';
                }
                field("Sales Code"; Rec."Sales Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sales Code.';
                }
                field("For Calc.List is Purch Price"; Rec."For Calc.List is Purch Price")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the For Calc.List is Purch Price.';
                }
                field("For Calc.List is Sales Price"; Rec."For Calc.List is Sales Price")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the For Calc.List is Sales Price.';
                }
                field("For Calc.List is GrSales Price"; Rec."For Calc.List is GrSales Price")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the For Calc.List is GrSales Price.';
                }
                field("For Calc.List is Margin"; Rec."For Calc.List is Margin")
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
        if Rec."Line Type" in [Rec."Line Type"::"Manual Amount",
          Rec."Line Type"::"Manual %"] then begin
            "Template Amount 1Editable" := true;
            "Template Amount 2Editable" := true;
            "Template Amount 3Editable" := true;
            "Template Amount 4Editable" := true;
            "Template Amount 5Editable" := true;
        end else begin
            "Template Amount 1Editable" := false;
            "Template Amount 2Editable" := false;
            "Template Amount 3Editable" := false;
            "Template Amount 4Editable" := false;
            "Template Amount 5Editable" := false;
        end;

        if (Rec."Line Type" = Rec."Line Type"::"Surcharge Amount") or
          (Rec."Line Type" = Rec."Line Type"::"Surcharge %") then
            "Amount / %Editable" := true
        else
            "Amount / %Editable" := false;

        if Rec."Line Type" <> Rec."Line Type"::"Surcharge Amount" then begin
            CurrencyEditable := false;
            "Currency FactorEditable" := false;
        end else begin
            CurrencyEditable := true;
            "Currency FactorEditable" := true;
        end;
        ShowCaption(Rec);
        RowNoOnFormat();
        RowDescriptionOnFormat();
        TotalingOnFormat();
        TemplateAmount1OnFormat();
        TemplateAmount2OnFormat();
        TemplateAmount3OnFormat();
        TemplateAmount4OnFormat();
        TemplateAmount5OnFormat();
        LineTypeOnFormat();
        Amount37OnFormat();
    end;

    trigger OnInit()
    begin
        "Currency FactorEditable" := true;
        CurrencyEditable := true;
        "Amount / %Editable" := true;
        "Template Amount 5Editable" := true;
        "Template Amount 4Editable" := true;
        "Template Amount 3Editable" := true;
        "Template Amount 2Editable" := true;
        "Template Amount 1Editable" := true;
    end;

    var
        CalculationCaption: array[5] of Text[50];
        CompareOptionLbl: Label 'Compare Option';
        [InDataSet]
        "Template Amount 1Editable": Boolean;
        [InDataSet]
        "Template Amount 2Editable": Boolean;
        [InDataSet]
        "Template Amount 3Editable": Boolean;
        [InDataSet]
        "Template Amount 4Editable": Boolean;
        [InDataSet]
        "Template Amount 5Editable": Boolean;
        [InDataSet]
        "Amount / %Editable": Boolean;
        [InDataSet]
        CurrencyEditable: Boolean;
        [InDataSet]
        "Currency FactorEditable": Boolean;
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
        "Template Amount 1Attention": Boolean;
        [InDataSet]
        "Template Amount 2Attention": Boolean;
        [InDataSet]
        "Template Amount 3Attention": Boolean;
        [InDataSet]
        "Template Amount 4Attention": Boolean;
        [InDataSet]
        "Template Amount 5Attention": Boolean;
        [InDataSet]
        "Line TypeAttention": Boolean;
        [InDataSet]
        "Line TypeEmphasize": Boolean;
        [InDataSet]
        "Amount / %Attention": Boolean;
        [InDataSet]
        "Amount / %Emphasize": Boolean;

    [Scope('OnPrem')]
    procedure ShowCaption(CalcTemplateLine: Record "BET FN Calculation Template Ln")
    var
        CalcTemplateHeader_LT: Record "BET FN Calculation Tmplt Hdr";
    begin
        if CalcTemplateHeader_LT.Get(Rec.Code) then begin
            if CalcTemplateHeader_LT."Description Calculation 1" = '' then
                CalculationCaption[1] := '12,1. ' + CompareOptionLbl
            else
                CalculationCaption[1] := '12,' + CalcTemplateHeader_LT."Description Calculation 1" + ',1';

            if CalcTemplateHeader_LT."Description Calculation 2" = '' then
                CalculationCaption[2] := '12,2. ' + CompareOptionLbl
            else
                CalculationCaption[2] := '12,' + CalcTemplateHeader_LT."Description Calculation 2" + ',1';

            if CalcTemplateHeader_LT."Description Calculation 3" = '' then
                CalculationCaption[3] := '12,3. ' + CompareOptionLbl
            else
                CalculationCaption[3] := '12,' + CalcTemplateHeader_LT."Description Calculation 3" + ',1';

            if CalcTemplateHeader_LT."Description Calculation 4" = '' then
                CalculationCaption[4] := '12,4. ' + CompareOptionLbl
            else
                CalculationCaption[4] := '12,' + CalcTemplateHeader_LT."Description Calculation 4" + ',1';

            if CalcTemplateHeader_LT."Description Calculation 5" = '' then
                CalculationCaption[5] := '12,5. ' + CompareOptionLbl
            else
                CalculationCaption[5] := '12,' + CalcTemplateHeader_LT."Description Calculation 5" + ',1';
        end;
    end;

    local procedure RowNoOnFormat()
    begin
        if Rec."Line Type" in [Rec."Line Type"::"Result Amount", Rec."Line Type"::"Result %"] then
            "Row No.Emphasize" := true
        else
            "Row No.Emphasize" := false;

        case Rec."Line Type" of
            Rec."Line Type"::"Manual Amount":
                "Row No.Attention" := true;
            Rec."Line Type"::"Manual %":
                "Row No.Attention" := true;
            Rec."Line Type"::"Base Value":
                ;
            else
                "Row No.Attention" := false;
        end;
    end;

    local procedure RowDescriptionOnFormat()
    begin
        if Rec."Line Type" in [Rec."Line Type"::"Result Amount", Rec."Line Type"::"Result %"] then
            "Row DescriptionEmphasize" := true
        else
            "Row DescriptionEmphasize" := false;

        case Rec."Line Type" of
            Rec."Line Type"::"Manual Amount":
                "Row DescriptionAttention" := true;
            Rec."Line Type"::"Manual %":
                "Row DescriptionAttention" := true;
            Rec."Line Type"::"Base Value":
                ;
            else
                "Row DescriptionAttention" := false;
        end;
    end;

    local procedure TotalingOnFormat()
    begin
        if Rec."Line Type" in [Rec."Line Type"::"Result Amount", Rec."Line Type"::"Result %"] then
            TotalingEmphasize := true
        else
            TotalingEmphasize := false;

        if Rec."Line Type" in [Rec."Line Type"::"Manual Amount",
          Rec."Line Type"::"Manual %"] then
            TotalingAttention := true
        else
            TotalingAttention := false;
    end;

    local procedure TemplateAmount1OnFormat()
    begin
        case Rec."Line Type" of
            Rec."Line Type"::"Manual Amount":
                "Template Amount 1Attention" := true;
            Rec."Line Type"::"Manual %":
                "Template Amount 1Attention" := true;
            Rec."Line Type"::"Base Value":
                ;
            else
                "Template Amount 1Attention" := false;
        end;
    end;

    local procedure TemplateAmount2OnFormat()
    begin
        case Rec."Line Type" of
            Rec."Line Type"::"Manual Amount":
                "Template Amount 2Attention" := true;
            Rec."Line Type"::"Manual %":
                "Template Amount 2Attention" := true;
            Rec."Line Type"::"Base Value":
                ;
            else
                "Template Amount 2Attention" := false;
        end;
    end;

    local procedure TemplateAmount3OnFormat()
    begin
        case Rec."Line Type" of
            Rec."Line Type"::"Manual Amount":
                "Template Amount 3Attention" := true;
            Rec."Line Type"::"Manual %":
                "Template Amount 3Attention" := true;
            Rec."Line Type"::"Base Value":
                ;
            else
                "Template Amount 3Attention" := false;
        end;
    end;

    local procedure TemplateAmount4OnFormat()
    begin
        case Rec."Line Type" of
            Rec."Line Type"::"Manual Amount":
                "Template Amount 4Attention" := true;
            Rec."Line Type"::"Manual %":
                "Template Amount 4Attention" := true;
            Rec."Line Type"::"Base Value":
                ;
            else
                "Template Amount 4Attention" := false;
        end;
    end;

    local procedure TemplateAmount5OnFormat()
    begin
        case Rec."Line Type" of
            Rec."Line Type"::"Manual Amount":
                "Template Amount 5Attention" := true;
            Rec."Line Type"::"Manual %":
                "Template Amount 5Attention" := true;
            Rec."Line Type"::"Base Value":
                ;
            else
                "Template Amount 5Attention" := false;
        end;
    end;

    local procedure LineTypeOnFormat()
    begin
        if Rec."Line Type" in [Rec."Line Type"::"Result Amount", Rec."Line Type"::"Result %"] then
            "Line TypeEmphasize" := true
        else
            "Line TypeEmphasize" := false;

        case Rec."Line Type" of
            Rec."Line Type"::"Manual Amount":
                "Line TypeAttention" := true;
            Rec."Line Type"::"Manual %":
                "Line TypeAttention" := true;
            Rec."Line Type"::"Base Value":
                ;
            else
                "Line TypeAttention" := false;
        end;
    end;

    local procedure Amount37OnFormat()
    begin
        if Rec."Line Type" in [Rec."Line Type"::"Result Amount", Rec."Line Type"::"Result %"] then
            "Amount / %Emphasize" := true
        else
            "Amount / %Emphasize" := false;

        case Rec."Line Type" of
            Rec."Line Type"::"Manual Amount":
                "Amount / %Attention" := true;
            Rec."Line Type"::"Manual %":
                "Amount / %Attention" := true;
            Rec."Line Type"::"Base Value":
                ;
            else
                "Amount / %Attention" := false;
        end;
    end;
}

