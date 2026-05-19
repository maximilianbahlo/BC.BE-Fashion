namespace BeTerna.Fashion.Demo.Tool;
using Microsoft.DemoTool;
using Microsoft.Finance.Dimension;
using Microsoft.Foundation.Company;
using Microsoft.Sales.Document;
using Microsoft.Purchases.Document;

codeunit 5240974 "Demo Tool Event Subscribers"
{
    Access = Internal;
    InherentPermissions = X;
    InherentEntitlements = X;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Contoso Demo Tool", OnBeforeGeneratingDemoData, '', false, false)]
    local procedure "Contoso Demo Tool_OnBeforeGeneratingDemoData"(Module: Enum "Contoso Demo Data Module"; ContosoDemoDataLevel: Enum "Contoso Demo Data Level")
    var
        BETFNContosoDemoToolSI: Codeunit "BET FN Contoso Demo Tool SI";
    begin
        BETFNContosoDemoToolSI.SetIsContosoDemoDataOnCompanyInitTransaction(true);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Company-Initialize", OnCompanyInitialize, '', false, false)]
    local procedure OnCompanyInitialize()
    var
        DefaultSetupCreation: Codeunit "Default Setup Creation";
    begin
        DefaultSetupCreation.CreateDefaultDemoDataSetup();
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Contoso Demo Tool", OnAfterGeneratingDemoData, '', false, false)]
    local procedure "Contoso Demo Tool_OnAfterGeneratingDemoData"(Module: Enum "Contoso Demo Data Module"; ContosoDemoDataLevel: Enum "Contoso Demo Data Level")
    var
        BETFNContosoDemoToolSI: Codeunit "BET FN Contoso Demo Tool SI";
        DefaultSetupCreation: Codeunit "Default Setup Creation";
        DemoToolHelper: Codeunit "Demo Tool Helper";
    begin
        BETFNContosoDemoToolSI.SetIsContosoDemoDataOnCompanyInitTransaction(false);

        if DemoToolHelper.GetAllMSDemoDataModules().Contains(Module) then
            DefaultSetupCreation.CreateFashionContosoCompatibility();
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Header", OnBeforeConfirmKeepExistingDimensions, '', false, false)]
    local procedure SalesHeader_OnBeforeConfirmKeepExistingDimensions(var SalesHeader: Record "Sales Header"; xSalesHeader: Record "Sales Header"; FieldNo: Integer; OldDimSetID: Integer; var Confirmed: Boolean; var IsHandled: Boolean)
    var
        BETFNContosoDemoToolSI: Codeunit "BET FN Contoso Demo Tool SI";
    begin
        if BETFNContosoDemoToolSI.GetIsContosoDemoDataOnCompanyInitTransaction() then begin
            Confirmed := false;
            IsHandled := true;
        end;
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Header", OnBeforeConfirmKeepExistingDimensions, '', false, false)]
    local procedure PurchaseHeader_OnBeforeConfirmKeepExistingDimensions(var PurchaseHeader: Record "Purchase Header"; xPurchaseHeader: Record "Purchase Header"; FieldNo: Integer; OldDimSetID: Integer; var Confirmed: Boolean; var IsHandled: Boolean)
    var
        BETFNContosoDemoToolSI: Codeunit "BET FN Contoso Demo Tool SI";
    begin
        if BETFNContosoDemoToolSI.GetIsContosoDemoDataOnCompanyInitTransaction() then begin
            Confirmed := false;
            IsHandled := true;
        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::DimensionManagement, OnBeforeCheckDimValuePosting, '', false, false)]
    local procedure DimensionManagement_OnBeforeCheckDimValuePosting(TableID: array[10] of Integer; No: array[10] of Code[20]; DimSetID: Integer; var IsChecked: Boolean; var IsHandled: Boolean; var DimensionSetEntry: Record "Dimension Set Entry")
    var
        BETFNContosoDemoToolSI: Codeunit "BET FN Contoso Demo Tool SI";
    begin
        if BETFNContosoDemoToolSI.GetIsContosoDemoDataOnCompanyInitTransaction() then begin
            IsChecked := true;
            IsHandled := true;
        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"BET FN Fashion Dimension Mgt.", OnBeforeCheckFashionDimensionChangeInFashionSetup, '', false, false)]
    local procedure FashionDimMgt_OnBeforeCheckFashionDimensionChangeInFashionSetup(var FashionSetupFieldNo: Integer; var DimValue: Code[20]; var xDimValue: Code[20]; var IsHandled: Boolean)
    var
        BETFNContosoDemoToolSI: Codeunit "BET FN Contoso Demo Tool SI";
    begin
        if BETFNContosoDemoToolSI.GetIsContosoDemoDataOnCompanyInitTransaction() then
            IsHandled := true;
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Line", OnBeforeCheckShipmentDateBeforeWorkDate, '', false, false)]
    local procedure SalesLine_OnBeforeCheckShipmentDateBeforeWorkDate(var SalesLine: Record "Sales Line"; xSalesLine: Record "Sales Line"; var HasBeenShown: Boolean; var IsHandled: Boolean)
    var
        BETFNContosoDemoToolSI: Codeunit "BET FN Contoso Demo Tool SI";
    begin
        if BETFNContosoDemoToolSI.GetIsContosoDemoDataOnCompanyInitTransaction() then
            IsHandled := true;
    end;

}
