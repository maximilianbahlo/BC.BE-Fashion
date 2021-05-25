/// <summary>
/// Defines the shipping agent label freight payers.
/// 
/// Modules: [shipping-agent-label]
/// </summary>
enum 5079210 "BET FN Shipping Agent Label Freight Payer"
{
    Extensible = true;

    /// <summary>
    /// Bill-to shipper.
    /// </summary>
    value(0; "Shipper is Payer")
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
