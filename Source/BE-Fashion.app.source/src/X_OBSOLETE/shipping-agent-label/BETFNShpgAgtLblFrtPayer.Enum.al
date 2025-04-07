/// <summary>
/// Defines the shipping agent label freight payers.
/// 
/// Modules: [shipping-agent-label]
/// </summary>
enum 5079210 "BET FN Shpg Agt Lbl Frt Payer"
{
    Extensible = true;
    Access = Public;
    ObsoleteState = Pending;
    ObsoleteReason = 'Pending removal';
    ObsoleteTag = '23.0';

    /// <summary>
    /// Bill-to shipper.
    /// </summary>
    value(0;
    "Shipper is Payer")
    {
        Caption = 'Shipper is Payer';
    }

    /// <summary>
    /// Bill-to receiver.
    /// </summary>
    value(1; "Bill-to Receiver")
    {
        Caption = 'Bill-to Receiver';
    }

    /// <summary>
    /// Bill-to third party.
    /// </summary>
    value(2; "Bill-to Third Party")
    {
        Caption = 'Bill-to Third Party';
    }
}
