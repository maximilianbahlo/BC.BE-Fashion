/// <summary>
/// Defines the DHL Express Data Staging time.
/// 
/// Modules: [shipping-agent-label]
/// </summary>
enum 5079209 "BET FN DHL Exps Data Staging"
{
    Extensible = true;
    Access = Public;
    ObsoleteState = Pending;
    ObsoleteReason = 'Pending removal';
    ObsoleteTag = '23.0';

    value(0; Default)
    {
        Caption = 'Default';
    }

    value(1; "3 Months")
    {
        Caption = '3 Months';
    }

    value(2; "6 Months")
    {
        Caption = '6 Months';
    }

    value(3; "12 Months")
    {
        Caption = '12 Months';
    }

    value(4; "24 Months")
    {
        Caption = '24 Months';
    }
}
