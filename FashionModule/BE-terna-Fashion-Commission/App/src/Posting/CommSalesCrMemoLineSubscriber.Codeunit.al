namespace BeTerna.Fashion.Commission.Posting;

using Microsoft.Sales.History;
using BeTerna.Fashion.Commission.Document;
using BeTerna.Fashion.Commission.Ledger;
codeunit 5595123 CommSalesCrMemoLineSubscriber
{
    Access = Public;
    Permissions = tabledata PostedDocCommissionLine = rd;

    [EventSubscriber(ObjectType::Table, Database::"Sales Cr.Memo Line", OnBeforeDeleteEvent, '', false, false)]
    local procedure "Sales Cr.Memo Line_OnBeforeDeleteEvent"(var Rec: Record "Sales Cr.Memo Line"; RunTrigger: Boolean)
    begin
        if RunTrigger and not Rec.IsTemporary() then
            DeletePostedDocumentCommissionLines(Rec."Document No.", Rec."Line No.");
    end;

    local procedure DeletePostedDocumentCommissionLines(PostedDocumentNo: Code[20]; PostedDocumentLineNo: Integer)
    var
        PostedDocCommissionLine: Record PostedDocCommissionLine;
    begin
        PostedDocCommissionLine.SetRange("Posted Document No.", PostedDocumentNo);
        PostedDocCommissionLine.SetRange("Posted Document Line No.", PostedDocumentLineNo);
        if not PostedDocCommissionLine.IsEmpty() then
            PostedDocCommissionLine.DeleteAll(true);
    end;
}