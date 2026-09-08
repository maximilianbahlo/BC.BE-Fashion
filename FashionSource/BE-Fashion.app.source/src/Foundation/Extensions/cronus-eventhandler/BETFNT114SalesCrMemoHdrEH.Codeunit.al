/// <summary>
/// Provides event subscribers for table 114 "Sales Cr.Memo Header".
/// 
/// Modules: [email]
/// </summary>
codeunit 5079281 "BET FN T114SalesCrMemoHdrEH"
{
    Access = Public;

    [EventSubscriber(ObjectType::Table, Database::"Sales Cr.Memo Header", OnBeforeInsertEvent, '', false, false)]
    local procedure SalesCrMemoHeader_OnBeforeInsertEvent(var Rec: Record "Sales Cr.Memo Header"; RunTrigger: Boolean)
    var
        BETFNDocumentDeliveryMgt: Codeunit "BET FN Document Sending Mgt";
    begin
        if not Rec.IsTemporary() then
            if RunTrigger then
                // [email]
                BETFNDocumentDeliveryMgt.SetToPrintOnSalesCrMemoHeader(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Cr.Memo Header", OnAfterInsertEvent, '', false, false)]
    local procedure SalesCrMemoHeader_OnAfterInsertEvent(var Rec: Record "Sales Cr.Memo Header"; RunTrigger: Boolean)
    var
        BETFNEmailDocumentMgt: Codeunit "BET FN Email Document Mgt";
    begin
        if not Rec.IsTemporary() then
            if RunTrigger then
                // [email]
                BETFNEmailDocumentMgt.CreateEmailDocumentEntryWithSourceNo(
                    Rec."No.", Database::"Sales Cr.Memo Header", Rec.SystemId, false, "BET FN Email Doc. Entry Type"::Default);
    end;
}