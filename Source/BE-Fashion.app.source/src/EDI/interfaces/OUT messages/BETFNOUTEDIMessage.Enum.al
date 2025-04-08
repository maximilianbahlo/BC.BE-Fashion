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
}