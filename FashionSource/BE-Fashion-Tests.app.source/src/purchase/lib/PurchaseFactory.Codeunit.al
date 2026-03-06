namespace BeTerna.Fashion.Test.Purchase;

using Microsoft.Purchases.Vendor;
using Microsoft.Finance.VAT.Setup;
using BeTerna.Fashion.Test.Inventory;

codeunit 92095 PurchaseFactory
{
    Access = Public;

    var
        LibraryPurchase: Codeunit "Library - Purchase";
        CoreHelper: Codeunit CoreHelper;
        LibraryERM: Codeunit "Library - ERM";

    procedure CreateVendorWithVATBusinessPostingGroup(var Vendor: Record Vendor)
    var
        VATBusinessPostingGroup: Record "VAT Business Posting Group";
    begin
        LibraryERM.FindVATBusinessPostingGroup(VATBusinessPostingGroup);
        Vendor.Get(LibraryPurchase.CreateVendorWithVATBusPostingGroup(VATBusinessPostingGroup.Code));
    end;

    /// <summary>
    /// Create a new BET FN Order Type (Purchase) record with a random code and description.
    /// </summary>
    /// <param name="BETFNOrderType"></param>
    /// <param name="CheckAvailability"></param>
    /// <param name="CheckSeasonColours"></param>
    procedure CreateOrderType(var BETFNOrderType: Record "BET FN Order Type"; CheckAvailability: Boolean; CheckSeasonColours: Boolean)
    begin
        CoreHelper.CreateOrderType(BETFNOrderType, BETFNOrderType.Type::Purchase, CheckAvailability, CheckSeasonColours);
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