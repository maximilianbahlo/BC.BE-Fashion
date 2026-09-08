/// <summary>
/// Codeunit contains event subscribers for table 901 "Assembly Line".
/// </summary>
codeunit 5232644 "BET FN T901AssemblyLineEH"
{
    Access = Public;

    [EventSubscriber(ObjectType::Table, Database::"Assembly Line", OnAfterCopyFromItem, '', false, false)]
    local procedure AssemblyLine_OnAfterCopyFromItem(var AssemblyLine: Record "Assembly Line"; Item: Record Item; AssemblyHeader: Record "Assembly Header")
    var
        AssemblyLineFunctions_LC: Codeunit "BET FN Assembly Line Functions";
    begin
        // [cronus-object-functions] 
        AssemblyLineFunctions_LC.OnAfterCopyFromItem_FN(AssemblyLine, Item, AssemblyHeader);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Assembly Line", OnAfterValidateEvent, "Location Code", false, false)]
    local procedure AssemblyLine_OnAfterValidateEvent_LocationCode(var Rec: Record "Assembly Line"; var xRec: Record "Assembly Line"; CurrFieldNo: Integer)
    var
        AssemblyLineFunctions_LC: Codeunit "BET FN Assembly Line Functions";
    begin
        // [cronus-object-functions] 
        AssemblyLineFunctions_LC.OnAfterValidateLocationCode_FN(Rec, xRec, CurrFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Assembly Line", OnAfterValidateEvent, "Variant Code", false, false)]
    local procedure AssemblyLine_OnAfterValidateEvent_VariantCode(var Rec: Record "Assembly Line"; var xRec: Record "Assembly Line"; CurrFieldNo: Integer)
    var
        AssemblyLineFunctions_LC: Codeunit "BET FN Assembly Line Functions";
    begin
        // [cronus-object-functions] 
        AssemblyLineFunctions_LC.OnAfterValidateVariantCode_FN(Rec, xRec, CurrFieldNo);
    end;
}

