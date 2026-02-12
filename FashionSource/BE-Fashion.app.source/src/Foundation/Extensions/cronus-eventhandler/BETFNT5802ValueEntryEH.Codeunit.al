/// <summary>
/// Codeunit contains event subscribers for table 5802 "Value Entry".
/// Modules: [cronus-object-functions] 
/// </summary>
codeunit 5407837 "BET FN T5802ValueEntryEH"
{
    Access = Public;

    [EventSubscriber(ObjectType::Table, Database::"Value Entry", OnBeforeInsertEvent, '', false, false)]
    local procedure OnBeforeInsertValueEntryTab_FN(var Rec: Record "Value Entry"; RunTrigger: Boolean)
    var
        ValueEntryFunctions_LC: Codeunit "BET FN Value Entry Functions";
    begin
        // [cronus-object-functions] Calculate "Cost Amount (LCY)".
        ValueEntryFunctions_LC.CalcCostAmountLCY(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Value Entry", OnBeforeModifyEvent, '', false, false)]
    local procedure OnBeforeModifyValueEntryTab_FN(var Rec: Record "Value Entry"; var xRec: Record "Value Entry"; RunTrigger: Boolean)
    var
        ValueEntryFunctions_LC: Codeunit "BET FN Value Entry Functions";
    begin
        // [cronus-object-functions] Calculate "Cost Amount (LCY)".
        ValueEntryFunctions_LC.CalcCostAmountLCY(Rec);
    end;
}

