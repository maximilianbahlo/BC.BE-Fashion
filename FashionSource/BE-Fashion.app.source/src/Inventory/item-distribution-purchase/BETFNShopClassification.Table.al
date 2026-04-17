/// <summary>
/// [item-distribution-purchase]
/// Modules: 
/// </summary>
table 5079312 "BET FN Shop Classification"
{
    Caption = 'Shop Class';
    DrillDownPageId = "BET FN Shop Classification";
    LookupPageId = "BET FN Shop Classification";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;

    fields
    {
        field(1; "Code"; Code[10])
        {
            Caption = 'Code';
            ToolTip = 'Specifies the Code.';
            NotBlank = true;
        }
        field(2; Description; Text[30])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the Description.';
        }
        field(3; Sequence; Integer)
        {
            Caption = 'Sequence';
            ToolTip = 'Specifies the Sequence.';
        }
        field(4; "Default Turnover Distrib. %"; Decimal)
        {
            Caption = 'Default Turnover Distribution %';
            ToolTip = 'Specifies the Default Turnover Distrib. %.';
        }
        field(5; "Share of Branches %"; Decimal)
        {
            Caption = 'Share of Branches %';
            ToolTip = 'Specifies the Share of Branches %.';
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
            ToolTip = 'Specifies the Share Total %.';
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

    /// <summary>
    /// TestShare.
    /// </summary>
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

