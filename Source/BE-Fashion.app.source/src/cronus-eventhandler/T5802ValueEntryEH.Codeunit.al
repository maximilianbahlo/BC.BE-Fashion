codeunit 5407837 T_5802_ValueEntry_EH
{
    // beterna USC 01.02.2018 - Objekt angelegt (OnBeforeInsertValueEntryTab_FN und OnBeforeModifyValueEntryTab_FN aus C_22_..._EH ausgelagert)


    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Table, Database::"Value Entry", 'OnBeforeInsertEvent', '', false, false)]
    local procedure OnBeforeInsertValueEntryTab_FN(var Rec: Record "Value Entry"; RunTrigger: Boolean)
    begin
        with Rec do
            "Cost Amount (LCY)" := "Cost Amount (Expected)" + "Cost Amount (Actual)";
    end;

    [EventSubscriber(ObjectType::Table, Database::"Value Entry", 'OnBeforeModifyEvent', '', false, false)]
    local procedure OnBeforeModifyValueEntryTab_FN(var Rec: Record "Value Entry"; var xRec: Record "Value Entry"; RunTrigger: Boolean)
    begin
        with Rec do
            "Cost Amount (LCY)" := "Cost Amount (Expected)" + "Cost Amount (Actual)";
    end;
}

