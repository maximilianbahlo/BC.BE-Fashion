enum 5079351 "BET FN EDI OUT INVOIC SrcType"
{
    Caption = 'OUT INVOIC Source Type';
    Extensible = true;
    Access = Public;

    value(0; " ")
    {
        Caption = ' ', Locked = true;
    }
    value(1; "Sales Invoice")
    {
        Caption = 'Sales Invoice';
    }
    value(2; "Sales Credit Memo")
    {
        Caption = 'Sales Credit Memo';
    }
}