namespace BeTerna.Fashion.Foundation.Extensions.CronusEventHandler;

using BeTerna.Fashion.Foundation;
using Microsoft.Sales.Document;
using Microsoft.Sales.Peppol;

codeunit 5407777 "C1605 Peppol Mgt EH"
{
    Access = Internal;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"PEPPOL Management", OnAfterGetLineItemInfo, '', false, false)]
    local procedure PEPPOLManagement_OnAfterGetLineItemInfo(SalesLine: Record "Sales Line"; var Description: Text; var Name: Text; var SellersItemIdentificationID: Text; var StandardItemIdentificationID: Text; var StdItemIdIDSchemeID: Text; var OriginCountryIdCode: Text; var OriginCountryIdCodeListID: Text)
    var
        PeppolMgtFunctions: Codeunit "Peppol Mgt. Functions";
    begin
        PeppolMgtFunctions.SetElectronicInvoiceInfoFromSalesLine(SalesLine, Description, Name, SellersItemIdentificationID, StandardItemIdentificationID, StdItemIdIDSchemeID, OriginCountryIdCode, OriginCountryIdCodeListID);
    end;
}