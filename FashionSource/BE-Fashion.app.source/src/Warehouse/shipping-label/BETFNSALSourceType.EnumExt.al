enumextension 5079208 "BET FN SAL Source Type" extends "BET SAL Source Type"
{
    value(5079200; "BET FN Package Header")
    {
        Caption = 'Package Header';
        Implementation = "BET SAL Source Type Handler" = "BET FN Pack Hdr Source Type";
        ObsoleteState = Pending;
        ObsoleteReason = '#39187 Pending removal - Shipping Label Logic moved to Connector App (will be removed in 30.4)';
        ObsoleteTag = '28.4';
    }

    value(5079201; "BET FN Package Header Archive")
    {
        Caption = 'Package Header Archive';
        Implementation = "BET SAL Source Type Handler" = "BET FN Pack Hdr Ar S Type";
        ObsoleteState = Pending;
        ObsoleteReason = '#39187 Pending removal - Shipping Label Logic moved to Connector App (will be removed in 30.4)';
        ObsoleteTag = '28.4';
    }
}
