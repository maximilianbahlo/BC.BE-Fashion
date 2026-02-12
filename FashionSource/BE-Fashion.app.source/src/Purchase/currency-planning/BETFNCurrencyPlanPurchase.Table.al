/// <summary>
/// [currency-planning]
/// Modules: 
/// </summary>
table 5079382 "BET FN Currency Plan Purchase"
{
    Caption = 'Currency Purchase';
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions =
        tabledata "BET FN CurrPlanPurchWithdr Ent" = R,
        tabledata Currency = R,
        tabledata "Currency Exchange Rate" = R;
    fields
    {
        field(1; "Bank Account"; Code[20])
        {
            Caption = 'Bank Account';
            TableRelation = "Bank Account";
            ToolTip = 'Specifies the value of the Bank Account field.';
        }
        field(2; Currency; Code[10])
        {
            Caption = 'Currency';
            TableRelation = Currency;
            ToolTip = 'Specifies the value of the Currency field.';
            trigger OnValidate()
            begin
                if Currency <> '' then
                    "Currency Factor" := CurrencyExchangeRate.ExchangeRate(Date, Currency)
                else
                    "Currency Factor" := 0;
            end;
        }
        field(3; "Forward Contract"; Code[30])
        {
            Caption = 'Forward Contract';
            NotBlank = true;
            ToolTip = 'Specifies the value of the Forward Contract field.';
        }
        field(10; "Date"; Date)
        {
            Caption = 'Date';
            NotBlank = true;
            ToolTip = 'Specifies the value of the Date field.';
        }
        field(11; "To Date"; Date)
        {
            Caption = 'To Date';
            ToolTip = 'Specifies the value of the To Date field.';
        }
        field(20; Amount; Decimal)
        {
            BlankZero = true;
            Caption = 'Amount';
            MinValue = 0;
            ToolTip = 'Specifies the value of the Amount field.';
            trigger OnValidate()
            begin
                "Amount (LCY)" := Calculation.CalcLCY(Date, Currency, Amount, "Currency Factor");
            end;
        }
        field(21; "Currency Factor"; Decimal)
        {
            Caption = 'Currency Factor';
            DecimalPlaces = 0 : 15;
            ToolTip = 'Specifies the value of the Currency Factor field.';
            trigger OnValidate()
            begin
                "Amount (LCY)" := Calculation.CalcLCY(Date, Currency, Amount, "Currency Factor");
            end;
        }
        field(22; "Amount (LCY)"; Decimal)
        {
            BlankZero = true;
            Caption = 'Amount (LCY)';
            Editable = false;
            MinValue = 0;
            ToolTip = 'Specifies the value of the Amount (LCY) field.';
        }
        field(100; "Amount (Planned)"; Decimal)
        {
            CalcFormula = sum("BET FN CurrPlanPurchWithdr Ent".Amount where("Bank Account" = field("Bank Account"),
                                                                            "Forward Contract" = field("Forward Contract")));
            Caption = 'Amount (Planned)';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the value of the Amount (Planned) field.';
        }
        field(101; "First Working Day"; Date)
        {
            Caption = 'First Working Day';
            NotBlank = true;
            ToolTip = 'Specifies the value of the First Working Day field.';
        }
        field(102; "Last Working Day"; Date)
        {
            Caption = 'Last Working Day';
            NotBlank = true;
            ToolTip = 'Specifies the value of the Last Working Day field.';
        }
        field(103; "No. of Withdrawals"; Integer)
        {
            CalcFormula = count("BET FN Curr Plan Purch Withdr" where("Bank Account" = field("Bank Account"),
                                                                      "Forward Contract" = field("Forward Contract")));
            Caption = 'No. of Withdrawals';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the value of the No. of Withdrawals field.';
        }
        field(104; "No. of Withdrawals Entries"; Integer)
        {
            CalcFormula = count("BET FN CurrPlanPurchWithdr Ent" where("Bank Account" = field("Bank Account"),
                                                                       "Forward Contract" = field("Forward Contract")));
            Caption = 'No. of Withdrawals Entries';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the value of the No. of Withdrawals Entries field.';
        }
    }

    keys
    {
        key(Key1; "Bank Account", Currency, "Forward Contract")
        {
            Clustered = true;
        }
        key(Key2; Currency, Date, "Bank Account")
        {
            SumIndexFields = Amount;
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
        CurrencyExchangeRate: Record "Currency Exchange Rate";
        Calculation: Codeunit "BET FN Currency Plan Mgt";

}

