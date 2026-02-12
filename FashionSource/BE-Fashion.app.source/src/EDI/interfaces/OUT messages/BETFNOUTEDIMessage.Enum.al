enum 5079330 "BET FN OUT EDI Message" implements "BET FN OUT EDI Message"
{
    Extensible = true;
    Caption = 'OUT EDI Message';
    DefaultImplementation = "BET FN OUT EDI Message" = "BET FN OUT EDI Msg. Def. Impl.";
    UnknownValueImplementation = "BET FN OUT EDI Message" = "BET FN OUT EDI Msg. Def. Impl.";
    Access = Public;

    value(0; Default)
    {
        Caption = 'Default';
    }

    value(1; "OUT PRICAT")
    {
        Caption = 'OUT PRICAT', Locked = true;
        Implementation = "BET FN OUT EDI Message" = "BET FN OUT PRICAT EDI Msg.";
    }
    value(2; "OUT ORDRSP")
    {
        Caption = 'OUT ORDRSP', Locked = true;
        Implementation = "BET FN OUT EDI Message" = "BET FN OUT ORDRSP EDI Msg.";
    }
    value(3; "OUT ORDERS")
    {
        Caption = 'OUT ORDERS', Locked = true;
        Implementation = "BET FN OUT EDI Message" = "BET FN OUT ORDERS EDI Msg.";
    }
    value(4; "OUT INVOIC")
    {
        Caption = 'OUT INVOIC', Locked = true;
        Implementation = "BET FN OUT EDI Message" = "BET FN OUT INVOIC EDI Msg.";
    }
    value(5; "OUT INVRPT")
    {
        Caption = 'OUT INVRPT', Locked = true;
        Implementation = "BET FN OUT EDI Message" = "BET FN OUT INVRPT EDI Msg.";
    }
    value(6; "OUT DESADV")
    {
        Caption = 'OUT DESADV', Locked = true;
        Implementation = "BET FN OUT EDI Message" = "BET FN OUT DESADV EDI Msg.";
    }
    value(7; "OUT SLSRPT")
    {
        Caption = 'OUT SLSRPT', Locked = true;
        Implementation = "BET FN OUT EDI Message" = "BET FN OUT SLSRPT EDI Msg.";
    }
}