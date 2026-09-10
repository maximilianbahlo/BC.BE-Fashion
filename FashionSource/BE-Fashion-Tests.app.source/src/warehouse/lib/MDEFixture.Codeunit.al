namespace BeTerna.Fashion.Test.Warehouse;

using BeTerna.Fashion.Test.LazySetup;
using BeTerna.Fashion.Test.Inventory;

/// <summary>
/// This codeunit provides the common Fashion test environment baseline required
/// by MDE integration tests.
///
/// Per the Fixture role documented in
/// docs/Test-Library-Types-and-Test-Levels.md ("prepares baseline test context
/// and reusable preconditions"), this setup belongs here rather than in
/// MDEScenario - a *Scenario codeunit orchestrates business flows, it is not
/// meant to hold shared baseline/precondition setup.
///
/// Used by both "MDE ITest" and "FreeTakeProcessDefITest" so this common setup
/// is implemented once instead of duplicated per test codeunit.
///
/// [FEATURE] [mde]
/// </summary>
codeunit 92141 MDEFixture
{
    Access = Public;

    var
        TestEnvironmentInitialized: Boolean;

    /// <summary>
    /// Performs the common Fashion test environment setup shared by MDE
    /// integration tests: standard lazy setup data, default Fashion checks, the
    /// Allocations no. series required for picking proposal creation, the MDE
    /// Default Shipping Unit, and the sales price checks needed for posted pos.
    /// adjustments. Idempotent per test run - safe to call from every [Test]
    /// procedure/Initialize() across MDE test codeunits instead of each one
    /// duplicating this setup.
    /// </summary>
    procedure InitializeMDETestEnvironment()
    var
        BETFNBEWarehouseSetup: Record "BET FN BE Warehouse Setup";
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        BETFNShippingUnit: Record "BET FN Shipping Unit";
        BETFNLazySetup: Codeunit "LazySetupFixture";
        BETFNFashionInitialize: Codeunit "BET FN Fashion Initialize";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        InventoryScenarioLib: Codeunit InventoryScenario;
        LibraryERM: Codeunit "Library - ERM";
    begin
        if TestEnvironmentInitialized then
            exit;

        // Execute standard data creation common for every Test
        BETFNLazySetup.Run();

        // Enable fashion default setup
        BETFNFashionInitialize.EnableDefaultFNChecks();

        // Required by picking proposal creation in newer app versions.
        BETFNFashionSetup.Get();
        if BETFNFashionSetup.Allocations = '' then begin
            BETFNFashionSetup.Validate(Allocations, LibraryERM.CreateNoSeriesCode());
            BETFNFashionSetup.Modify();
        end;

        // MDE Default Shipping Unit
        Clear(BETFNShippingUnit);
        InventoryScenarioLib.CreateShippingUnit(BETFNShippingUnit);
        BETFNBEWarehouseSetup.Get();
        BETFNBEWarehouseSetup."MDE Default Shipping Unit" := BETFNShippingUnit.Code;
        BETFNBEWarehouseSetup.Modify();

        // No sales price check for posted pos. adjustments
        BETFNHelpersSetup.EnableNonGrossSalesPricenecess();
        BETFNHelpersSetup.DisableUnitPriceCheckInSalesDocument();

        TestEnvironmentInitialized := true;
        Commit();
    end;
}
