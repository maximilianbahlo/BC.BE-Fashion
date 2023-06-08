/// <summary>
/// Provides event subscribers for table 114 "Sales Cr.Memo Header".
/// 
/// Modules: [email]
/// </summary>
codeunit 5079281 "BET FN T114SalesCrMemoHdrEH"
{
    [EventSubscriber(ObjectType::Table, Database::"Sales Cr.Memo Header", "OnBeforeInsertEvent", '', false, false)]
    local procedure SetToPrintOnSalesCrMemoHeader(var Rec: Record "Sales Cr.Memo Header"; RunTrigger: Boolean)
    var
        BETFNDocumentDeliveryMgt: Codeunit "BET FN Document Sending Mgt";
    begin
        if not Rec.IsTemporary() then begin
            if RunTrigger then begin
                // [email]
                BETFNDocumentDeliveryMgt.SetToPrintOnSalesCrMemoHeader(Rec);
            end;
        end;
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Cr.Memo Header", "OnAfterInsertEvent", '', false, false)]
    local procedure InsertEMailDocumentFromSalesCrMemoHeader(var Rec: Record "Sales Cr.Memo Header"; RunTrigger: Boolean)
    var
        BETFNEmailDocumentMgt: Codeunit "BET FN Email Document Mgt";
    begin
        if not Rec.IsTemporary() then begin
            if RunTrigger then begin
                // [email]
                BETFNEmailDocumentMgt.CreateEmailDocumentEntry(Database::"Sales Cr.Memo Header", Rec.SystemId, false, "BET FN Email Doc. Entry Type"::Default);
            end;
        end;
    end;
}