codeunit 5232676 "BET FN Update IN INVOIC EH"
{
    Access = Internal;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Release Purchase Document", OnCodeOnBeforeModifyHeader, '', false, false)]
    local procedure "Release Purchase Document_OnCodeOnBeforeModifyHeader"(var PurchaseHeader: Record "Purchase Header"; var PurchaseLine: Record "Purchase Line"; PreviewMode: Boolean; var LinesWereModified: Boolean)
    var
        BETFNOUTINVOICMgt: Codeunit "BET FN OUT INVOIC Mgt";
    begin
        // [edi] Calculate invoice amount difference and update EDI IN INVOIC.
        BETFNOUTINVOICMgt.UpdateInvoiceDifference(PurchaseHeader);
    end;
}