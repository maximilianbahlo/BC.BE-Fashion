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
            DataClassification = CustomerContent;
            Caption = 'Document No.';
            Editable = false;
        }
        field(2; "Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Line No.';
            Editable = false;
        }
        field(3; "Row No."; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Row No.';
            Editable = false;

            trigger OnValidate()
            var
                CalcLine_LT: Record "BET FN Calculation Line";
                RowNrAlreadyExistsErr: Label 'The row no. already exists in line %1.', Comment = '%1';
            begin
                if xRec."Row No." <> "Row No." then begin
                    CalcLine_LT.Reset();
                    CalcLine_LT.SetRange("No.", "No.");
                    CalcLine_LT.SetRange("Row No.", "Row No.");
                    if CalcLine_LT.Find('-') then
                        Error(RowNrAlreadyExistsErr, CalcLine_LT."Line No.");
                end;

                CalcMgt_GC.ResetAmounts(Rec);
            end;
        }
        field(4; "Row Description"; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Row Description';
            Editable = false;
        }
        field(7; "Amount / %"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Amount / %';
            Editable = false;

            trigger OnValidate()
            begin
                CalcMgt_GC.ResetAmounts(Rec);
            end;
        }
        field(8; Currency; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Currency Code';
            Editable = false;
            TableRelation = Currency;

            trigger OnValidate()
            begin
                CalcMgt_GC.ResetAmounts(Rec);

                if Currency = '' then
                    "Currency Factor" := 0;
            end;
        }
        field(9; "Currency Factor"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Currency Factor';
            Editable = false;

            trigger OnValidate()
            begin
                CalcMgt_GC.ResetAmounts(Rec);
            end;
        }
        field(12; "Target Value"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Target Value';
            Editable = false;
        }
        field(13; "Target Value Comment"; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Target Value Comment';
            Editable = false;
        }
        field(14; "Comment from Template"; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Comment from Template';
            Editable = false;
        }
        field(20; "Line Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Line Type';
            Editable = false;
            OptionCaption = 'Text,Start Value,Manual Amount,Manual %,Surcharge Amount,Surcharge %,Result Amount,Result %';
            OptionMembers = Text,Ausgangswert,"Manueller Betrag","Manuelle %","Zuschlag Betrag","Zuschlag %","Ergebnis Betrag","Ergebnis %";
        }
        field(21; Uncalculated; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Uncalculated';
        }
        field(100; Totaling; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Totaling';
            Editable = false;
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
            DataClassification = CustomerContent;
            Caption = 'Calculation 1';

            trigger OnValidate()
            begin
                CalcMgt_GC.SetUncalculated(Rec, true);
            end;
        }
        field(201; "Calculation 2"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Calculation 2';

            trigger OnValidate()
            begin
                CalcMgt_GC.SetUncalculated(Rec, true);
            end;
        }
        field(202; "Calculation 3"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Calculation 3';

            trigger OnValidate()
            begin
                CalcMgt_GC.SetUncalculated(Rec, true);
            end;
        }
        field(203; "Calculation 4"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Calculation 4';

            trigger OnValidate()
            begin
                CalcMgt_GC.SetUncalculated(Rec, true);
            end;
        }
        field(204; "Calculation 5"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Calculation 5';

            trigger OnValidate()
            begin
                CalcMgt_GC.SetUncalculated(Rec, true);
            end;
        }
        field(300; "Sales Type"; Enum "Sales Price Type")
        {
            DataClassification = CustomerContent;
            Caption = 'Applies-to Type';
            Description = 'BEDAV SF 18.07.16';

            trigger OnValidate()
            begin
                if "Sales Type" <> xRec."Sales Type" then begin
                    Validate("Sales Code", '');
                end;
            end;
        }
        field(301; "Sales Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Applies-to No.';
            Description = 'BEDAV SF 18.07.16';
            TableRelation = if ("Sales Type" = CONST("Customer Price Group")) "Customer Price Group"
            else
            if ("Sales Type" = CONST(Customer)) Customer
            else
            if ("Sales Type" = CONST(Campaign)) Campaign;
        }
        field(302; "For Calc.List is Purch Price"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'For Calc.List is Purchase Price';
            Description = 'BEDAV SF 18.07.16';
        }
        field(303; "For Calc.List is Sales Price"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'For Calc.List is Sales Price';
            Description = 'BEDAV SF 18.07.16';
        }
        field(304; "For Calc.List is GrSales Price"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'For Calc.List is Gross Sales Price';
            Description = 'BEDAV SF 18.07.16';
        }
        field(305; "For Calc.List is Margin"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'For Calc.List is Margin';
            Description = 'BEDAV SF 18.07.16';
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
        i_L: Integer;
        ParenthesesLevel_L: Integer;
        HasOperator_L: Boolean;
        ParenthesisMisplacedErr: Label 'The parenthesis at position %1 is misplaced.', Comment = '%1';
        YouCannotHaveTwoConsecutiveOperatorsErr: Label 'You cannot have two consecutive operators. The error occurred at position %1.', Comment = '%1';
        OperandMissingErr: Label 'There is an operand missing after position %1.', Comment = '%1';
        MoreLeftThanRightParenthesesErr: Label 'There are more left parentheses than right parentheses.';
        MoreRightThanLeftParenthesesErr: Label 'There are more right parentheses than left parentheses.';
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

