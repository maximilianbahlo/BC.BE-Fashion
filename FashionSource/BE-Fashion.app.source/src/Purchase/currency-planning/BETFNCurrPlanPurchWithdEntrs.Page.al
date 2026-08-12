/// <summary>
/// [currency-planning]
/// Modules: 
/// </summary>
page 5407622 "BET FN CurrPlanPurchWithdEntrs"
{
    AccessByPermission = tabledata "BET FN Currency Plan Header" = R;
    Caption = 'Curr.Purch.Withdrawals Entries';
    Editable = false;
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "BET FN CurrPlanPurchWithdr Ent";
    ApplicationArea = All;
    UsageCategory = Lists;
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field(CurrencyPlanNo; Rec."Currency Plan No.")
                {
                }
                field(CurrencyPlanLineNo; Rec."Currency Plan Line No.")
                {
                }
                field(BankAccount; Rec."Bank Account")
                {
                }
                field(ForwardContract; Rec."Forward Contract")
                {
                }
                field(WithdrawalsNo; Rec."Withdrawals No.")
                {
                }
                field(LineNo; Rec."Line No.")
                {
                }
                field(Currency; Rec.Currency)
                {
                }
                field(CurrencyFactor; Rec."Currency Factor")
                {
                }
                field(Amount; Rec.Amount)
                {
                }
                field(AmountLCY; Rec."Amount (LCY)")
                {
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control73314; Notes)
            {
            }
            systempart(Control73313; MyNotes)
            {
            }
            systempart(Control73307; Links)
            {
            }
        }
    }

    actions
    {
    }
}

