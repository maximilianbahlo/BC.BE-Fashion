/// <summary>
/// Defines available BE-terna Fashion Shipping agents.
/// 
/// Modules: [shipping-agent-label]
/// </summary>
enum 5079207 "BET FN Shipping Agent"
{
    Extensible = true;
    Access = Public;
    ObsoleteState = Pending;
    ObsoleteReason = 'Pending removal';
    ObsoleteTag = '23.0';

    /// <summary>
    /// The default shipping agent (not implemented).
    /// </summary>
    value(0; Default)
    {
        Caption = 'Default';
    }

    /// <summary>
    /// DHL Intraship.
    /// </summary>
    value(1; "DHL Intraship")
    {
        Caption = 'DHL Intraship';
    }

    /// <summary>
    /// DPD Cloud.
    /// </summary>
    value(2; "DPD Cloud")
    {
        Caption = 'DPD Cloud';
    }

    /// <summary>
    /// UPS.
    /// </summary>
    value(3; UPS)
    {
        Caption = 'UPS';
    }

    /// <summary>
    /// GLS.
    /// </summary>
    value(4; GLS)
    {
        Caption = 'GLS';
    }

    /// <summary>
    /// DPD Core.
    /// </summary>
    value(5; "DPD Core")
    {
        Caption = 'DPD Core';
    }

    /// <summary>
    /// DHL Shipping.
    /// </summary>
    value(6; "DHL Shipping")
    {
        Caption = 'DHL Shipping';
    }

    /// <summary>
    /// Swiss Post.
    /// </summary>
    value(7; "Swiss Post")
    {
        Caption = 'Swiss Post';
    }

    /// <summary>
    /// DHL Express
    /// </summary>
    value(8; "DHL Express")
    {
        Caption = 'DHL Express';
    }

    /// <summary>
    /// FedEx
    /// </summary>
    value(9; FedEx)
    {
        Caption = 'FedEx';
    }

    /// <summary>
    /// Labelary
    /// </summary>
    value(10; Labelary)
    {
        Caption = 'Labelary';
    }
}
