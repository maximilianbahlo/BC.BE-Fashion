/// <summary>
/// Codeunit contains event subscribers for codeunit 316 "Sales Cr. Memo-Printed".
/// Modules: [email]
/// </summary>
codeunit 5407856 "BET FN C316SalesCrMemoPrtdEH"
{
    Access = Public;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales Cr. Memo-Printed", OnBeforeModify, '', false, false)]
    local procedure SalesCrMemoPrinted_OnBeforeModify(var SalesCrMemoHeader: Record "Sales Cr.Memo Header")
    var
        BETFNDocumentDeliveryMgt: Codeunit "BET FN Document Sending Mgt";
    begin
        // [email] Set "Printed" On "Sales Cr. Memo Header".
        BETFNDocumentDeliveryMgt.SetPrintedOnSalesCrMemoHeader(SalesCrMemoHeader);
    end;
}

