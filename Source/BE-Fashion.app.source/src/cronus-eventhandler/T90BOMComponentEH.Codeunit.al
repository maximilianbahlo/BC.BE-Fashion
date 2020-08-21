/// <summary>
/// Codeunit contains event subscribers for table 90 "BOM Component".
/// </summary>
codeunit 5407637 T_90_BOMComponent_EH
{
    [EventSubscriber(ObjectType::Table, Database::"BOM Component", 'OnBeforeCopyFromItem', '', false, false)]
    local procedure OnBeforeCopyFromItem(var BOMComponent: Record "BOM Component"; xBOMComponent: Record "BOM Component"; Item: Record Item; CallingFieldNo: Integer)
    var
        BOMComponentFunctions_LC: Codeunit "BOM Component Functions";
    begin
        // beterna KWE 08.08.2019
        // Setzt die BOM Component No2
        // Übernommen aus TAB90 CopyFromItem().
        BOMComponentFunctions_LC.SetBOMComponent_FN(BOMComponent, Item);
    end;

    [EventSubscriber(ObjectType::Table, Database::"BOM Component", 'OnAfterValidateEvent', 'Variant Code', false, false)]
    local procedure OnAfterValidateVariantCode(var Rec: Record "BOM Component"; var xRec: Record "BOM Component"; CurrFieldNo: Integer)
    var
        BOMComponentFunctions_LC: Codeunit "BOM Component Functions";
    begin
        // beterna KWE 30.08.2019
        BOMComponentFunctions_LC.OnAfterValidateVariantCode_FN(Rec, xRec, CurrFieldNo);
    end;
}

