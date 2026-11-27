namespace BeTerna.Fashion.Commission.Setup;

codeunit 5595076 CommissionOrderDate implements ICommissionDate
{
    Access = Public;

    /// <summary>Returns the original order date used for commission-rate validity.</summary>
    /// <param name="OrderDate">The original order date.</param>
    /// <param name="ShipmentDate">The source line or entry shipment date.</param>
    /// <param name="DocumentDate">The source document date.</param>
    /// <param name="ShipmentDateAllowed">Whether shipment-date validity is supported.</param>
    /// <param name="Commission">The commission code being evaluated.</param>
    /// <returns>The order date, including a blank date when it is missing.</returns>
    procedure GetValidityDate(OrderDate: Date; ShipmentDate: Date; DocumentDate: Date; ShipmentDateAllowed: Boolean; Commission: Record Commission): Date
    begin
        exit(OrderDate);
    end;

    /// <summary>Allows order-date validity for sales credit memos.</summary>
    /// <param name="Commission">The commission code being validated.</param>
    procedure ValidateForSalesCreditMemo(Commission: Record Commission)
    begin
    end;
}