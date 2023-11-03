/// <summary>
/// [item-distribution-purchase]
/// Modules: 
/// </summary>
table 5079312 "BET FN Shop Classification"
{
    Caption = 'Shop Class';
    DrillDownPageID = "BET FN Shop Classification";
    LookupPageID = "BET FN Shop Classification";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Code';
        }
        field(2; Description; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Description';
        }
        field(3; Sequence; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Sequence';
        }
        field(4; "Default Turnover Distrib. %"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Default Turnover Distribution %';
        }
        field(5; "Share of Branches %"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Share of Branches %';

            trigger OnValidate()
            begin
                if "Share of Branches %" < 0 then
                    FieldError("Share of Branches %");
            end;
        }
        field(100; "Share Total %"; Decimal)
        {

            CalcFormula = sum("BET FN Shop Classification"."Share of Branches %");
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

    procedure TestShare()
    var
        ShopClass_LT: Record "BET FN Shop Classification";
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

