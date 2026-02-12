codeunit 5232627 "BET FN Collective Inv Mgt EH"
{
    Access = Internal;
    Permissions = tabledata "BET FN EDI Export Handler" = r;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"BET FN Collective Inv Lt Mgt", OnBeforeModifyInvoiceListLine, '', false, false)]
    local procedure "BET FN Collective Inv Lt Mgt_OnBeforeModifyInvoiceListLine"(var InvoiceListHeader: Record "BET FN Collective Inv Lt Hdr"; var InvoiceListLine: Record "BET FN Collective Inv Lt Ln"; Cancel: Boolean; AskConfirm: Boolean)
    var
        BETFNEDIExportHandler: Record "BET FN EDI Export Handler";
    begin
        if InvoiceListLine."OUT INVOIC Created" then begin
            BETFNEDIExportHandler.Get(InvoiceListLine."EDI Export Entry No.");
            BETFNEDIExportHandler.TestField(Status, BETFNEDIExportHandler.Status::Create);

            BETFNEDIExportHandler.Validate(Status, BETFNEDIExportHandler.Status::Canceled);
            BETFNEDIExportHandler.Validate("Cancel User", UserId());
        end;

        InvoiceListLine."OUT INVOIC Created" := false;
    end;
}