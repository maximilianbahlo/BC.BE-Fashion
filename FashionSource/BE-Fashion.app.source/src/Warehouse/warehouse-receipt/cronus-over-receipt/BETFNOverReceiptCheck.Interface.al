interface "BET FN Over Receipt Check"
{
    Access = Public;

    /// <summary>
    /// Check if the Percent value is allowed for over-receipt according to an Over-Receipt Code. This Method is called when the field "Over-Receipt Tolerance %"
    /// is set with an Over-Receipt code.
    /// </summary>
    /// <param name="OverReceiptCode">Over-Receipt Code</param>
    /// <returns>false: do the base app default (which is a maximum over-receipt of 100%), true: skip the default and allow the percent value</returns>
    procedure IsOverReceiptPercentAllowedForOverReceiptCode(var OverReceiptCode: Record "Over-Receipt Code"): Boolean;

    /// <summary>
    /// Check if the Percent value is allowed for Over-Receipt in a purchase line. this method is called when an over-receipt actually occurs in a purchase order.
    /// </summary>
    /// <param name="PurchaseLine">the Purchase Line where the over-receipt occurs</param>
    /// <param name="xPurchaseLine">the xRec of the Purchase Line where the over-receipt occurs</param>
    /// <param name="OverReceiptCode">Over-Receipt Code used for the vendor and item of the purchase line</param>
    /// <returns>false: do the default (which is a maximum over-receipt as configured with the over-receipt code), true: skip the default an allow the percent value</returns>
    procedure IsOverReceiptAllowedForPurchaseLine(var PurchaseLine: Record "Purchase Line"; xPurchaseLine: Record "Purchase Line"; OverReceiptCode: Record "Over-Receipt Code"): Boolean;
}