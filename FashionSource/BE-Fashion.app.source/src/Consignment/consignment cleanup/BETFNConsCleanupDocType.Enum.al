enum 5079324 "BET FN Cons. Cleanup Doc. Type"
{
    Caption = 'Consignment Cleanup Document Type';
    Extensible = true;
    Access = Public;

    value(0; " ")
    {
        Caption = ' ', Locked = true;
    }

    value(1; "Purchase Invoice")
    {
        Caption = 'Purchase Invoice';
    }

    value(2; "Purchase Credit Memo")
    {
        Caption = 'Purchase Credit Memo';
    }
}