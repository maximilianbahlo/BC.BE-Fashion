codeunit 5232627 "BET FN Collective Inv Mgt EH"
{
    Access = Internal;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"BET FN Collective Inv Lt Mgt", OnBeforeModifyInvoiceListLine, '', false, false)]
    local procedure "BET FN Collective Inv Lt Mgt_OnBeforeModifyInvoiceListLine"(var InvoiceListHeader: Record "BET FN Collective Inv Lt Hdr"; var InvoiceListLine: Record "BET FN Collective Inv Lt Ln"; Cancel: Boolean; AskConfirm: Boolean)
    var
        EDIExportHandler: Record "BET FN EDI Export Handler";
    begin
        if InvoiceListLine."OUT INVOIC Created" then begin
            EDIExportHandler.Get(InvoiceListLine."EDI Export Entry No.");
            EDIExportHandler.TestField(Status, EDIExportHandler.Status::Create);

            EDIExportHandler.Validate(Status, EDIExportHandler.Status::Canceled);
            EDIExportHandler.Validate("Cancel User", UserId());
        end;

        InvoiceListLine."OUT INVOIC Created" := false;
    end;
}