# 🎯 Fashion Demo App - Module Rebuild Action Plan

**Project:** BE-terna Fashion Demo Dataset - Module-Based Rebuild  
**Start Date:** October 21, 2025  
**Target Completion:** [TBD]  
**Status:** 📊 Phase 1 - Architecture Complete

---

## 🎯 Sprint 1: Foundation & Core Modules (Week 1-2)

### ✅ Completed
- [x] Architecture review
- [x] FashionCore enum extension created
- [x] FashionCore implementation codeunit created
- [x] FashionInventory enum extension created
- [x] FashionInventory implementation codeunit created
- [x] Basic folder structure for FashionCore/2_MasterData/

### 🎯 Sprint 1 Tasks

#### Task 1.1: Create ID Registry
**Priority:** 🔴 HIGH  
**Effort:** 1 hour  
**Assigned to:** Developer

```markdown
□ Create ID_REGISTRY.md in root folder
□ Document all planned object IDs
□ Create tracking mechanism for used vs available IDs
□ Add to version control
```

**Acceptance Criteria:**
- ID registry file exists
- All 100 IDs are allocated to modules
- Clear documentation of what each ID is for

---

#### Task 1.2: Define Module Dependencies
**Priority:** 🔴 HIGH  
**Effort:** 2 hours  
**Assigned to:** Architect/Developer

**FashionCore Dependencies:**
```al
procedure GetDependencies(): List of [Enum "Contoso Demo Data Module"]
var
    Dependencies: List of [Enum "Contoso Demo Data Module"];
begin
    // Base dependencies from Contoso Coffee
    Dependencies.Add("Contoso Demo Data Module"::"Common Module");
    Dependencies.Add("Contoso Demo Data Module"::"Bank Module");
    Dependencies.Add("Contoso Demo Data Module"::"Finance Module");
    
    exit(Dependencies);
end;
```

**FashionInventory Dependencies:**
```al
procedure GetDependencies(): List of [Enum "Contoso Demo Data Module"]
var
    Dependencies: List of [Enum "Contoso Demo Data Module"];
begin
    // Must run after FashionCore
    Dependencies.Add("Contoso Demo Data Module"::"BET BE-Fashion Core");
    
    // Also needs Contoso base modules
    Dependencies.Add("Contoso Demo Data Module"::"Inventory Module");
    Dependencies.Add("Contoso Demo Data Module"::"Warehouse Module");
    
    exit(Dependencies);
end;
```

**Checklist:**
```markdown
□ Update FashionCore GetDependencies()
□ Update FashionInventory GetDependencies()
□ Test execution order with DemoTool
□ Document dependency chain in ARCHITECTURE_REVIEW.md
□ Create dependency diagram
```

---

#### Task 1.3: Complete FashionCore Folder Structure
**Priority:** 🔴 HIGH  
**Effort:** 1 hour  
**Assigned to:** Developer

**Actions:**
```markdown
□ Create FashionCore/1_SetupData/ folder
□ Create FashionCore/3_TransactionalData/ folder (if needed)
□ Review existing FashionCore/2_MasterData/ files
□ Ensure consistent naming conventions
```

**Expected Structure:**
```
FashionCore/
├── BEFashionCore.EnumExt.al
├── BEFashionCoreImpl.Codeunit.al
├── 1_SetupData/
│   ├── CreateFashionSetup.Codeunit.al
│   ├── CreateFashionNoSeries.Codeunit.al
│   └── CreatePostingGroups.Codeunit.al
├── 2_MasterData/
│   ├── CountryRegion.Codeunit.al (EXISTS)
│   ├── FashionDimension.Codeunit.al (EXISTS)
│   ├── CreateOrderType.Codeunit.al (rename from FDCreateOrderType)
│   ├── CreateReturnReason.Codeunit.al
│   ├── CreateShipmentMethod.Codeunit.al
│   └── CreateShippingCost.Codeunit.al
└── 3_TransactionalData/
    └── (empty for now)
```

---

#### Task 1.4: Implement FashionCore SetupData
**Priority:** 🔴 HIGH  
**Effort:** 4 hours  
**Assigned to:** Developer

**Sub-tasks:**
```markdown
□ Create CreateFashionSetup.Codeunit.al (ID: 5594405)
  - Initialize Fashion Setup record
  - Set default dimensions
  - Configure basic settings
  
□ Create CreateFashionNoSeries.Codeunit.al (ID: 5594406)
  - Fashion Item No. Series
  - Fashion Order No. Series
  - Fashion Document No. Series
  
□ Create CreatePostingGroups.Codeunit.al (ID: 5594407)
  - Fashion-specific posting groups
  - Link to GL accounts
  
□ Update BEFashionCoreImpl.CreateSetupData() to call these codeunits
```

**Code Template:**
```al
namespace BeTerna.Fashion.Demo.Core;

codeunit 5594405 "Create Fashion Setup"
{
    Access = Internal;

    trigger OnRun()
    begin
        CreateFashionSetup();
    end;

    local procedure CreateFashionSetup()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        if BETFNFashionSetup.Get() then
            exit;
            
        BETFNFashionSetup.Init();
        // Set default values
        BETFNFashionSetup.Insert(true);
    end;
}
```

---

#### Task 1.5: Rename and Standardize FashionCore MasterData Codeunits
**Priority:** 🟡 MEDIUM  
**Effort:** 2 hours  
**Assigned to:** Developer

**Renaming Plan:**
```markdown
OLD NAME → NEW NAME
□ FDCreateOrderType.Codeunit.al → CreateOrderTypes.Codeunit.al
□ CreateReturnReason.Codeunit.al → CreateReturnReasons.Codeunit.al
□ CreateShipmentMethod.Codeunit.al → CreateShipmentMethods.Codeunit.al
□ FDCreateShippingCost.Codeunit.al → CreateShippingCosts.Codeunit.al
□ Update internal codeunit names to match
□ Update namespace to BeTerna.Fashion.Demo.Core
```

**Validation:**
```markdown
□ All codeunits in FashionCore/2_MasterData/ follow naming convention
□ All have "Access = Internal"
□ All have proper namespace
□ All use Tok/Lbl pattern correctly
```

---

#### Task 1.6: Complete FashionCore Implementation
**Priority:** 🔴 HIGH  
**Effort:** 2 hours  
**Assigned to:** Developer

**Update BEFashionCoreImpl.Codeunit.al:**
```al
procedure CreateSetupData()
var
    CreateFashionSetup: Codeunit "Create Fashion Setup";
    CreateFashionNoSeries: Codeunit "Create Fashion No. Series";
    CreatePostingGroups: Codeunit "Create Posting Groups";
begin
    CreateFashionSetup.Run();
    CreateFashionNoSeries.Run();
    CreatePostingGroups.Run();
end;

procedure CreateMasterData()
var
    CountryRegion: Codeunit "Country/Region";
    FashionDimension: Codeunit "Fashion Dimension";
    CreateOrderTypes: Codeunit "Create Order Types";
    CreateReturnReasons: Codeunit "Create Return Reasons";
    CreateShipmentMethods: Codeunit "Create Shipment Methods";
    CreateShippingCosts: Codeunit "Create Shipping Costs";
begin
    CountryRegion.Run();
    FashionDimension.Run();
    CreateOrderTypes.Run();
    CreateReturnReasons.Run();
    CreateShipmentMethods.Run();
    CreateShippingCosts.Run();
end;
```

**Checklist:**
```markdown
□ CreateSetupData() calls all setup codeunits
□ CreateMasterData() calls all master data codeunits
□ Remove placeholder messages
□ Test FashionCore module execution
```

---

#### Task 1.7: Restructure FashionInventory Module
**Priority:** 🔴 HIGH  
**Effort:** 3 hours  
**Assigned to:** Developer

**Create Folder Structure:**
```markdown
□ Create FashionInventory/1_SetupData/
□ Create FashionInventory/2_MasterData/
□ Create FashionInventory/3_TransactionalData/
□ Move existing codeunits to appropriate folders
```

**Target Structure:**
```
FashionInventory/
├── BEFashionInventoryImpl.EnumExt.al
├── BEFashionInventoryImpl.Codeunit.al
├── 1_SetupData/
│   ├── CreateItemCategories.Codeunit.al
│   ├── CreateUnitsOfMeasure.Codeunit.al
│   └── CreateItemTrackingCodes.Codeunit.al
├── 2_MasterData/
│   ├── CreateBrands.Codeunit.al (rename from FDCreateBrand)
│   ├── CreateColours.Codeunit.al (rename from FDCreateColour)
│   ├── CreateSizes.Codeunit.al
│   ├── CreateSeasons.Codeunit.al
│   ├── CreateDivisions.Codeunit.al
│   ├── CreateMainWaregroups.Codeunit.al
│   ├── CreateLabelTypes.Codeunit.al
│   └── CreateCancelReasons.Codeunit.al (move)
└── 3_TransactionalData/
    └── CreateFashionItems.Codeunit.al
```

---

## 🎯 Sprint 2: Sales & Purchase Modules (Week 3-4)

### Task 2.1: Create FashionSales Module
**Priority:** 🟡 MEDIUM  
**Effort:** 8 hours  
**Assigned to:** Developer

**Steps:**
```markdown
□ Create src/FashionSales/ folder
□ Create BEFashionSales.EnumExt.al (ID: 5594426)
□ Create BEFashionSalesImpl.Codeunit.al (ID: 5594427)
□ Create folder structure (1_SetupData, 2_MasterData, 3_TransactionalData)
□ Define dependencies (FashionCore, FashionInventory)
□ Migrate codeunits from src/old/TODO/FashionSales/
```

**Master Data to Migrate:**
```markdown
□ CreateCustomers.Codeunit.al
□ CreateCustomerPriceGroups.Codeunit.al
□ CreateBranchRanking.Codeunit.al
□ CreateCustomerBlockReasons.Codeunit.al
□ CreateSalesBonusSetup.Codeunit.al
□ CreateCommissionSetup.Codeunit.al
```

---

### Task 2.2: Create FashionPurchase Module
**Priority:** 🟡 MEDIUM  
**Effort:** 8 hours  
**Assigned to:** Developer

**Steps:**
```markdown
□ Create src/FashionPurchase/ folder
□ Create BEFashionPurchase.EnumExt.al (ID: 5594436)
□ Create BEFashionPurchaseImpl.Codeunit.al (ID: 5594437)
□ Create folder structure
□ Define dependencies (FashionCore, FashionInventory)
□ Migrate codeunits from src/old/TODO/FashionPurchase/
```

**Master Data to Migrate:**
```markdown
□ CreateVendors.Codeunit.al
□ CreateVendorColours.Codeunit.al
□ CreateAgenciesAssignment.Codeunit.al
□ CreateFactoriesAssignment.Codeunit.al
□ CreateSupplierConditions.Codeunit.al
```

---

## 🎯 Sprint 3: Specialized Modules (Week 5-6)

### Task 3.1: Create FashionPricing Module
**Effort:** 6 hours

```markdown
□ Create module structure (ID range: 5594446-5594455)
□ Migrate PriceClassRanges
□ Migrate RoundedPrices
□ Migrate pricing data
□ Define dependencies (FashionInventory, FashionSales)
```

---

### Task 3.2: Create FashionWarehouse Module
**Effort:** 6 hours

```markdown
□ Create module structure (ID range: 5594456-5594465)
□ Migrate Locations
□ Migrate Deficiency codes
□ Define dependencies (FashionCore)
```

---

### Task 3.3: Create FashionEDI Module
**Effort:** 6 hours

```markdown
□ Create module structure (ID range: 5594466-5594475)
□ Migrate EDI Partners
□ Migrate EDI Error Codes
□ Migrate EDI setup data
□ Define dependencies (FashionSales, FashionPurchase)
```

---

### Task 3.4: Create FashionMerchandising Module
**Effort:** 4 hours

```markdown
□ Create module structure (ID range: 5594476-5594485)
□ Migrate merchandising data
□ Define dependencies (FashionInventory, FashionSales)
```

---

### Task 3.5: Create FashionConsignment Module
**Effort:** 4 hours

```markdown
□ Create module structure (ID range: 5594486-5594495)
□ Migrate consignment setup
□ Define dependencies (FashionPurchase, FashionInventory)
```

---

## 🎯 Sprint 4: Testing & Documentation (Week 7-8)

### Task 4.1: Create Permission Set
**Priority:** 🟡 MEDIUM  
**Effort:** 3 hours

```markdown
□ Create permissionset 5594401 "BE-Fashion Demo - Execute"
□ Add all necessary table permissions (RIMD)
□ Add permissions for base BC tables
□ Test with restricted user
□ Document in README.md
```

---

### Task 4.2: Integration Testing
**Priority:** 🔴 HIGH  
**Effort:** 8 hours

```markdown
□ Test each module independently
□ Test dependency chain execution
□ Test full dataset creation (all modules)
□ Validate data integrity
□ Compare with old dataset
□ Performance testing (execution time < 5 minutes)
```

**Test Scenarios:**
```markdown
□ Execute FashionCore only
□ Execute FashionCore + FashionInventory
□ Execute all modules in dependency order
□ Execute with missing dependencies (should fail gracefully)
□ Execute twice (should handle existing data)
□ Execute with restricted permissions (should fail with clear message)
```

---

### Task 4.3: Documentation
**Priority:** 🟡 MEDIUM  
**Effort:** 6 hours

```markdown
□ Update README.md with module architecture
□ Create MODULE_GUIDE.md (how to use each module)
□ Create MIGRATION_GUIDE.md (for developers)
□ Update inline code comments
□ Document permission requirements
□ Create demo data overview document
```

---

### Task 4.4: Code Cleanup
**Priority:** 🟡 MEDIUM  
**Effort:** 4 hours

```markdown
□ Remove src/old/ folder (after migration complete)
□ Obsolete old objects (as per TODO.md requirements)
□ Remove TODO comments
□ Standardize all naming conventions
□ Run code formatting/linting
```

---

## 🎯 Sprint 5: Pre-AppSource Preparation (Week 9-10)

### Task 5.1: AppSource Validation Preparation
**Priority:** 🔴 HIGH  
**Effort:** 8 hours

**Checklist from TODO.md:**
```markdown
□ Move old code from Fashion-Demo App to new app
□ DO NOT change IDs from old code (breaking change prevention!)
□ Change object numbers for NEW code only
□ Obsolete everything not used anymore
□ Run AppSource validation tool
□ Fix all validation errors
□ Verify color assignments
□ Test in clean environment
```

---

### Task 5.2: Breaking Change Analysis
**Priority:** 🔴 HIGH  
**Effort:** 4 hours

```markdown
□ Compare app.json with previous version
□ Verify all existing object IDs preserved
□ Document any unavoidable breaking changes
□ Create upgrade codeunit if needed
□ Test upgrade scenario from previous version
```

---

### Task 5.3: Final Testing & Sign-off
**Priority:** 🔴 HIGH  
**Effort:** 8 hours

```markdown
□ Clean environment test (fresh BC installation)
□ Test with Contoso Coffee already installed
□ Test without Contoso Coffee (should fail gracefully)
□ Test demo data creation from DemoTool UI
□ Test all demo scenarios (sales, purchase, inventory, etc.)
□ Performance validation
□ User acceptance testing
□ Security testing
```

---

## 📊 Progress Tracking

### Overall Progress: 15% Complete

| Sprint | Status | Start Date | End Date | Progress |
|--------|--------|------------|----------|----------|
| Sprint 1: Foundation | 🟡 In Progress | Oct 21 | Nov 4 | 40% |
| Sprint 2: Sales & Purchase | ⚪ Not Started | Nov 5 | Nov 18 | 0% |
| Sprint 3: Specialized | ⚪ Not Started | Nov 19 | Dec 2 | 0% |
| Sprint 4: Testing & Docs | ⚪ Not Started | Dec 3 | Dec 16 | 0% |
| Sprint 5: AppSource Prep | ⚪ Not Started | Dec 17 | Dec 30 | 0% |

---

## 🚨 Risk Register

| Risk | Impact | Probability | Mitigation |
|------|--------|-------------|------------|
| ID range exhaustion | 🔴 High | 🟡 Medium | Request additional IDs early, optimize ID usage |
| Breaking changes | 🔴 High | 🟡 Medium | Careful ID tracking, maintain ID registry |
| Dependency circular refs | 🟡 Medium | 🟢 Low | Clear dependency diagram, architectural review |
| Performance issues | 🟡 Medium | 🟡 Medium | Performance testing, optimization if needed |
| AppSource validation fails | 🔴 High | 🟡 Medium | Early validation, continuous compliance checking |

---

## 📞 Support & Escalation

### Development Team
- **Architect:** [Your Name]
- **Lead Developer:** [Your Name]
- **Tester:** [Your Name]

### Specialist Consultants (BC Code Intel MCP)
- **Architecture Questions:** Alex Architect (`alex-architect`)
- **Security Questions:** Seth Security (`seth-security`)
- **Implementation Help:** Sam Coder (`sam-coder`)
- **Testing Strategy:** Quinn Tester (`quinn-tester`)
- **Performance Issues:** Dean Debug (`dean-debug`)

### Escalation Path
1. Check ARCHITECTURE_REVIEW.md for guidance
2. Consult BC specialist via MCP tools
3. Review Microsoft Contoso Coffee source code
4. Post question in BC community forums
5. Contact BE-terna Architecture team

---

## ✅ Definition of Done

A module is considered "DONE" when:
- [x] Enum extension created with proper ID
- [x] Implementation codeunit created
- [x] Folder structure complete (1_SetupData, 2_MasterData, etc.)
- [x] GetDependencies() fully implemented
- [x] All CreateXxx() methods implemented (not just placeholder messages)
- [x] All data creation codeunits migrated from old code
- [x] Naming conventions standardized
- [x] Access levels correctly set (Internal)
- [x] Namespace correct (BeTerna.Fashion.Demo.XXX)
- [x] Tok/Lbl pattern followed
- [x] Module executes without errors
- [x] Data integrity validated
- [x] Unit tests pass (if applicable)
- [x] Code reviewed
- [x] Documented in MODULE_GUIDE.md

---

## 📅 Next Review Checkpoints

- **Sprint 1 Review:** After FashionCore + FashionInventory complete
- **Sprint 2 Review:** After FashionSales + FashionPurchase complete
- **Sprint 3 Review:** After all 9 modules created
- **Sprint 4 Review:** After testing complete
- **Sprint 5 Review:** Before AppSource submission

---

**Document Created:** October 21, 2025  
**Last Updated:** October 21, 2025  
**Version:** 1.0  
**Owner:** BE-terna Development Team

