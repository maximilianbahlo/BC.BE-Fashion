/// <summary>
/// [currency-planning]
/// Modules: 
/// </summary>
page 5407623 "BET FN CurrPlanPurchWithEntSub"
{
    Caption = 'Lines';
    Editable = false;
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = ListPart;
    SourceTable = "BET FN CurrPlanPurchWithdr Ent";
    ApplicationArea = All;
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                Editable = false;
                field(CurrencyPlanNo; Rec."Currency Plan No.")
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
    }

    actions
    {
    }
}

