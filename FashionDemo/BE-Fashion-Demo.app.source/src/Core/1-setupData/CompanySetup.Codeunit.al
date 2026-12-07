namespace BeTerna.Fashion.Demo.Core;

using BeTerna.Fashion.Demo.Tool;
using Microsoft.Foundation.Company;
using Microsoft.Pricing.Calculation;
using Microsoft.Purchases.Setup;
using Microsoft.Sales.Setup;
using System.Environment.Configuration;
using System.Security.User;

codeunit 5241197 "Company Setup"
{
    Access = Internal;
    Permissions =
        tabledata "BET FN Fashion Setup" = rm,
        tabledata "BET FN Season" = r,
        tabledata "Company Information" = rm,
        tabledata "Purchases & Payables Setup" = rm,
        tabledata "Sales & Receivables Setup" = rm,
        tabledata System.Environment.Configuration."Feature Data Update Status" = r,
        tabledata System.Environment.Configuration."Feature Key" = rm,
        tabledata "User Setup" = ri;

    var
        CompanyInformation: Record "Company Information";
        FashionSetup: Record "BET FN Fashion Setup";

    trigger OnRun()
    begin
        SetDemoCompanyFlag();
        SetTestDataBaseOnFashionSetup();
        EnableNewSalesPriceFeature();
        SetSeasonColoursOnFashionSetup();
        SetCurrentUserInUserSetup();
    end;

    internal procedure ApplyDemoFashionSetupValues()
    begin
        EnsureFashionSetupExists();
        SetItemCategoryOnFashionSetup();
        SetUseFNItemVariantsOnFashionSetup();
        SetMainWaregroupsOnFashionSetup();
        SetBrandsOnFashionSetup();
        SetCurrentSalesSeason();
        SetSymbolInvalidVariantsMatrix();
        SetMatrixViewfornoneditable();
        SetPostDirectTransferwithFN();
        SetCentrWhseDefLocInSO();
        SetOverwriteExtDocNoOnSlsHdr();
        SetCheckSalesDocRetReasonCodes();
        SetManageFNDimOnItemCategory();
        SetUseOrderTypeVariableSalesOnFashionSetup();
        SetNoPostingWithEmptyGenBusPostingGroup();
        SetDocumentDefaultLineTypeOnSalesReceivablesSetup();
        SetDocumentDefaultLineTypeOnPurchasePayablesSetup();
        SetGenBusPostingGroupTrOnFashionSetup();
    end;

    local procedure EnsureFashionSetupExists()
    var
        BETFNFashionInitialize: Codeunit "BET FN Fashion Initialize";
    begin
        if FashionSetup.Get() then
            exit;

        BETFNFashionInitialize.Run();
    end;

    local procedure SetDemoCompanyFlag()
    begin
        if CompanyInformation.Get() then begin
            CompanyInformation.Validate("Demo Company", true);
            CompanyInformation.Modify(true);
        end;
    end;

    local procedure SetTestDataBaseOnFashionSetup()
    begin
        if FashionSetup.Get() then begin
            FashionSetup.Validate("Test Database", true);
            FashionSetup.Modify(true);
        end;
    end;

    internal procedure SetSeasonColoursOnFashionSetup()
    begin
        if FashionSetup.Get() then begin
            FashionSetup.Validate("Use Colour Seasons", true);
            FashionSetup.Modify(true);
        end;
    end;

    local procedure EnableNewSalesPriceFeature()
    var
        FeatureKey: Record System.Environment.Configuration."Feature Key";
        FeatureDataUpdateStatus: Record "Feature Data Update Status";
        PriceCalculationMgt: Codeunit "Price Calculation Mgt.";
        FeatureManagementFacade: Codeunit "Feature Management Facade";
    begin
        if PriceCalculationMgt.IsExtendedPriceCalculationEnabled() then
            exit;

        if not FeatureKey.Get(PriceCalculationMgt.GetFeatureKey()) then
            exit;

        FeatureKey.Enabled := FeatureKey.Enabled::"All Users";
        FeatureKey.Modify(true);

        if FeatureDataUpdateStatus.Get(FeatureKey.ID, CompanyName()) then
            if FeatureDataUpdateStatus."Data Update Required" then
                FeatureManagementFacade.UpdateData(FeatureDataUpdateStatus);
    end;

    local procedure SetUseFNItemVariantsOnFashionSetup()
    begin
        if FashionSetup.Get() then begin
            FashionSetup.Validate("Use FN Item Variant", true);
            FashionSetup.Modify(true);
        end;
    end;

    local procedure SetItemCategoryOnFashionSetup()
    begin
        if FashionSetup.Get() then begin
            FashionSetup.Validate("Use Item Category", true);
            FashionSetup.Modify(true);
        end;
    end;

    local procedure SetMainWaregroupsOnFashionSetup()
    begin
        if FashionSetup.Get() then begin
            FashionSetup.Validate("Main Waregroups used", true);
            FashionSetup.Modify(true);
        end;
    end;

    local procedure SetBrandsOnFashionSetup()
    begin
        if FashionSetup.Get() then begin
            FashionSetup.Validate("Brands used", true);
            FashionSetup.Modify(true);
        end;
    end;

    local procedure SetSymbolInvalidVariantsMatrix()
    begin
        if FashionSetup.Get() then begin
            FashionSetup.Validate("Symb. Invalid Variants Matrix", 'X');
            FashionSetup.Modify(true);
        end;
    end;

    local procedure SetMatrixViewfornoneditable()
    begin
        if FashionSetup.Get() then begin
            FashionSetup.Validate("Matrix View for non editable", '---');
            FashionSetup.Modify(true);
        end;
    end;

    local procedure SetPostDirectTransferwithFN()
    begin
        if FashionSetup.Get() then begin
            FashionSetup.Validate("Post direct Transfer with FN", true);
            FashionSetup.Modify(true);
        end;
    end;

    local procedure SetCurrentSalesSeason()
    var
        SeasonCode: Code[10];
    begin
        if not FashionSetup.Get() then
            exit;

        if not TryGetSeasonCodeByDate(WorkDate(), SeasonCode) then
            SeasonCode := '';

        FashionSetup.Validate("Current Sales Season", SeasonCode);
        FashionSetup.Modify(true);
    end;

    local procedure TryGetSeasonCodeByDate(ReferenceDate: Date; var SeasonCode: Code[10]): Boolean
    var
        Season: Record "BET FN Season";
    begin
        if ReferenceDate = 0D then
            exit(false);

        // Prefer Summer/Winter over Complete Year when periods overlap.
        Season.SetCurrentKey("Starting Date");
        Season.SetRange("Starting Date", 0D, ReferenceDate);
        Season.SetFilter("End Date", '>=%1', ReferenceDate);
        Season.SetFilter("SeasonType", '<>%1', Season."SeasonType"::"All Year");
        Season.SetLoadFields("Code");
        if Season.FindLast() then begin
            SeasonCode := Season.Code;
            exit(true);
        end;

        Season.SetCurrentKey("Starting Date");
        Season.SetRange("Starting Date", 0D, ReferenceDate);
        Season.SetFilter("End Date", '>=%1', ReferenceDate);
        Season.SetRange("SeasonType", Season."SeasonType"::"All Year");
        Season.SetLoadFields("Code");
        if Season.FindLast() then begin
            SeasonCode := Season.Code;
            exit(true);
        end;

        exit(false);
    end;

    local procedure SetCentrWhseDefLocInSO()
    begin
        if FashionSetup.Get() then begin
            FashionSetup.Validate("Centr. Whse. Def. Loc. In SO", true);
            FashionSetup.Modify(true);
        end;
    end;

    local procedure SetOverwriteExtDocNoOnSlsHdr()
    begin
        if FashionSetup.Get() then begin
            FashionSetup.Validate("Overwrite ExtDocNo on SlsHdr", false);
            FashionSetup.Modify(true);
        end;
    end;

    local procedure SetCheckSalesDocRetReasonCodes()
    begin
        if FashionSetup.Get() then begin
            FashionSetup.Validate("Check Sales Doc. Ret. Reason", true);
            FashionSetup.Modify(true);
        end;
    end;

    local procedure SetManageFNDimOnItemCategory()
    begin
        if FashionSetup.Get() then begin
            FashionSetup.Validate("Manage FN Dim on Item Category", true);
            FashionSetup.Modify(true);
        end;
    end;

    local procedure SetUseOrderTypeVariableSalesOnFashionSetup()
    begin
        if FashionSetup.Get() then begin
            FashionSetup.Validate("Use Order Type (Variable) Sal.", true);
            FashionSetup.Modify(true);
        end;
    end;

    local procedure SetNoPostingWithEmptyGenBusPostingGroup()
    begin
        // set to false after the demo data creation, so that posting is not blocked in case of empty Gen. Bus. Posting Group
        if FashionSetup.Get() then begin
            FashionSetup.Validate("PostWithemptGen.Bus.PosGr.allo", false);
            FashionSetup.Modify(true);
        end;
    end;

    local procedure SetDocumentDefaultLineTypeOnSalesReceivablesSetup()
    var
        SalesReceivablesSetup: Record "Sales & Receivables Setup";
    begin
        if SalesReceivablesSetup.Get() then begin
            SalesReceivablesSetup.Validate("Document Default Line Type", SalesReceivablesSetup."Document Default Line Type"::Item);
            SalesReceivablesSetup.Modify(true);
        end;
    end;

    local procedure SetDocumentDefaultLineTypeOnPurchasePayablesSetup()
    var
        PurchasePayablesSetup: Record "Purchases & Payables Setup";
    begin
        if PurchasePayablesSetup.Get() then begin
            PurchasePayablesSetup.Validate("Document Default Line Type", PurchasePayablesSetup."Document Default Line Type"::Item);
            PurchasePayablesSetup.Modify(true);
        end;
    end;

    local procedure SetGenBusPostingGroupTrOnFashionSetup()
    var
        SharedLabelProvider: Codeunit "Shared Label Provider";
    begin
        if FashionSetup.Get() then begin
            FashionSetup.Validate("Gen. Bus. Posting Group Tr.", SharedLabelProvider.GetInlandLbl());
            FashionSetup.Modify(true);
        end;
    end;

    local procedure SetCurrentUserInUserSetup()
    var
        UserSetup: Record "User Setup";
        CurrentUserId: Code[50];
    begin
        CurrentUserId := CopyStr(UserId(), 1, MaxStrLen(UserSetup."User ID"));

        if CurrentUserId = '' then
            exit;

        if UserSetup.Get(CurrentUserId) then
            exit;

        UserSetup.Init();
        UserSetup.Validate("User ID", CurrentUserId);
        UserSetup.Insert(true);
    end;
}