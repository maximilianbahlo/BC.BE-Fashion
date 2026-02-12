/// <summary>
/// Defines the shipping agent label notifications.
/// 
/// Modules: [shipping-agent-label]
/// </summary>
enum 5079217 "BET FN Shpg Agt Lbl Notif"
{
    Extensible = true;
    Access = Public;
    ObsoleteState = Pending;
    ObsoleteReason = 'Pending removal';
    ObsoleteTag = '23.0';

    /// <summary>
    /// Do not send a notification.
    /// </summary>
    value(0; No)
    {
        Caption = 'No';
    }

    /// <summary>
    /// Send a notification.
    /// </summary>
    value(1; Yes)
    {
        Caption = 'Yes';
    }

    /// <summary>
    /// Send notification if email address.
    /// </summary>
    value(2; "If Email address")
    {
        Caption = 'If Email address';
    }
}
