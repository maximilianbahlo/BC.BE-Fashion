/// <summary>
/// [currency-planning]
/// Modules: 
/// </summary>
table 5079384 "BET FN CurrPlanPurchWithdr Ent"
{
    Caption = 'Currency Purchase Withdrawals Entry';
    DrillDownPageId = "BET FN CurrPlanPurchWithdEntrs";
    LookupPageId = "BET FN CurrPlanPurchWithdEntrs";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "BET FN Curr Plan Purch Withdr" = rd;

    fields
    {
        field(1; "Currency Plan No."; Code[20])
        {
            Caption = 'Currency Plan No.';
            NotBlank = true;
            TableRelation = "BET FN Currency Plan Header";
            ToolTip = 'Specifies the value of the Currency Plan No. field.';
        }
        field(2; "Bank Account"; Code[20])
        {
            Caption = 'Bank Account';
            TableRelation = "Bank Account";
            ToolTip = 'Specifies the value of the Bank Account field.';
        }
        field(3; "Forward Contract"; Code[30])
        {
            Caption = 'Forward Contract';
            TableRelation = "BET FN Currency Plan Purchase"."Forward Contract" where("Bank Account" = field("Bank Account"));
            ToolTip = 'Specifies the value of the Forward Contract field.';
        }
        field(4; "Withdrawals No."; Integer)
        {
            Caption = 'Withdrawals No.';
            ToolTip = 'Specifies the value of the Withdrawals No. field.';
        }
        field(5; "Line No."; Integer)
        {
            Caption = 'Line No.';
            ToolTip = 'Specifies the value of the Line No. field.';
        }
        field(6; "Currency Plan Line No."; Integer)
        {
            Caption = 'Currency Plan Line No.';
            NotBlank = true;
            ToolTip = 'Specifies the value of the Currency Plan Line No. field.';
        }
        field(9; Currency; Code[10])
        {
            Caption = 'Currency';
            TableRelation = Currency;
            ToolTip = 'Specifies the value of the Currency field.';
        }
        field(10; "Currency Factor"; Decimal)
        {
            Caption = 'Currency Factor';
            DecimalPlaces = 0 : 15;
            ToolTip = 'Specifies the value of the Currency Factor field.';
            trigger OnValidate()
            begin
                "Amount (LCY)" := Calculation.CalcLCY(WorkDate(), Currency, Amount, "Currency Factor");
            end;
        }
        field(20; Amount; Decimal)
        {
            Caption = 'Amount';
            ToolTip = 'Specifies the value of the Amount field.';
            trigger OnValidate()
            begin
                "Amount (LCY)" := Calculation.CalcLCY(WorkDate(), Currency, Amount, "Currency Factor");
            end;
        }
        field(22; "Amount (LCY)"; Decimal)
        {
            Caption = 'Amount (LCY)';
            Editable = false;
            ToolTip = 'Specifies the value of the Amount (LCY) field.';
        }
    }

    keys
    {
        key(Key1; "Currency Plan No.", "Bank Account", "Forward Contract", "Withdrawals No.", "Line No.")
        {
            Clustered = true;
            SumIndexFields = Amount, "Amount (LCY)";
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    var
        BETFNCurrPlanPurchWithdr: Record "BET FN Curr Plan Purch Withdr";
    begin
        BETFNCurrPlanPurchWithdr.Reset();
        BETFNCurrPlanPurchWithdr.SetRange("Bank Account", "Bank Account");
        BETFNCurrPlanPurchWithdr.SetRange("Forward Contract", "Forward Contract");
        if not BETFNCurrPlanPurchWithdr.IsEmpty() then begin
            BETFNCurrPlanPurchWithdr.CalcFields("No. of Withdrawals Entries");
            if BETFNCurrPlanPurchWithdr."No. of Withdrawals Entries" = 1 then
                BETFNCurrPlanPurchWithdr.Delete(false);
        end;
    end;

    var
        Calculation: Codeunit "BET FN Currency Plan Mgt";
}

