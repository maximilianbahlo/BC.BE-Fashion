enumextension 5079209 "BET FN Save Label Type Ext" extends "BET SAL Save Label Type"
{
    value(5079200; "BET FN Fashion Documents")
    {
        Caption = 'External Documents';
        Implementation = "BET SAL Save Label" = "BET FN Save Label Impl";
        ObsoleteState = Pending;
        ObsoleteReason = '#39187 Pending removal - Shipping Label Logic moved to Connector App (will be removed in 30.4)';
        ObsoleteTag = '28.4';
    }
}
