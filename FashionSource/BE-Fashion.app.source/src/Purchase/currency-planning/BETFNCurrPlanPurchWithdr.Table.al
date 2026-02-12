/// <summary>
/// [currency-planning]
/// Modules: 
/// </summary>
table 5079383 "BET FN Curr Plan Purch Withdr"
{
    Caption = 'Currency Purchase Withdrawals';
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "BET FN CurrPlanPurchWithdr Ent" = rd;

    fields
    {
        field(1; "Bank Account"; Code[20])
        {
            Caption = 'Bank Account';
            TableRelation = "Bank Account";
        }
        field(2; "Forward Contract"; Code[30])
        {
            Caption = 'Forward Contract';
            TableRelation = "BET FN Currency Plan Purchase"."Forward Contract" where("Bank Account" = field("Bank Account"));
        }
        field(3; "Withdrawals No."; Integer)
        {
            Caption = 'Withdrawals No.';
        }
        field(5; Currency; Code[10])
        {
            Caption = 'Currency';
            TableRelation = Currency;
        }
        field(6; "Currency Factor"; Decimal)
        {
            Caption = 'Currency Factor';
            DecimalPlaces = 0 : 15;
        }
        field(15; "Planned Amount"; Decimal)
        {
            CalcFormula = sum("BET FN CurrPlanPurchWithdr Ent".Amount where("Withdrawals No." = field("Withdrawals No."),
                                                                             "Forward Contract" = field("Forward Contract"),
                                                                             "Bank Account" = field("Bank Account")));
            Caption = 'Planned Amount';
            Editable = false;
            FieldClass = FlowField;
        }
        field(104; "No. of Withdrawals Entries"; Integer)
        {
            CalcFormula = count("BET FN CurrPlanPurchWithdr Ent" where("Bank Account" = field("Bank Account"),
                                                                        "Forward Contract" = field("Forward Contract")));
            Caption = 'No. of Withdrawals Entries';
            Editable = false;
            FieldClass = FlowField;
        }
    }

    keys
    {
        key(Key1; "Bank Account", "Forward Contract", "Withdrawals No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    var
        BETFNCurrPlanPurchWithdrEnt: Record "BET FN CurrPlanPurchWithdr Ent";
    begin
        BETFNCurrPlanPurchWithdrEnt.Reset();
        BETFNCurrPlanPurchWithdrEnt.SetRange("Bank Account", "Bank Account");
        BETFNCurrPlanPurchWithdrEnt.SetRange("Forward Contract", "Forward Contract");
        BETFNCurrPlanPurchWithdrEnt.SetRange("Withdrawals No.", "Withdrawals No.");
        if not BETFNCurrPlanPurchWithdrEnt.IsEmpty() then
            BETFNCurrPlanPurchWithdrEnt.DeleteAll();
    end;
}

