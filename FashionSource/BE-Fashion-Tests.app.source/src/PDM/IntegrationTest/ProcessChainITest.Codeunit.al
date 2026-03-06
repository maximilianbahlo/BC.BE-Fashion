namespace BeTerna.Fashion.Test.Pdm;
using Microsoft.Inventory.Item;
using Microsoft.Inventory.Location;
using Microsoft.Purchases.Document;
using BeTerna.PDM.ProcessChain.Document;
using BeTerna.Fashion.Test.Inventory;
using BeTerna.Fashion.Test.Purchase;

codeunit 92106 "Process Chain ITest"
{
    Subtype = Test;
    TestPermissions = Disabled;
    TestType = IntegrationTest;
    Access = Internal;

    var
        Assert: Codeunit Assert;
        LibraryWarehouse: Codeunit "Library - Warehouse";
        PurchaseScenario: Codeunit "PurchaseScenario";
        IsInitialized: Boolean;
        ProcessChainHeaderMissingErr: Label 'Process chain header was not created.';
        ProcessChainLineMissingErr: Label 'Process chain execution failed. No process chain lines for document %1.', Comment = '%1 = Process Chain Header No.';

    [Test]
    [HandlerFunctions('ExpectedConfirmHandler')]
    procedure TestProcessChainItemDateCalculationForward()
    begin
        TestProcessChainItem(0);
    end;

    [Test]
    [HandlerFunctions('ExpectedConfirmHandler')]
    procedure TestProcessChainItemDateCalculationBackward()
    begin
        TestProcessChainItem(1);
    end;

    [Test]
    [HandlerFunctions('ExpectedConfirmHandler')]
    procedure TestProcessChainPurchaseOrderDateCalculationForward()
    begin
        TestProcessChainPurchaseOrder(0);
    end;

    [Test]
    [HandlerFunctions('ExpectedConfirmHandler')]
    procedure TestProcessChainPurchaseOrderDateCalculationBackward()
    begin
        TestProcessChainPurchaseOrder(1);
    end;

#pragma warning disable LC0088
    local procedure TestProcessChainItem(DateCalcDirection: Option Forward,Backward)
#pragma warning restore LC0088
    var
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        ProcessChainHdr: Record "Process Chain Hdr";
        ProcessChainScenario: Codeunit "ProcessChainScenario";
        InventoryScenario: Codeunit "InventoryScenario";
    begin
        Initialize();

        // [GIVEN]
        InventoryScenario.CreateItemWithDifferentVariants(Item, ItemVariant, 5);

        // [WHEN]
        case DateCalcDirection of
            DateCalcDirection::Forward:
                ProcessChainScenario.CreateProcessChainDocumentForItemWithTemplateAndDateCalculationForward(Item, ProcessChainHdr);
            DateCalcDirection::Backward:
                ProcessChainScenario.CreateProcessChainDocumentForItemWithTemplateAndDateCalculationBackward(Item, ProcessChainHdr);
        end;

        // [THEN]
        AssertProcessChainCreated(ProcessChainHdr);
    end;

#pragma warning disable LC0088
    local procedure TestProcessChainPurchaseOrder(DateCalcDirection: Option Forward,Backward)
#pragma warning restore LC0088
    var
        Location: Record Location;
        PurchaseHeader: Record "Purchase Header";
        ProcessChainHdr: Record "Process Chain Hdr";
        ProcessChainScenario: Codeunit "ProcessChainScenario";
    begin
        Initialize();

        // [GIVEN]
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false);
        PurchaseScenario.CreateSingleLinePurchaseOrder(PurchaseHeader, Location.Code, '');

        // [WHEN]
        case DateCalcDirection of
            DateCalcDirection::Forward:
                ProcessChainScenario.CreateProcessChainDocumentForPurchaseOrderWithTemplateAndDateCalculationForward(PurchaseHeader, ProcessChainHdr);
            DateCalcDirection::Backward:
                ProcessChainScenario.CreateProcessChainDocumentForPurchaseOrderWithTemplateAndDateCalculationBackward(PurchaseHeader, ProcessChainHdr);
        end;

        // [THEN]
        AssertProcessChainCreated(ProcessChainHdr);
    end;

    local procedure AssertProcessChainCreated(ProcessChainHdr: Record "Process Chain Hdr")
    var
        ProcessChainLn: Record "Process Chain Ln";
    begin
        Assert.IsTrue(ProcessChainHdr."No." <> '', ProcessChainHeaderMissingErr);
        ProcessChainLn.Reset();
        ProcessChainLn.SetRange("Document No.", ProcessChainHdr."No.");
        Assert.IsFalse(ProcessChainLn.IsEmpty(), StrSubstNo(ProcessChainLineMissingErr, ProcessChainHdr."No."));
    end;

    [ConfirmHandler]
    procedure ExpectedConfirmHandler(_Question: Text[1024]; var Reply: Boolean)
    begin
        Reply := true;
    end;


    local procedure Initialize()
    var
        BETFNLazySetup: Codeunit BeTerna.Fashion.Test.LazySetup."LazySetupFixture";
        ProcessChainScenario: Codeunit "ProcessChainScenario";
    begin
        if IsInitialized then
            exit;

        // Execute standard data creation common for every Test
        BETFNLazySetup.Run();
        ProcessChainScenario.InsetSetupTables();

        IsInitialized := true;
        Commit();
    end;
}
