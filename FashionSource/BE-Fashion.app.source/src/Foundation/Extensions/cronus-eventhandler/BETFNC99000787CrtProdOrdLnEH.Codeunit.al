/// <summary>
/// Codeunit contains event subscribers for codeunit 99000787 "Create Prod. Order Lines".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5407625 "BET FN C99000787CrtProdOrdLnEH"
{
    Access = Public;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Create Prod. Order Lines", OnBeforeCopy, '', false, false)]
    local procedure CreateProdOrderLines_OnBeforeCopy(var ProductionOrder: Record "Production Order"; Direction: Option Forward,Backward; VariantCode: Code[10]; LetDueDateDecrease: Boolean; var ErrorOccured: Boolean; var IsHandled: Boolean)
    var
        CreateProdOrderLinesFunc_LC: Codeunit "BET FN Crt Prod Ord Lns Func";
    begin
        // [cronus-object-functions] Replace Copy() for FN Source Type.
        if ProductionOrder."Source Type" = ProductionOrder."Source Type"::"BET FN Item Group" then
            CreateProdOrderLinesFunc_LC.CopyLine(ProductionOrder, Direction, VariantCode, LetDueDateDecrease, ErrorOccured, IsHandled);
    end;
}

