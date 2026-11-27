namespace BeTerna.Fashion.Commission.Document;

using Microsoft.Sales.Document;
using BeTerna.Fashion.Commission;

/// <summary>
/// Subscribes to BET FN Sales Ret Ord Subp Ext.OnAfterEANCodeValidated and
/// OnAfterGTINCodeValidated to create commission lines for the validated Sales Line.
/// </summary>
codeunit 5595128 CommSalesRetOrdSubpSubscriber
{
    Access = Internal;
    SingleInstance = true;

    [EventSubscriber(ObjectType::Page, Page::"Sales Return Order Subform", OnBeforeValidateEvent, "BET FN GTIN Code", false, false)]
    local procedure "Sales Return Order Subform_OnBeforeValidateEvent_BET FN GTIN Code"(var Rec: Record "Sales Line")
    var
        CommissionLineMgrResolver: Codeunit CommissionLineMgrResolver;
        DocumentLine: RecordRef;
    begin
        if Rec."BET FN Agent No" <> '' then begin
            // CurrPage.SaveRecord();
            DocumentLine.GetTable(Rec);
            CommissionLineMgrResolver.GetSalesLineMgr().CreateLines(DocumentLine);
        end;
    end;
}
