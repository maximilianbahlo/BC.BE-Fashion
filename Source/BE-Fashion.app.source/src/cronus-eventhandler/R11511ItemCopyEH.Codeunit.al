codeunit 5407846 R_11511_ItemCopy_EH
{
    // beterna KWE 28.01.2020 - Report 11511 auf Cronus zurückgesetzt. Events temporär deaktiviert

    trigger OnRun()
    begin
    end;

    // [EventSubscriber(ObjectType::Report, Report::"Item Copy", 'OnAfterCopyItem_FN', '', false, false)]
    // local procedure OnAfterCopyItem_FN(var SourceItem: Record Item; var TargetItem: Record Item; CopyFashionDoc: Boolean; CopyOnlyColours: Boolean)
    // var
    //     ItemCopyFunctions_LC: Codeunit "Item Copy Functions";
    // begin
    //     if not TargetItem.IsTemporary() then begin
    //         ItemCopyFunctions_LC.OnAfterCopyItem_FN(SourceItem, TargetItem, CopyFashionDoc, CopyOnlyColours);
    //     end;
    // end;

    // [EventSubscriber(ObjectType::Report, Report::"Item Copy", 'OnBeforeSetTargetItemNo_FN', '', false, false)]
    // local procedure OnBeforeSetTargetItemNo_FN(var NewNoSeries: Code[20]; NewItemNo: Code[20]; SourceItem: Record Item)
    // var
    //     ItemCopyFunctions_LC: Codeunit "Item Copy Functions";
    // begin
    //     // beterna CLI 29.10.19    
    //     ItemCopyFunctions_LC.OnBeforeSetTargetItemNo_FN(NewNoSeries, NewItemNo, SourceItem);
    // end;

    // [EventSubscriber(ObjectType::Report, Report::"Item Copy", 'OnBeforeCopyVariants_FN', '', false, false)]
    // local procedure OnBeforeCopyVariants_FN(FromItemNo: Code[20]; ToItemNo: Code[20]; CopyVariants: Boolean; CopySelectVariants: Boolean; CopyOnlyColours: Boolean; var IsHandled: Boolean)
    // var
    //     ItemCopyFunctions_LC: Codeunit "Item Copy Functions";
    // begin
    //     // beterna CLI 29.10.19    
    //     ItemCopyFunctions_LC.OnBeforeCopyVariants_FN(FromItemNo, ToItemNo, CopyVariants, CopySelectVariants, CopyOnlyColours, IsHandled);
    // end;

    // [EventSubscriber(ObjectType::Report, Report::"Item Copy", 'OnCopyItemSalesPrice_FN', '', false, false)]
    // local procedure OnCopyItemSalesPrice_FN(var SalesPrice: Record "Sales Price"; FromItemNo: Code[20]; ToItemNo: Code[20]; var IsHandled: Boolean)
    // var
    //     ItemCopyFunctions_LC: Codeunit "Item Copy Functions";
    // begin
    //     // beterna CLI 29.10.19    
    //     ItemCopyFunctions_LC.OnCopyItemSalesPrice_FN(SalesPrice, FromItemNo, ToItemNo, IsHandled);
    // end;

    // [EventSubscriber(ObjectType::Report, Report::"Item Copy", 'OnCopySalesLineDiscounts_FN', '', false, false)]
    // local procedure OnCopySalesLineDiscounts_FN(var SalesLineDiscount: Record "Sales Line Discount"; FromItemNo: Code[20]; ToItemNo: Code[20]; var IsHandled: Boolean)
    // var
    //     ItemCopyFunctions_LC: Codeunit "Item Copy Functions";
    // begin
    //     // beterna CLI 29.10.19    
    //     ItemCopyFunctions_LC.OnCopySalesLineDiscounts_FN(SalesLineDiscount, FromItemNo, ToItemNo, IsHandled);
    // end;

    // [EventSubscriber(ObjectType::Report, Report::"Item Copy", 'OnCopyPurchasePrices_FN', '', false, false)]
    // local procedure OnCopyPurchasePrices_FN(var PurchasePrice: Record "Purchase Price"; FromItemNo: Code[20]; ToItemNo: Code[20]; var IsHandled: Boolean)
    // var
    //     ItemCopyFunctions_LC: Codeunit "Item Copy Functions";
    // begin
    //     // beterna CLI 30.10.19    
    //     ItemCopyFunctions_LC.OnCopyPurchasePrices_FN(PurchasePrice, FromItemNo, ToItemNo, IsHandled);
    // end;


    // [EventSubscriber(ObjectType::Report, Report::"Item Copy", 'OnCopyPurchaseLineDiscounts_FN', '', false, false)]
    // local procedure OnCopyPurchaseLineDiscounts_FN(var PurchLineDiscount: Record "Purchase Line Discount"; FromItemNo: Code[20]; ToItemNo: Code[20]; var IsHandled: Boolean)
    // var
    //     ItemCopyFunctions_LC: Codeunit "Item Copy Functions";
    // begin
    //     // beterna CLI 30.10.19    
    //     ItemCopyFunctions_LC.OnCopyPurchaseLineDiscounts_FN(PurchLineDiscount, FromItemNo, ToItemNo, IsHandled);
    // end;
}

