enumextension 5079208 "BET FN SAL Source Type" extends "BET SAL Source Type"
{
    value(5079200; "BET FN Package Header")
    {
        Caption = 'Package Header';
        Implementation = "BET SAL Source Type Handler" = "BET FN Pack Hdr Source Type";
    }

    value(5079201; "BET FN Package Header Archive")
    {
        Caption = 'Package Header Archive';
        Implementation = "BET SAL Source Type Handler" = "BET FN Pack Hdr Ar S Type";
    }
}