/// <summary>
/// [calculation]
/// Modules: 
/// </summary>
table 5138667 "BET FN Calculation Line"
{
    // BEDAV SF 18.07.16 new fields 300..305 #682
    // SKe 24.08.2021 - #15228 rename Sales Type/Sales Code to Applies-to.

    Caption = 'Calculation Line';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "No."; Code[20])
        {
            Caption = 'Document No.';
            Editable = false;
        }
        field(2; "Line No."; Integer)
        {
            Caption = 'Line No.';
            Editable = false;
        }
        field(3; "Row No."; Code[10])
        {
            Caption = 'Row No.';
            Editable = false;
            ToolTip = 'Specifies the Row No.';
            trigger OnValidate()
            var
                CalcLine_LT: Record "BET FN Calculation Line";
                RowNrAlreadyExistsErr: Label 'The row no. already exists in line %1.', Comment = '%1';
            begin
                if xRec."Row No." <> "Row No." then begin
                    CalcLine_LT.Reset();
                    CalcLine_LT.SetRange("No.", "No.");
                    CalcLine_LT.SetRange("Row No.", "Row No.");
                    if not CalcLine_LT.IsEmpty then
                        Error(RowNrAlreadyExistsErr, CalcLine_LT."Line No.");
                end;

                CalcMgt_GC.ResetAmounts(Rec);
            end;
        }
        field(4; "Row Description"; Text[250])
        {
            Caption = 'Row Description';
            Editable = false;
            ToolTip = 'Specifies the Row Description.';
        }
        field(7; "Amount / %"; Decimal)
        {
            Caption = 'Amount / %';
            Editable = false;
            ToolTip = 'Specifies the Amount / %.';
            trigger OnValidate()
            begin
                CalcMgt_GC.ResetAmounts(Rec);
            end;
        }
        field(8; Currency; Code[10])
        {
            Caption = 'Currency Code';
            Editable = false;
            TableRelation = Currency;
            ToolTip = 'Specifies the Currency.';
            trigger OnValidate()
            begin
                CalcMgt_GC.ResetAmounts(Rec);

                if Currency = '' then
                    "Currency Factor" := 0;
            end;
        }
        field(9; "Currency Factor"; Decimal)
        {
            Caption = 'Currency Factor';
            Editable = false;
            ToolTip = 'Specifies the Currency Factor.';
            trigger OnValidate()
            begin
                CalcMgt_GC.ResetAmounts(Rec);
            end;
        }
        field(12; "Target Value"; Decimal)
        {
            Caption = 'Target Value';
            Editable = false;
            ToolTip = 'Specifies the Target Value.';
        }
        field(13; "Target Value Comment"; Text[250])
        {
            Caption = 'Target Value Comment';
            Editable = false;
            ToolTip = 'Specifies the Target Value Comment.';
        }
        field(14; "Comment from Template"; Text[250])
        {
            Caption = 'Comment from Template';
            Editable = false;
            ToolTip = 'Specifies the Comment from Template.';
        }
        field(20; "Line Type"; Option)
        {
            Caption = 'Line Type';
            Editable = false;
            OptionCaption = 'Text,Start Value,Manual Amount,Manual %,Surcharge Amount,Surcharge %,Result Amount,Result %';
            OptionMembers = Text,Ausgangswert,"Manueller Betrag","Manuelle %","Zuschlag Betrag","Zuschlag %","Ergebnis Betrag","Ergebnis %";
            ToolTip = 'Specifies the Line Type.';
        }
        field(21; Uncalculated; Boolean)
        {
            Caption = 'Uncalculated';
            ToolTip = 'Specifies the Uncalculated.';
        }
        field(100; Totaling; Text[250])
        {
            Caption = 'Totaling';
            Editable = false;
            ToolTip = 'Specifies the Totaling.';
            //This property is currently not supported
            //TestTableRelation = false;
            //The property 'ValidateTableRelation' can only be set if the property 'TableRelation' is set
            //ValidateTableRelation = false;

            trigger OnValidate()
            begin
                CalcMgt_GC.ResetAmounts(Rec);
            end;
        }
        field(200; "Calculation 1"; Decimal)
        {
            Caption = 'Calculation 1';
            ToolTip = 'Specifies the Calculation 1.';
            trigger OnValidate()
            begin
                CalcMgt_GC.SetUncalculated(Rec, true);
            end;
        }
        field(201; "Calculation 2"; Decimal)
        {
            Caption = 'Calculation 2';
            ToolTip = 'Specifies the Calculation 2.';
            trigger OnValidate()
            begin
                CalcMgt_GC.SetUncalculated(Rec, true);
            end;
        }
        field(202; "Calculation 3"; Decimal)
        {
            Caption = 'Calculation 3';
            ToolTip = 'Specifies the Calculation 3.';
            trigger OnValidate()
            begin
                CalcMgt_GC.SetUncalculated(Rec, true);
            end;
        }
        field(203; "Calculation 4"; Decimal)
        {
            Caption = 'Calculation 4';
            ToolTip = 'Specifies the Calculation 4.';
            trigger OnValidate()
            begin
                CalcMgt_GC.SetUncalculated(Rec, true);
            end;
        }
        field(204; "Calculation 5"; Decimal)
        {
            Caption = 'Calculation 5';
            ToolTip = 'Specifies the Calculation 5.';
            trigger OnValidate()
            begin
                CalcMgt_GC.SetUncalculated(Rec, true);
            end;
        }
        field(300; "Sales Type"; Enum "Sales Price Type")
        {
            Caption = 'Applies-to Type';
            Description = 'BEDAV SF 18.07.16';
            ToolTip = 'Specifies the Sales Type.';
            trigger OnValidate()
            begin
                if "Sales Type" <> xRec."Sales Type" then
                    Validate("Sales Code", '');
            end;
        }
        field(301; "Sales Code"; Code[20])
        {
            Caption = 'Applies-to No.';
            Description = 'BEDAV SF 18.07.16';
            TableRelation = if ("Sales Type" = const("Customer Price Group")) "Customer Price Group"
            else
            if ("Sales Type" = const(Customer)) Customer
            else
            if ("Sales Type" = const(Campaign)) Campaign;
            ToolTip = 'Specifies the Sales Code.';
        }
        field(302; "For Calc.List is Purch Price"; Boolean)
        {
            Caption = 'For Calc.List is Purchase Price';
            Description = 'BEDAV SF 18.07.16';
            ToolTip = 'Specifies the For Calc.List is Purch Price.';
        }
        field(303; "For Calc.List is Sales Price"; Boolean)
        {
            Caption = 'For Calc.List is Sales Price';
            Description = 'BEDAV SF 18.07.16';
            ToolTip = 'Specifies the For Calc.List is Sales Price.';
        }
        field(304; "For Calc.List is GrSales Price"; Boolean)
        {
            Caption = 'For Calc.List is Gross Sales Price';
            Description = 'BEDAV SF 18.07.16';
            ToolTip = 'Specifies the For Calc.List is GrSales Price.';
        }
        field(305; "For Calc.List is Margin"; Boolean)
        {
            Caption = 'For Calc.List is Margin';
            Description = 'BEDAV SF 18.07.16';
            ToolTip = 'Specifies the For Calc.List is Margin.';
        }
    }

    keys
    {
        key(Key1; "No.", "Line No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    trigger OnRename()
    var
        RenameNotAllowedErr: Label 'Rename not allowed.';
    begin
        Error(RenameNotAllowedErr);
    end;

    var
        CalcMgt_GC: Codeunit "BET FN Calculation Mgt";

    procedure CheckFormula(Formula_P: Code[80])
    var
        HasOperator_L: Boolean;
        i_L: Integer;
        ParenthesesLevel_L: Integer;
        MoreLeftThanRightParenthesesErr: Label 'There are more left parentheses than right parentheses.';
        MoreRightThanLeftParenthesesErr: Label 'There are more right parentheses than left parentheses.';
        OperandMissingErr: Label 'There is an operand missing after position %1.', Comment = '%1';
        ParenthesisMisplacedErr: Label 'The parenthesis at position %1 is misplaced.', Comment = '%1';
        YouCannotHaveTwoConsecutiveOperatorsErr: Label 'You cannot have two consecutive operators. The error occurred at position %1.', Comment = '%1';
    begin
        ParenthesesLevel_L := 0;
        for i_L := 1 to StrLen(Formula_P) do begin
            if Formula_P[i_L] = '(' then
                ParenthesesLevel_L := ParenthesesLevel_L + 1
            else
                if Formula_P[i_L] = ')' then
                    ParenthesesLevel_L := ParenthesesLevel_L - 1;
            if ParenthesesLevel_L < 0 then
                Error(ParenthesisMisplacedErr, i_L);
            if Formula_P[i_L] in ['+', '-', '*', '/', '^'] then begin
                if HasOperator_L then
                    Error(YouCannotHaveTwoConsecutiveOperatorsErr, i_L)
                else
                    HasOperator_L := true;
                if i_L = StrLen(Formula_P) then
                    Error(OperandMissingErr, i_L)
                else
                    if Formula_P[i_L + 1] = ')' then
                        Error(OperandMissingErr, i_L);
            end else
                HasOperator_L := false;
        end;
        if ParenthesesLevel_L > 0 then
            Error(MoreLeftThanRightParenthesesErr)
        else
            if ParenthesesLevel_L < 0 then
                Error(MoreRightThanLeftParenthesesErr);
    end;
}

