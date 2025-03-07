codeunit 92095 "BET FN Lib Purchase"
{
    var
        BETFNLibCore: Codeunit "BET FN Lib Core";

    /// <summary>
    /// Create a new BET FN Order Type (Purchase) record with a random code and description.
    /// </summary>
    /// <param name="BETFNOrderType"></param>
    /// <param name="CheckAvailability"></param>
    /// <param name="CheckSeasonColours"></param>
    procedure CreateOrderType(var BETFNOrderType: Record "BET FN Order Type"; CheckAvailability: Boolean; CheckSeasonColours: Boolean)
    begin
        BETFNLibCore.CreateOrderType(BETFNOrderType, BETFNOrderType.Type::Purchase, CheckAvailability, CheckSeasonColours);
    end;

    /// <summary>
    /// Set "Purch. Preorder Order Type" and "Purch. Reorder Order Type" on the BET FN Fashion Setup record.
    /// </summary>
    /// <param name="PurchasePreOrderType"></param>
    /// <param name="PurchaseReorderType"></param>
    procedure SetOrderTypesOnFashionSetup(PurchasePreOrderType: Code[10]; PurchaseReorderType: Code[10])
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Purch. Preorder Order Type" := PurchasePreOrderType;
        BETFNFashionSetup."Purch. Reorder Order Type" := PurchaseReorderType;
        BETFNFashionSetup.Modify();
    end;
}