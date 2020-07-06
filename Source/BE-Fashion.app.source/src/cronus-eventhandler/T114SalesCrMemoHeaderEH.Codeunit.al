codeunit 5407815 T_114_SalesCrMemoHeader_EH
{
    // beterna USC 26.04.2017 Objekt angelegt
    // beterna USC 26.04.2017 Datensätze in Sales Cr.Memo Header Extended-Tabelle mit anlegen und löschen (#901)


    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Cr.Memo Header", 'OnAfterInsertEvent', '', false, false)]
    local procedure OnAfterInsertEvent_FN(var Rec: Record "Sales Cr.Memo Header"; RunTrigger: Boolean)
    var
        SalesCrMemoHeaderExtended_LT: Record "Sales Cr.Memo Header Extended";
    begin
        // beterna USC 26.04.2017 #901 Insert Extended Sales Cr. Memo Header
        if not Rec.IsTemporary() then
            SalesCrMemoHeaderExtended_LT.InsertSalesCrMemoHeaderExtFromSalesCrMemoHeader(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Cr.Memo Header", 'OnAfterDeleteEvent', '', false, false)]
    local procedure OnAfterDeleteEvent_FN(var Rec: Record "Sales Cr.Memo Header"; RunTrigger: Boolean)
    var
        SalesCrMemoHeaderExtended_LT: Record "Sales Cr.Memo Header Extended";
    begin
        // beterna USC 26.04.2017 #901 Delete Extended Sales Cr. Memo Header
        if not Rec.IsTemporary() then
            SalesCrMemoHeaderExtended_LT.DeleteSalesCrMemoHeaderExtFromSalesCrMemoHeader(Rec);
    end;
}

