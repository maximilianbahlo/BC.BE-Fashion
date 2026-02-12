enum 5079278 "BET FN Over-Receipt Check Type" implements "BET FN Over Receipt Check"
{
    Extensible = true;
    Access = Public;
    DefaultImplementation = "BET FN Over Receipt Check" = "BET FN Over-Rec. Default Impl";
    UnknownValueImplementation = "BET FN Over Receipt Check" = "BET FN Over-Rec. Default Impl";

    value(0; " ")
    {
        Caption = ' ', Locked = true;
        Implementation = "BET FN Over Receipt Check" = "BET FN Over-Rec. Default Impl";
    }

    value(1; Limited)
    {
        Caption = 'Limited';
        Implementation = "BET FN Over Receipt Check" = "BET FN Over-Rec. Limited Impl";
    }

    value(2; Unlimited)
    {
        Caption = 'Umlimited';
        Implementation = "BET FN Over Receipt Check" = "BET FN Over-R. Unlimited Impl";
    }

}