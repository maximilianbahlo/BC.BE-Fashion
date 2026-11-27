namespace BeTerna.Fashion.Commission.Ledger;

enum 5595067 CommissionPaymentStatus
{
    Extensible = true;
    Access = Public;

    value(0; " ")
    {
        Caption = ' ', Locked = true;
    }
    value(1; "partially paid")
    {
        Caption = 'partially paid';
    }
    value(2; "full paid")
    {
        Caption = 'full paid';
    }
}