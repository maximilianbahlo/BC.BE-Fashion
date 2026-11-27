namespace BeTerna.Fashion.Commission.Setup;

using BeTerna.Fashion.Commission.RateCalculation;

enum 5595068 CommissionDateType implements ICommissionDate
{
    Access = Public;
    Extensible = true;
    Caption = 'Commission Date Type';

    DefaultImplementation = ICommissionDate = CommissionDocumentDate;

    value(0; "Document Date")
    {
        Caption = 'Document Date';
        Implementation = ICommissionDate = CommissionDocumentDate;
    }
    value(1; "Order Date")
    {
        Caption = 'Order Date';
        Implementation = ICommissionDate = CommissionOrderDate;
    }
    value(2; "Shipment Date")
    {
        Caption = 'Shipment Date';
        Implementation = ICommissionDate = CommissionShipmentDate;
    }
}