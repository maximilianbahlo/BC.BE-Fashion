codeunit 5232687 "BET FN Process Chain Ln Mgt"
{
    Access = Internal;

    procedure GetProcessChainTemplateLinesForProcessChain(var ProcessChainLn: Record "Process Chain Ln"; ProcessChainTemplLn: Record "Process Chain Templ Ln")
    begin
        ProcessChainLn.Validate("BET FN Sample Type", ProcessChainTemplLn."BET FN Sample Type");
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Proc Chain Handle Sales Order", OnAfterItemVariantSetFilterForCreationTargetSalesDocument, '', false, false)]
    local procedure ProcChainHandleSalesOrder_OnAfterItemVariantSetFilterForCreationTargetSalesDocument(var ItemVariant: Record "Item Variant"; var ProcessChainLn: Record "Process Chain Ln")
    var
        ProcessChainQtyType: Enum "Process Chain Qty Type";
    begin
        case ProcessChainLn."Quantity Type" of
            ProcessChainQtyType::"One Variant per Colour":
                begin
                    ProcessChainLn.TestField("BET FN Size Run Selection");
                    ProcessChainLn.TestField("BET FN Size Selection");
                    ItemVariant.SetRange("BET FN Size Run", ProcessChainLn."BET FN Size Run Selection");
                    ItemVariant.SetRange("BET FN Size", ProcessChainLn."BET FN Size Selection");
                end;
        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Proc Chain Handle Purchase Ord", OnAfterItemVariantSetFilterForCreationTargetPurchaseDocument, '', false, false)]
    local procedure ProcChainHandlePurchaseOrd_OnAfterItemVariantSetFilterForCreationTargetPurchaseDocument(var ItemVariant: Record "Item Variant"; var ProcessChainLn: Record "Process Chain Ln")
    var
        ProcessChainQtyType: Enum "Process Chain Qty Type";
    begin
        case ProcessChainLn."Quantity Type" of
            ProcessChainQtyType::"One Variant per Colour":
                begin
                    ProcessChainLn.TestField("BET FN Size Run Selection");
                    ProcessChainLn.TestField("BET FN Size Selection");

                    ItemVariant.SetRange("BET FN Size Run", ProcessChainLn."BET FN Size Run Selection");
                    ItemVariant.SetRange("BET FN Size", ProcessChainLn."BET FN Size Selection");
                end;
        end;
    end;
}
