namespace BeTerna.Fashion.Commission.Test;

using BeTerna.Fashion.Commission;

/// <summary>
/// Creates a BE-terna Fashion order type and registers it as preorder and reorder type in the Fashion Setup.
/// </summary>
codeunit 91048 OrderTypeFactory
{
    Access = Public;
    Permissions =
    tabledata "BET FN Fashion Setup" = rm,
    tabledata "BET FN Order Type" = i;

    var
        LibraryUtility: Codeunit "Library - Utility";
        CommissionErrorHelper: Codeunit CommissionErrorHelper;

    /// <summary>
    /// Creates a sales order type and sets it as sales preorder and reorder type.
    /// </summary>
    /// <returns>The code of the created order type.</returns>
    procedure CreateSalesOrderType(): Code[10]
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        BETFNOrderType: Record "BET FN Order Type";
    begin
        CreateOrderType(BETFNOrderType, BETFNOrderType.Type::Sale);

        if not BETFNFashionSetup.Get() then
            CommissionErrorHelper.ThrowErrorRecordNotFound(BETFNFashionSetup.TableCaption(), '');
#pragma warning disable PC0037 // Fashion Setup belongs to a dependency; same direct write as BE-terna Fashion Tests.
        BETFNFashionSetup."Sales Preorder Order Type" := BETFNOrderType.Code;
        BETFNFashionSetup."Sales Reorder Order Type" := BETFNOrderType.Code;
#pragma warning restore PC0037
        BETFNFashionSetup.Modify(false);
        exit(BETFNOrderType.Code);
    end;

    /// <summary>
    /// Creates a purchase order type and sets it as purchase preorder and reorder type.
    /// </summary>
    /// <returns>The code of the created order type.</returns>
    procedure CreatePurchaseOrderType(): Code[10]
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        BETFNOrderType: Record "BET FN Order Type";
    begin
        CreateOrderType(BETFNOrderType, BETFNOrderType.Type::Purchase);

        if not BETFNFashionSetup.Get() then
            CommissionErrorHelper.ThrowErrorRecordNotFound(BETFNFashionSetup.TableCaption(), '');
#pragma warning disable PC0037 // Fashion Setup belongs to a dependency; same direct write as BE-terna Fashion Tests.
        BETFNFashionSetup."Purch. Preorder Order Type" := BETFNOrderType.Code;
        BETFNFashionSetup."Purch. Reorder Order Type" := BETFNOrderType.Code;
#pragma warning restore PC0037
        BETFNFashionSetup.Modify(false);
        exit(BETFNOrderType.Code);
    end;

#pragma warning disable LC0088
    local procedure CreateOrderType(var BETFNOrderType: Record "BET FN Order Type"; OrderTypeType: Option)
#pragma warning restore LC0088
    begin
        BETFNOrderType.Init();
#pragma warning disable PC0037 // Same as BE-terna Fashion Tests: order type inserted without Fashion validation.
        BETFNOrderType.Type := OrderTypeType;
        BETFNOrderType.Code := LibraryUtility.GenerateRandomCode(BETFNOrderType.FieldNo(Code), Database::"BET FN Order Type");
        BETFNOrderType."Check Availability" := false;
        BETFNOrderType."Check Season Colours" := false;
        BETFNOrderType.Description := CopyStr(LibraryUtility.GenerateRandomText(30), 1, MaxStrLen(BETFNOrderType.Description));
#pragma warning restore PC0037
        BETFNOrderType.Insert(false);
    end;
}
