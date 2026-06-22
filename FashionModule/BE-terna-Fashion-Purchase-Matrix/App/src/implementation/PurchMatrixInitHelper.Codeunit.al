namespace BeTerna.Fashion.Purchase.OrderMatrix.Implementation;

using BeTerna.Fashion.Inventory.Lot.Document;
using BeTerna.Fashion.Purchase.OrderMatrix.Document;
using BeTerna.Fashion.Purchase.OrderMatrix.Utility;
using Microsoft.Purchases.Document;

/// <summary>
/// Helper codeunit for purchase matrix initialization lookups.
/// </summary>
/// <remarks>
/// Keeps data-loading and header-filter preparation logic out of orchestration code.
/// </remarks>
codeunit 5618900 "Purch Matrix Init Helper"
{
    Access = Internal;
    Permissions =
        tabledata "BET FN Colours Assigned" = R,
        tabledata "Purchase Header" = R,
        tabledata "Purch Matrix Header" = R;

    internal procedure ReloadPurchaseHeaderForInitialize(PurchaseLine: Record "Purchase Line"; var PurchaseHeader: Record "Purchase Header")
    var
        POMErrorHelper: Codeunit "POM Error Helper";
    begin
        if not PurchaseHeader.Get(PurchaseLine."Document Type", PurchaseLine."Document No.") then
            POMErrorHelper.ThrowPurchaseHeaderNotFoundError(PurchaseLine."Document Type", PurchaseLine."Document No.");
    end;

    internal procedure PrepareAssignedColoursForInitialize(PurchaseLine: Record "Purchase Line"; var BETFNColoursAssigned: Record "BET FN Colours Assigned"; var FirstColour: Code[35])
    var
        POMErrorHelper: Codeunit "POM Error Helper";
    begin
        BETFNColoursAssigned.Reset();
        BETFNColoursAssigned.SetRange("Item No.", PurchaseLine."No.");
        BETFNColoursAssigned.SetLoadFields("Colour Code");
        if not BETFNColoursAssigned.Find('-') then
            POMErrorHelper.ThrowItemNotFoundError(PurchaseLine."No.");

        FirstColour := BETFNColoursAssigned."Colour Code";
    end;

    internal procedure SetPurchMatrixHeaderFilterForColour(PurchaseLine: Record "Purchase Line"; ColourCode: Code[35]; var PurchMatrixHeaderExist: Record "Purch Matrix Header")
    begin
        PurchMatrixHeaderExist.Reset();
        PurchMatrixHeaderExist.SetRange("Source Type", PurchaseLine."Document Type");
        PurchMatrixHeaderExist.SetRange("Source No.", PurchaseLine."Document No.");
        PurchMatrixHeaderExist.SetRange("Item No.", PurchaseLine."No.");
        PurchMatrixHeaderExist.SetRange("Colour", ColourCode);
    end;
}
