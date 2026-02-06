namespace BeTerna.Fashion.Test.Pdm;
using Microsoft.Inventory.Item;
using BeTerna.PDM.ProcessChain.Document;
using BeTerna.Fashion.Test.Inventory;

codeunit 92106 "Process Chain"
{
    Subtype = Test;
    TestPermissions = Disabled;
    TestType = IntegrationTest;
    Access = Internal;

    var
        IsInitialized: Boolean;

    [Test]
    [HandlerFunctions('ExpectedConfirmHandler')]

    procedure TestProcessChain()
    begin
        TestProcessChainItem(0);           // Item - DateCalculation Forward
        TestProcessChainItem(1);           // Item - DateCalculation Backward
        TestProcessChainPurchaseOrder(0);  // Purchase Order - DateCalculation Forward
        TestProcessChainPurchaseOrder(1);  // Purchase Order - DateCalculation Backward
    end;

#pragma warning disable LC0088
    local procedure TestProcessChainItem(DateCalcDirection: Option Forward,Backward)
#pragma warning restore LC0088
    var
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        ProcessChainHdr: Record "Process Chain Hdr";
        ProcessChainLn: Record "Process Chain Ln";
        LibaryProcessChain: Codeunit "Libary Process Chain";
        BETFNLibInventory: Codeunit "BET FN Library - Inventory";
        Result: Boolean;
    begin
        // Initialize the process chain
        Initialize();

        // [GIVEN] 
        BETFNLibInventory.CreateItemWithDifferentVariants(Item, ItemVariant, 5);

        // [WHEN] 
        case DateCalcDirection of
            DateCalcDirection::Forward:
                LibaryProcessChain.CreateProcessChainDocumentForItemWithTemplateAndDateCalculationForward(Item, ProcessChainHdr);
            DateCalcDirection::Backward:
                LibaryProcessChain.CreateProcessChainDocumentForItemWithTemplateAndDateCalculationBackward(Item, ProcessChainHdr);
        end;

        // [THEN] 
        Result := false;
        ProcessChainLn.Reset();
        ProcessChainLn.SetRange("Document No.", ProcessChainHdr."No.");
        Result := not ProcessChainLn.IsEmpty();
        if not Result then
            Error('Process chain execution failed.');
    end;

#pragma warning disable LC0088
    local procedure TestProcessChainPurchaseOrder(DateCalcDirection: Option Forward,Backward)
#pragma warning restore LC0088
    var
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        ProcessChainHdr: Record "Process Chain Hdr";
        ProcessChainLn: Record "Process Chain Ln";
        LibaryProcessChain: Codeunit "Libary Process Chain";
        BETFNLibInventory: Codeunit "BET FN Library - Inventory";
        Result: Boolean;
    begin
        // Initialize the process chain
        Initialize();


        // [GIVEN] 
        BETFNLibInventory.CreateItemWithDifferentVariants(Item, ItemVariant, 5);

        // [WHEN] 
        case DateCalcDirection of
            DateCalcDirection::Forward:
                LibaryProcessChain.CreateProcessChainDocumentForItemWithTemplateAndDateCalculationForward(Item, ProcessChainHdr);
            DateCalcDirection::Backward:
                LibaryProcessChain.CreateProcessChainDocumentForItemWithTemplateAndDateCalculationBackward(Item, ProcessChainHdr);
        end;

        // [THEN] 
        Result := false;
        ProcessChainLn.Reset();
        ProcessChainLn.SetRange("Document No.", ProcessChainHdr."No.");
        Result := not ProcessChainLn.IsEmpty();
        if not Result then
            Error('Process chain execution failed.');

    end;


    [ConfirmHandler]
    procedure ExpectedConfirmHandler(Question: Text[1024]; var Reply: Boolean)
    // Call the following in the Test function
    //   LibraryVariableStorage.Enqueue('ExpectedConfirmText');
    //   LibraryVariableStorage.Enqueue(true); // or false, depending of the reply you want if below question is asked. Any other question will throw an error
    begin
        Reply := true;
        //Assert.ExpectedMessage(LibraryVariableStorage.DequeueText(), Question);
        //Reply := LibraryVariableStorage.DequeueBoolean();
    end;


    local procedure Initialize()
    var
        BETFNLazySetup: Codeunit BeTerna.Fashion.Test.LazySetup."BET FN Lazy Setup";
        LibaryProcessChain: Codeunit "Libary Process Chain";
    begin
        if IsInitialized then
            exit;

        // Execute standard data creation common for every Test
        BETFNLazySetup.Run();
        LibaryProcessChain.InsetSetupTables();

        IsInitialized := true;
    end;
}