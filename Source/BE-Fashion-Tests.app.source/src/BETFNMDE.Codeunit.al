codeunit 92046 "BET FN MDE"
{
    Subtype = Test;
    TestPermissions = Disabled;
    var
        BETFNLibraryPurchase: Codeunit "BET FN Library - Purchase";
        BETFNLibraryMDE: Codeunit "BET FN Library MDE";
        Assert: Codeunit Assert;
        DemoSetupRun: Boolean;
        FieldOnTableTxt: Label '%1 on %2', Comment = '%1 is Field Name, %2 is Tablecaption';

    [Test]
    procedure PutAway()
    var
        Location: Record Location;
        PurchaseHeader: Record "Purchase Header";
        WarehouseReceiptHeader: Record "Warehouse Receipt Header";
        PostedWhseReceiptHeader: Record "Posted Whse. Receipt Header";
        TargetBin: Record Bin;
    begin
        // [FEATURE] [WAREHOUSE] [MDE]
        // [SCENARIO] [Put Away Items from a posted Warehouse Receipt]

        // [GIVEN] Fashion Demo Setup
        CallDemoSetup();

        // [GIVEN] Bin Mandatory Location
        Location := BETFNLibraryMDE.GetBinMandatoryLocationForMDE();

        // [GIVEN] Create Posted Whse. Receipt
        BETFNLibraryPurchase.CreatePurchaseOrder_FN(PurchaseHeader, Location.Code, '');
        BETFNLibraryPurchase.CreateWarehouseReceiptFromPurchOrder(WarehouseReceiptHeader, PurchaseHeader);
        BETFNLibraryPurchase.SetQtyToReceive(WarehouseReceiptHeader);
        BETFNLibraryPurchase.ReceiveWarehouseDocument_FN(PurchaseHeader."No.", 0, false);
        PostedWhseReceiptHeader := BETFNLibraryPurchase.GetLastPostedWhseReceipt(WarehouseReceiptHeader."No.");

        // [GIVEN] Target Bin Code
        TargetBin := BETFNLibraryMDE.CreatePickingBin(Location.Code);

        // [WHEN] Put Away is processed
        BETFNLibraryMDE.ProcessPutAway(PostedWhseReceiptHeader, TargetBin.Code);

        // [THEN] 
        VerifyPutAway(PostedWhseReceiptHeader, TargetBin.Code);
    end;

    #region Verify Functions
    local procedure VerifyPutAway(PostedWhseReceiptHeader: Record "Posted Whse. Receipt Header"; TargeBinCode: Code[20])
    var
        Location: Record Location;
        PostedWhseReceiptLine: Record "Posted Whse. Receipt Line";
    begin
        Location.Get(PostedWhseReceiptHeader."Location Code");
        PostedWhseReceiptLine.Reset();
        PostedWhseReceiptLine.SetRange("No.", PostedWhseReceiptHeader."No.");

        PostedWhseReceiptLine.FindSet(false);
        repeat
            VerifyBinContentForPutAway(PostedWhseReceiptLine, Location, TargeBinCode);
        until PostedWhseReceiptLine.Next() = 0;
    end;

    local procedure VerifyBinContentForPutAway(PostedWhseReceiptLine: Record "Posted Whse. Receipt Line"; Location: Record Location; TargetBinCode: Code[20])
    var
        BinContent: Record "Bin Content";
    begin
        BinContent.Reset();
        BinContent.SetRange("Location Code", Location.Code);
        BinContent.SetRange("Bin Code", TargetBinCode);
        BinContent.SetRange("Item No.", PostedWhseReceiptLine."Item No.");
        BinContent.SetRange("Variant Code", PostedWhseReceiptLine."Variant Code");

        Assert.RecordIsNotEmpty(BinContent);

        BinContent.FindLast();

        BinContent.CalcFields(Quantity);

        Assert.AreEqual(PostedWhseReceiptLine.Quantity, BinContent.Quantity, StrSubstNo(FieldOnTableTxt, BinContent.FieldCaption(Quantity), BinContent.TableCaption));
    end;
    #endregion Verify Functions

    #region Helper
    procedure CallDemoSetup()
    var
        BETFNDemoCreateData: Codeunit "BET FN Demo Create Data";
    begin
        if DemoSetupRun then
            exit;

        DemoSetupRun := true;
        BETFNDemoCreateData.Run();  // Must be refactored, called from every Testcodeunit
    end;

    #endregion Helper
}