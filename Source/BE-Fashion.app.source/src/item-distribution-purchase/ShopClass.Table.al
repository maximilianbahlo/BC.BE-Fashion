table 5079312 "Shop Class"
{
    Caption = 'Shop Class';
    DrillDownPageID = "Shop Classes";
    LookupPageID = "Shop Classes";

    fields
    {
        field(1; "Code"; Code[10])
        {
            Caption = 'Code';
        }
        field(2; Description; Text[30])
        {
            Caption = 'Description';
        }
        field(3; Sequence; Integer)
        {
            Caption = 'Sequence';
        }
        field(4; "Default Turnover Distrib. %"; Decimal)
        {
            Caption = 'Default Turnover Distribution %';
        }
        field(5; "Share of Branches %"; Decimal)
        {
            Caption = 'Share of Branches %';

            trigger OnValidate()
            begin
                if "Share of Branches %" < 0 then
                    FieldError("Share of Branches %");
            end;
        }
        field(100; "Share Total %"; Decimal)
        {
            CalcFormula = Sum ("Shop Class"."Share of Branches %");
            Caption = 'Share Total %';
            Editable = false;
            FieldClass = FlowField;
        }
    }

    keys
    {
        key(Key1; "Code")
        {
            Clustered = true;
        }
        key(Key2; Sequence)
        {
        }
    }

    fieldgroups
    {
    }

    [Scope('OnPrem')]
    procedure TestShare()
    var
        ShopClass_LT: Record "Shop Class";
        SumOfPortionsMustBe100PercentErr: Label 'Sum of Portions of Branches must be 100%.';
    begin

        ShopClass_LT.Reset();
        ShopClass_LT.CalcSums("Share of Branches %");
        if ShopClass_LT."Share of Branches %" = 0 then
            exit;

        if (ShopClass_LT."Share of Branches %" < 99) or (ShopClass_LT."Share of Branches %" > 101) then
            Error(SumOfPortionsMustBe100PercentErr);
    end;
}

