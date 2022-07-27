/// <summary>
/// [calculation]
/// Modules: 
/// </summary>
table 5138669 "BET FN Calculation Template Ln"
{
    // BEDAV SF 18.07.16 - new fields 300..305 #682
    // SKe 24.08.2021 - #15228 rename Sales Type/Sales Code to Applies-to

    Caption = 'Calculation Template Line';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Code';
        }
        field(2; "Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Line No.';
        }
        field(3; "Row No."; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Row No.';

            trigger OnValidate()
            var
                CalcTemplateLine_LT: Record "BET FN Calculation Template Ln";
                RowNoAlreadyExistsErr: Label 'Row No. exists already at line %1.', Comment = '%1';
            begin
                if xRec."Row No." <> "Row No." then begin
                    CalcTemplateLine_LT.SetRange(Code, Code);
                    CalcTemplateLine_LT.SetRange("Row No.", "Row No.");
                    if CalcTemplateLine_LT.Find('-') then
                        Error(RowNoAlreadyExistsErr, CalcTemplateLine_LT."Line No.");
                end;
            end;
        }
        field(4; "Row Description"; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Row Description';
        }
        field(7; "Amount / %"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Amount / %';
        }
        field(8; Currency; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Currency';
            TableRelation = Currency;
        }
        field(9; "Currency Factor"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Currency Factor';
        }
        field(12; "Target Value"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Target Value';
        }
        field(13; Comment; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Comment';
        }
        field(20; "Line Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Line Typ';
            OptionCaption = 'Text ,Base Value,Manual Amount,Manual %,Surcharge Amount,Surcharge %,Result Amount,Result %';
            OptionMembers = Text,"Base Value","Manual Amount","Manual %","Surcharge Amount","Surcharge %","Result Amount","Result %";

            trigger OnValidate()
            begin
                if "Line Type" <> "Line Type"::"Surcharge Amount" then begin
                    "Amount / %" := 0;
                    Currency := '';
                    "Currency Factor" := 0;
                end;
                if ("Line Type" <> "Line Type"::"Manual Amount") or ("Line Type" <> "Line Type"::"Manual %") then begin
                    Totaling := '';
                    "Template Amount 1" := 0;
                    "Template Amount 2" := 0;
                    "Template Amount 3" := 0;
                    "Template Amount 4" := 0;
                    "Template Amount 5" := 0;
                end;
            end;
        }
        field(100; Totaling; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Totaling';
            //This property is currently not supported
            //TestTableRelation = false;
            //The property 'ValidateTableRelation' can only be set if the property 'TableRelation' is set
            //ValidateTableRelation = false;

            trigger OnValidate()
            var
                ManualValuesMayNotBeTotalsErr: Label 'Manually values may not be totals.';
            begin
                if ("Line Type" = "Line Type"::"Manual Amount") or
                  ("Line Type" = "Line Type"::"Manual %")
                then
                    Error(ManualValuesMayNotBeTotalsErr);
            end;
        }
        field(101; "Template Amount 1"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Template Amount 1';
        }
        field(102; "Template Amount 2"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Template Amount 2';
        }
        field(103; "Template Amount 3"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Template Amount 3';
        }
        field(104; "Template Amount 4"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Template Amount 4';
        }
        field(105; "Template Amount 5"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Template Amount 5';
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
        key(Key1; "Code", "Line No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    trigger OnInsert()
    var
        CalcTemplLine_LT: Record "BET FN Calculation Template Ln";
        BaseValueLineAlreadyExistsErr: Label 'There is already a "Base Value" Line.';
    begin
        if "Line Type" = "Line Type"::"Base Value" then begin
            CalcTemplLine_LT.Reset();
            CalcTemplLine_LT.SetRange(CalcTemplLine_LT.Code, Code);
            CalcTemplLine_LT.SetRange(CalcTemplLine_LT."Line Type", CalcTemplLine_LT."Line Type"::"Base Value");
            CalcTemplLine_LT.SetFilter(CalcTemplLine_LT."Line No.", '<>%1', "Line No.");
            if not CalcTemplLine_LT.IsEmpty() then
                Error(BaseValueLineAlreadyExistsErr);
        end;
    end;

    trigger OnRename()
    var
        RenameNotAllowedErr: Label 'Renaming is not allowed.';
    begin
        Error(RenameNotAllowedErr);
    end;
}

