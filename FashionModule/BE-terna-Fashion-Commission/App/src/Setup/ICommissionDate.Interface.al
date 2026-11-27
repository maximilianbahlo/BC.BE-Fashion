namespace BeTerna.Fashion.Commission.Setup;

interface ICommissionDate
{
    Access = Public;

    /// <summary>Selects the source date used to determine commission-rate validity without substituting missing dates.</summary>
    /// <param name="OrderDate">The original order date.</param>
    /// <param name="ShipmentDate">The source line or entry shipment date.</param>
    /// <param name="DocumentDate">The source document date.</param>
    /// <param name="ShipmentDateAllowed">Whether the source document supports shipment-date validity.</param>
    /// <param name="Commission">The commission code whose date strategy is being evaluated.</param>
    /// <returns>The selected source date, including a blank date when the source date is missing.</returns>
    procedure GetValidityDate(OrderDate: Date; ShipmentDate: Date; DocumentDate: Date; ShipmentDateAllowed: Boolean; Commission: Record Commission): Date;

    /// <summary>Validates whether this strategy supports a sales credit memo before recalculation changes any lines.</summary>
    /// <param name="Commission">The commission code to validate and open when the strategy is not supported.</param>
    procedure ValidateForSalesCreditMemo(Commission: Record Commission);
}