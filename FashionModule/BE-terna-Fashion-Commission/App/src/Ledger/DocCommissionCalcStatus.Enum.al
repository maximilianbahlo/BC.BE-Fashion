namespace BeTerna.Fashion.Commission.Ledger;

enum 5595065 DocCommissionCalcStatus
{
    Access = Public;
    Extensible = true;

    value(0; open)
    {
        Caption = 'open';
    }
    value(1; closed)
    {
        Caption = 'closed';
    }
    value(2; "in Invoice/Credit Memo")
    {
        Caption = 'in Invoice/Credit Memo';
    }
    value(3; posted)
    {
        Caption = 'posted';
    }
}
