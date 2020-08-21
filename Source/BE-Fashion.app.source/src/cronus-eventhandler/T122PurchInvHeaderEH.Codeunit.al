/// <summary>
/// Codeunit contains event subscribers for table 122 "Purch. Inv. Header".
/// </summary>
codeunit 5407818 T_122_PurchInvHeader_EH
{
    [EventSubscriber(ObjectType::Table, Database::"Purch. Inv. Header", 'OnAfterInsertEvent', '', false, false)]
    local procedure OnAfterInsertEvent_FN(var Rec: Record "Purch. Inv. Header"; RunTrigger: Boolean)
    var
        PurchInvHeaderExtended_LT: Record "Purch. Inv. Header Extended";
    begin
        // beterna USC 04.05.2017 #901 Insert Extended Purchase Invoice Header
        if not Rec.IsTemporary() then
            PurchInvHeaderExtended_LT.InsertPurchInvHeaderExtFromPurchInvHeader(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purch. Inv. Header", 'OnAfterDeleteEvent', '', false, false)]
    local procedure OnAfterDeleteEvent_FN(var Rec: Record "Purch. Inv. Header"; RunTrigger: Boolean)
    var
        PurchInvHeaderFunctions_LC: Codeunit "Purch. Inv. Header Functions";
    begin
        // beterna KWE 15.08.2019
        if RunTrigger then
            PurchInvHeaderFunctions_LC.OnAfterDelete_FN(Rec, RunTrigger);
    end;
}

