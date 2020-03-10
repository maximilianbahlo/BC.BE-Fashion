codeunit 5232643 T_900_AssemblyHeader_EH
{
    // beterna KWE 23.08.2019 - angelegt
    // beterna KWE 02.09.2019 - "OnBeforeReplaceLinesFromBOM_FN", "OnValidateLocationCodeOnBeforeValidateDates_FN",
    //                          "OnValidateVariantCodeOnBeforeValidateDates_FN", "OnValidateVariantCodeOnBeforeUpdateAssemblyLines_FN" angelegt
    // beterna KWE 03.09.2019 - "OnValidateItemNoOnBeforeValidateDates_FN", "OnValidateItemNoOnAfterGetDefaultBin_FN" angelegt
    // beterna KWE 06.01.2020 - Events aus BC15CU2 angepasst

    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Table, 900, 'OnAfterValidateEvent', 'Quantity', false, false)]
    local procedure OnAfterValidateQuantity(var Rec: Record "Assembly Header"; var xRec: Record "Assembly Header"; CurrFieldNo: Integer)
    var
        AssemblyHeaderFunctions_LC: Codeunit "Assembly Header Functions";
    begin
        // beterna KWE 23.08.2019
        AssemblyHeaderFunctions_LC.OnAfterValidateQuantity_FN(Rec, xRec, CurrFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, 900, 'OnAfterValidateEvent', 'Variant Code', false, false)]
    local procedure OnAfterValidateVariantCode(var Rec: Record "Assembly Header"; var xRec: Record "Assembly Header"; CurrFieldNo: Integer)
    var
        AssemblyHeaderFunctions_LC: Codeunit "Assembly Header Functions";
    begin
        // beterna KWE 23.08.2019
        AssemblyHeaderFunctions_LC.OnAfterValidateVariantCode_FN(Rec, xRec, CurrFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, 900, 'OnBeforeReplaceLinesFromBOM', '', false, false)]
    local procedure OnBeforeReplaceLinesFromBOM(var AssemblyHeader: Record "Assembly Header"; xAssemblyHeader: Record "Assembly Header"; var ReturnValue: Boolean; var IsHandled: Boolean)
    var
        AssemblyHeaderFunctions_LC: Codeunit "Assembly Header Functions";
    begin
        // beterna KWE 02.09.2019
        AssemblyHeaderFunctions_LC.OnBeforeReplaceLinesFromBOM_FN(AssemblyHeader, xAssemblyHeader, ReturnValue, IsHandled);
    end;

    [EventSubscriber(ObjectType::Table, 900, 'OnValidateLocationCodeOnBeforeValidateDates_FN', '', false, false)]
    local procedure OnValidateLocationCodeOnBeforeValidateDates_FN(var AssemblyHeader: Record "Assembly Header"; var IsHandled: Boolean)
    var
        AssemblyHeaderFunctions_LC: Codeunit "Assembly Header Functions";
    begin
        // beterna KWE 02.09.2019
        AssemblyHeaderFunctions_LC.OnValidateLocationCodeOnBeforeValidateDates_FN(AssemblyHeader, IsHandled);
    end;

    [EventSubscriber(ObjectType::Table, 900, 'OnValidateVariantCodeOnBeforeValidateDates', '', false, false)]
    local procedure OnValidateVariantCodeOnBeforeValidateDates(var AssemblyHeader: Record "Assembly Header"; xAssemblyHeader: Record "Assembly Header"; var IsHandled: Boolean)
    var
        AssemblyHeaderFunctions_LC: Codeunit "Assembly Header Functions";
    begin
        // beterna KWE 02.09.2019
        AssemblyHeaderFunctions_LC.OnValidateVariantCodeOnBeforeValidateDates_FN(AssemblyHeader, IsHandled);
    end;

    [EventSubscriber(ObjectType::Table, 900, 'OnValidateVariantCodeOnBeforeUpdateAssemblyLines', '', false, false)]
    local procedure OnValidateVariantCodeOnBeforeUpdateAssemblyLines(var AssemblyHeader: Record "Assembly Header"; xAssemblyHeader: Record "Assembly Header"; CurrentFieldNo: Integer; CurrentFieldNum: Integer; var IsHandled: Boolean)
    var
        AssemblyHeaderFunctions_LC: Codeunit "Assembly Header Functions";
    begin
        // beterna KWE 02.09.2019
        AssemblyHeaderFunctions_LC.OnValidateVariantCodeOnBeforeUpdateAssemblyLines_FN(AssemblyHeader, xAssemblyHeader, CurrentFieldNo, CurrentFieldNum, IsHandled);
    end;

    [EventSubscriber(ObjectType::Table, 900, 'OnValidateItemNoOnBeforeValidateDates', '', false, false)]
    local procedure OnValidateItemNoOnBeforeValidateDates(var AssemblyHeader: Record "Assembly Header"; xAssemblyHeader: Record "Assembly Header"; var IsHandled: Boolean)
    var
        AssemblyHeaderFunctions_LC: Codeunit "Assembly Header Functions";
    begin
        // beterna KWE 03.09.2019
        AssemblyHeaderFunctions_LC.OnValidateItemNoOnBeforeValidateDates_FN(AssemblyHeader, IsHandled);
    end;

    [EventSubscriber(ObjectType::Table, 900, 'OnValidateItemNoOnAfterGetDefaultBin', '', false, false)]
    local procedure OnValidateItemNoOnAfterGetDefaultBin(var AssemblyHeader: Record "Assembly Header"; Item: Record Item)
    var
        AssemblyHeaderFunctions_LC: Codeunit "Assembly Header Functions";
    begin
        // beterna KWE 03.09.2019
        AssemblyHeaderFunctions_LC.OnValidateItemNoOnAfterGetDefaultBin_FN(AssemblyHeader, Item);
    end;
}

