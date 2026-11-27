namespace BeTerna.Fashion.Commission.Setup;

codeunit 5595077 CommissionShipmentDate implements ICommissionDate
{
    Access = Public;

    var
        ShipmentDateNotAllowedErr: Label 'Shipment date cannot be used for commission-rate validity on this document type. Commission code %1. Select Order Date or Document Date.', Comment = '%1 = commission code';
        ShipmentDateNotAllowedTitleLbl: Label 'Invalid commission date type';
        ShipmentDateNotAllowedDetailLbl: Label 'Commission code %1 is configured to use Shipment Date. Open the commission record and select Order Date or Document Date.', Comment = '%1 = commission code';
        ShowCommissionLbl: Label 'Show commission';

    /// <summary>Returns the shipment date or reports an unsupported document context.</summary>
    /// <param name="OrderDate">The original order date.</param>
    /// <param name="ShipmentDate">The source line or entry shipment date.</param>
    /// <param name="DocumentDate">The source document date.</param>
    /// <param name="ShipmentDateAllowed">Whether shipment-date validity is supported.</param>
    /// <param name="Commission">The commission code to open when the strategy is not supported.</param>
    /// <returns>The shipment date, including a blank date when it is missing.</returns>
    procedure GetValidityDate(OrderDate: Date; ShipmentDate: Date; DocumentDate: Date; ShipmentDateAllowed: Boolean; Commission: Record Commission): Date
    begin
        if ShipmentDateAllowed then
            exit(ShipmentDate);

        ErrorShipmentDateNotAllowed(Commission);
        exit(0D);
    end;

    /// <summary>Rejects shipment-date validity for sales credit memos with navigation to the commission code.</summary>
    /// <param name="Commission">The commission code to open for correction.</param>
    procedure ValidateForSalesCreditMemo(Commission: Record Commission)
    begin
        ErrorShipmentDateNotAllowed(Commission);
    end;

    local procedure ErrorShipmentDateNotAllowed(Commission: Record Commission)
    var
        ShipmentDateErrorInfo: ErrorInfo;
    begin
        ShipmentDateErrorInfo.Title(ShipmentDateNotAllowedTitleLbl);
        ShipmentDateErrorInfo.Message(StrSubstNo(ShipmentDateNotAllowedErr, Commission.Code));
        ShipmentDateErrorInfo.DetailedMessage(StrSubstNo(ShipmentDateNotAllowedDetailLbl, Commission.Code));
        ShipmentDateErrorInfo.PageNo(Page::CommissionList);
        ShipmentDateErrorInfo.RecordId(Commission.RecordId());
        ShipmentDateErrorInfo.AddNavigationAction(ShowCommissionLbl);
        Error(ShipmentDateErrorInfo);
    end;
}