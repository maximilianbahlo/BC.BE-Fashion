enum 5079334 "BET FN EDI SLSRPT Inv. PostDt."
{
    Caption = 'BET FN EDI SLSRPT Inv. PostDt.';
    Extensible = true;
    Access = Public;

    value(0; " ")
    {
        Caption = ' ', Locked = true;
    }
    value(1; "Document Date")
    {
        Caption = 'Document Date';
    }
    value(2; "Sales Period End (Header)")
    {
        Caption = 'Sales Period End (Header)';
    }
    value(3; "Sales Period End (Line)")
    {
        Caption = 'Sales Period End (Line)';
    }
}