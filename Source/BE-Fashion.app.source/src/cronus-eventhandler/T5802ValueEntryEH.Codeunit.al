/// <summary>
/// Codeunit contains event subscribers for table 5802 "Value Entry".
/// </summary>
codeunit 5407837 T_5802_ValueEntry_EH
{
    [EventSubscriber(ObjectType::Table, Database::"Value Entry", 'OnBeforeInsertEvent', '', false, false)]
    local procedure OnBeforeInsertValueEntryTab_FN(var Rec: Record "Value Entry"; RunTrigger: Boolean)
    begin
        Rec."Cost Amount (LCY)" := Rec."Cost Amount (Expected)" + Rec."Cost Amount (Actual)";
    end;

    [EventSubscriber(ObjectType::Table, Database::"Value Entry", 'OnBeforeModifyEvent', '', false, false)]
    local procedure OnBeforeModifyValueEntryTab_FN(var Rec: Record "Value Entry"; var xRec: Record "Value Entry"; RunTrigger: Boolean)
    begin
        Rec."Cost Amount (LCY)" := Rec."Cost Amount (Expected)" + Rec."Cost Amount (Actual)";
    end;
}

