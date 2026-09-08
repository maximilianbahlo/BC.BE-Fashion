/// <summary>
/// Codeunit contains event subscribers for table 900 "Assembly Header".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5232643 "BET FN T900AssemblyHeaderEH"
{
    Access = Public;

    [EventSubscriber(ObjectType::Table, Database::"Assembly Header", OnAfterValidateEvent, Quantity, false, false)]
    local procedure AssemblyHeader_OnAfterValidateEvent_Quantity(var Rec: Record "Assembly Header"; var xRec: Record "Assembly Header"; CurrFieldNo: Integer)
    var
        AssemblyHeaderFunctions_LC: Codeunit "BET FN Assembly Header Funcs";
    begin
        // [cronus-object-functions]
        AssemblyHeaderFunctions_LC.CallUpdateUnitCost(Rec, xRec, CurrFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Assembly Header", OnAfterValidateEvent, "Variant Code", false, false)]
    local procedure AssemblyHeader_OnAfterValidateEvent_VariantCode(var Rec: Record "Assembly Header"; var xRec: Record "Assembly Header"; CurrFieldNo: Integer)
    var
        AssemblyHeaderFunctions_LC: Codeunit "BET FN Assembly Header Funcs";
    begin
        // [cronus-object-functions]
        AssemblyHeaderFunctions_LC.VerifyFashionAttributes_FN(Rec, Rec.FieldNo(Rec."Variant Code"));

        // [cronus-object-functions]
        AssemblyHeaderFunctions_LC.CallUpdateUnitCost(Rec, xRec, CurrFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Assembly Header", OnBeforeReplaceLinesFromBOM, '', false, false)]
    local procedure AssemblyHeader_OnBeforeReplaceLinesFromBOM(var AssemblyHeader: Record "Assembly Header"; xAssemblyHeader: Record "Assembly Header"; var ReturnValue: Boolean; var IsHandled: Boolean)
    var
        AssemblyHeaderFunctions_LC: Codeunit "BET FN Assembly Header Funcs";
    begin
        // [cronus-object-functions] Replaces ReplaceLinesFromBOM.
        AssemblyHeaderFunctions_LC.OnBeforeReplaceLinesFromBOM_FN(AssemblyHeader, xAssemblyHeader, ReturnValue, IsHandled);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Assembly Header", OnValidateVariantCodeOnBeforeValidateDates, '', false, false)]
    local procedure AssemblyHeader_OnValidateVariantCodeOnBeforeValidateDates(var AssemblyHeader: Record "Assembly Header"; var IsHandled: Boolean)
    var
        AssemblyHeaderFunctions_LC: Codeunit "BET FN Assembly Header Funcs";
    begin
        // [cronus-object-functions] 
        AssemblyHeaderFunctions_LC.OnValidateVariantCodeOnBeforeValidateDates_FN(AssemblyHeader, IsHandled);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Assembly Header", OnValidateVariantCodeOnBeforeUpdateAssemblyLines, '', false, false)]
    local procedure AssemblyHeader_OnValidateVariantCodeOnBeforeUpdateAssemblyLines(var AssemblyHeader: Record "Assembly Header"; xAssemblyHeader: Record "Assembly Header"; CurrentFieldNo: Integer; CurrentFieldNum: Integer; var IsHandled: Boolean)
    var
        AssemblyHeaderFunctions_LC: Codeunit "BET FN Assembly Header Funcs";
    begin
        // [cronus-object-functions]
        AssemblyHeaderFunctions_LC.OnValidateVariantCodeOnBeforeUpdateAssemblyLines_FN(AssemblyHeader, xAssemblyHeader, CurrentFieldNo, CurrentFieldNum, IsHandled);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Assembly Header", OnValidateItemNoOnBeforeValidateDates, '', false, false)]
    local procedure AssemblyHeader_OnValidateItemNoOnBeforeValidateDates(var AssemblyHeader: Record "Assembly Header"; var IsHandled: Boolean)
    var
        AssemblyHeaderFunctions_LC: Codeunit "BET FN Assembly Header Funcs";
    begin
        // [cronus-object-functions]
        AssemblyHeaderFunctions_LC.OnValidateItemNoOnBeforeValidateDates_FN(AssemblyHeader, IsHandled);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Assembly Header", OnValidateItemNoOnAfterGetDefaultBin, '', false, false)]
    local procedure AssemblyHeader_OnValidateItemNoOnAfterGetDefaultBin(var AssemblyHeader: Record "Assembly Header"; Item: Record Item)
    var
        AssemblyHeaderFunctions_LC: Codeunit "BET FN Assembly Header Funcs";
    begin
        // [cronus-object-functions]
        AssemblyHeaderFunctions_LC.OnValidateItemNoOnAfterGetDefaultBin_FN(AssemblyHeader, Item);
    end;
}

