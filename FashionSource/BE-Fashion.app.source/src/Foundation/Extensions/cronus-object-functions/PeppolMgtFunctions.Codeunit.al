namespace BeTerna.Fashion.Foundation;

using Microsoft.Inventory.Item.Catalog;
using Microsoft.Sales.Document;


codeunit 5407783 "Peppol Mgt. Functions"
{
    Access = Internal;

#pragma warning disable AA0150
    internal procedure SetElectronicInvoiceInfoFromSalesLine(SalesLine: Record "Sales Line"; var Description: Text; var Name: Text; var SellersItemIdentificationID: Text; var StandardItemIdentificationID: Text; var StdItemIdIDSchemeID: Text; var OriginCountryIdCode: Text; var OriginCountryIdCodeListID: Text)
#pragma warning restore AA0150
    var
        ItemReference: Record "Item Reference";
    begin
        if (StandardItemIdentificationID = '') and (SalesLine.Type = SalesLine.Type::Item) then
            if SalesLine."BET FN GTIN Code" <> '' then
                StandardItemIdentificationID := SalesLine."BET FN GTIN Code"
            else
                if (SalesLine."BET FN Ident Nos Type Enum" = SalesLine."BET FN Ident Nos Type Enum"::GTIN) and
                    ItemReference.BETFNGetGTIN(SalesLine."No.", SalesLine."Variant Code", ItemReference)
                then
                    StandardItemIdentificationID := ItemReference."Reference No.";
    end;
}