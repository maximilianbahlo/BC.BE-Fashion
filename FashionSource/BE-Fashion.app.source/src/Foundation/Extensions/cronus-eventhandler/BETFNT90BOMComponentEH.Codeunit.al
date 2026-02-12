/// <summary>
/// Codeunit contains event subscribers for table 90 "BOM Component".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5407637 "BET FN T90BOMComponentEH"
{
    Access = Public;

    [EventSubscriber(ObjectType::Table, Database::"BOM Component", OnBeforeCopyFromItem, '', false, false)]
    local procedure OnBeforeCopyFromItem(var BOMComponent: Record "BOM Component"; xBOMComponent: Record "BOM Component"; Item: Record Item; CallingFieldNo: Integer)
    var
        BOMComponentFunctions_LC: Codeunit "BET FN BOM Component Functions";
    begin
        // [cronus-object-functions] Setzt die BOM Component No. 2.
        BOMComponentFunctions_LC.SetBOMComponent_FN(BOMComponent, Item);
    end;

    [EventSubscriber(ObjectType::Table, Database::"BOM Component", OnAfterValidateEvent, "Variant Code", false, false)]
    local procedure OnAfterValidateVariantCode(var Rec: Record "BOM Component"; var xRec: Record "BOM Component"; CurrFieldNo: Integer)
    var
        BOMComponentFunctions_LC: Codeunit "BET FN BOM Component Functions";
    begin
        // [cronus-object-functions] Fill Colour, Size Run and Size.
        BOMComponentFunctions_LC.VerifyFashionAttributes_FN(Rec, Rec.FieldNo(Rec."Variant Code"));
    end;
}

