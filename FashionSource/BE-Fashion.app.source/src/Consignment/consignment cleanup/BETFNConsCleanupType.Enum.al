enum 5079325 "BET FN Cons. Cleanup Type" implements "BET FN Consignment Cleanup"
{
    Extensible = true;
    Caption = 'Consignment Cleanup Type';
    DefaultImplementation = "BET FN Consignment Cleanup" = "BET FN Cons. Cl. Def. Impl.";
    UnknownValueImplementation = "BET FN Consignment Cleanup" = "BET FN Cons. Cl. Def. Impl.";
    Access = Public;

    value(0; " ")
    {
        Caption = ' ', Locked = true;
    }

    value(1; "G/L Account Application")
    {
        Caption = 'G/L Account Application';
        Implementation = "BET FN Consignment Cleanup" = "BET FN G/L Acc. Appl. Impl.";
    }

    value(2; "Payment Method Application")
    {
        Caption = 'Payment Method Application';
        Implementation = "BET FN Consignment Cleanup" = "BET FN Paym. M. Appl. Impl.";
    }
}