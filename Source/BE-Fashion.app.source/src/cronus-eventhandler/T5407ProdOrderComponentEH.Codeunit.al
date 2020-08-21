/// <summary>
/// Codeunit contains event subscribers for table 5407 "Prod. Order Component".
/// </summary>
codeunit 5232648 T_5407_ProdOrderComponent_EH
{
    [EventSubscriber(ObjectType::Table, Database::"Prod. Order Component", 'OnAfterValidateEvent', 'Variant Code', false, false)]
    local procedure OnAfterValidateVariantCode(var Rec: Record "Prod. Order Component"; var xRec: Record "Prod. Order Component"; CurrFieldNo: Integer)
    var
        ProdOrderComponentFunction_LC: Codeunit "Prod. Order Component Function";
    begin
        // beterna KWE 19.08.2019
        ProdOrderComponentFunction_LC.GetVariant_FN(Rec);
    end;
}

