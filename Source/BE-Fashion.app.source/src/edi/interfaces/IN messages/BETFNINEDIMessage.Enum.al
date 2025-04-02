enum 5079244 "BET FN IN EDI Message" implements "BET FN IN EDI Message"
{
    Extensible = true;
    Caption = 'IN EDI Message';
    DefaultImplementation = "BET FN IN EDI Message" = "BET FN IN EDI Msg. Def. Impl.";
    UnknownValueImplementation = "BET FN IN EDI Message" = "BET FN IN EDI Msg. Def. Impl.";
    Access = Public;

    value(0; Default)
    {
        Caption = 'Default';
    }

    value(1; "IN PRICAT")
    {
        Caption = 'IN PRICAT';
        Implementation = "BET FN IN EDI Message" = "BET FN IN PRICAT EDI Msg. Mgt.";
    }

    value(2; "IN ORDRSP")
    {
        Caption = 'IN ORDRSP';
        Implementation = "BET FN IN EDI Message" = "BET FN IN ORDRSP EDI Msg. Mgt.";
    }

    value(3; "IN DESADV")
    {
        Caption = 'IN DESADV';
        Implementation = "BET FN IN EDI Message" = "BET FN IN DESADV EDI Msg. Mgt.";
    }

    value(4; "IN INVOIC")
    {
        Caption = 'IN INVOIC';
        Implementation = "BET FN IN EDI Message" = "BET FN IN INVOIC EDI Msg. Mgt.";
    }

    value(5; "IN INVRPT")
    {
        Caption = 'IN INVRPT';
        Implementation = "BET FN IN EDI Message" = "BET FN IN INVRPT EDI Msg. Mgt.";
    }

    value(6; "IN SLSRPT")
    {
        Caption = 'IN SLSRPT';
        Implementation = "BET FN IN EDI Message" = "BET FN IN SLSRPT EDI Msg. Mgt.";
    }

    value(7; "IN ORDERS")
    {
        Caption = 'IN ORDERS', Locked = true;
        Implementation = "BET FN IN EDI Message" = "BET FN IN ORDERS EDI Msg. Mgt.";
    }
}