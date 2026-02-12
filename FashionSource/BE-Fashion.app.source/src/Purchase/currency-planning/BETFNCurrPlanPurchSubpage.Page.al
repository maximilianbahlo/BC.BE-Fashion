/// <summary>
/// [currency-planning]
/// Modules: 
/// </summary>
page 5407621 "BET FN Curr Plan Purch Subpage"
{
    Caption = 'Lines';
    DelayedInsert = true;
    PageType = ListPart;
    SourceTable = "BET FN Currency Plan Purchase";
    ApplicationArea = All;
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field(BankAccount; Rec."Bank Account")
                {
                }
                field(Currency; Rec.Currency)
                {
                }
                field(ForwardContract; Rec."Forward Contract")
                {
                }
                field(Date; Rec.Date)
                {
                }
                field(FirstWorkingDay; Rec."First Working Day")
                {
                }
                field(LastWorkingDay; Rec."Last Working Day")
                {
                }
                field(ToDate; Rec."To Date")
                {
                    Visible = false;
                }
                field(Amount; Rec.Amount)
                {
                }
                field(AmountLCY; Rec."Amount (LCY)")
                {
                }
                field(CurrencyFactor; Rec."Currency Factor")
                {
                    Editable = false;
                }
                field(AmountPlanned; Rec."Amount (Planned)")
                {
                }
                field(NoOfWithdrawals; Rec."No. of Withdrawals")
                {
                }
                field(NoOfWithdrawalsEntries; Rec."No. of Withdrawals Entries")
                {
                }
            }
        }
    }

    actions
    {
    }
}

