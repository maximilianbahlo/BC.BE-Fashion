namespace BeTerna.Fashion.Demo.Tool;

using Microsoft.DemoTool;
using Microsoft.Finance.Dimension;
using Microsoft.Foundation.Company;
using Microsoft.Purchases.Document;
using Microsoft.Sales.Document;

codeunit 5240974 "Demo Tool Event Subscribers"
{
    Access = Internal;
    InherentPermissions = X;
    InherentEntitlements = X;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Contoso Demo Tool", OnBeforeGeneratingDemoData, '', false, false)]
    local procedure "Contoso Demo Tool_OnBeforeGeneratingDemoData"() // Sets the flag to indicate demo data generation is running
    var
        BETFNContosoDemoToolSI: Codeunit "BET FN Contoso Demo Tool SI";
    begin
        BETFNContosoDemoToolSI.SetIsContosoDemoDataOnCompanyInitTransaction(true);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Company-Initialize", OnCompanyInitialize, '', false, false)]
    local procedure OnCompanyInitialize() // Creates default Fashion Demo Data Setup on company init
    var
        DefaultSetupCreation: Codeunit "Default Setup Creation";
    begin
        DefaultSetupCreation.CreateDefaultDemoDataSetup();
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Contoso Demo Tool", OnAfterGeneratingDemoData, '', false, false)]
    local procedure "Contoso Demo Tool_OnAfterGeneratingDemoData"(Module: Enum "Contoso Demo Data Module") // Resets demo flag and creates Fashion compatibility data after MS modules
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
    local procedure SalesHeader_OnBeforeConfirmKeepExistingDimensions(var Confirmed: Boolean; var IsHandled: Boolean) // Skips dimension confirm dialog on Sales Headers during demo data creation
    var
        BETFNContosoDemoToolSI: Codeunit "BET FN Contoso Demo Tool SI";
    begin
        if BETFNContosoDemoToolSI.GetIsContosoDemoDataOnCompanyInitTransaction() then begin
            Confirmed := false;
            IsHandled := true;
        end;
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Header", OnBeforeConfirmKeepExistingDimensions, '', false, false)]
    local procedure PurchaseHeader_OnBeforeConfirmKeepExistingDimensions(var Confirmed: Boolean; var IsHandled: Boolean) // Skips dimension confirm dialog on Purchase Headers during demo data creation
    var
        BETFNContosoDemoToolSI: Codeunit "BET FN Contoso Demo Tool SI";
    begin
        if BETFNContosoDemoToolSI.GetIsContosoDemoDataOnCompanyInitTransaction() then begin
            Confirmed := false;
            IsHandled := true;
        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::DimensionManagement, OnBeforeCheckDimValuePosting, '', false, false)]
    local procedure DimensionManagement_OnBeforeCheckDimValuePosting(var IsChecked: Boolean; var IsHandled: Boolean) // Skips dimension value posting check during demo data creation
    var
        BETFNContosoDemoToolSI: Codeunit "BET FN Contoso Demo Tool SI";
    begin
        if BETFNContosoDemoToolSI.GetIsContosoDemoDataOnCompanyInitTransaction() then begin
            IsChecked := true;
            IsHandled := true;
        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"BET FN Fashion Dimension Mgt.", OnBeforeCheckFashionDimensionChangeInFashionSetup, '', false, false)]
    local procedure FashionDimMgt_OnBeforeCheckFashionDimensionChangeInFashionSetup(var IsHandled: Boolean) // Skips Fashion dimension setup validation during demo data creation
    var
        BETFNContosoDemoToolSI: Codeunit "BET FN Contoso Demo Tool SI";
    begin
        if BETFNContosoDemoToolSI.GetIsContosoDemoDataOnCompanyInitTransaction() then
            IsHandled := true;
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Line", OnBeforeCheckShipmentDateBeforeWorkDate, '', false, false)]
    local procedure SalesLine_OnBeforeCheckShipmentDateBeforeWorkDate(var IsHandled: Boolean) // Skips shipment date vs. work date warning during demo data creation
    var
        BETFNContosoDemoToolSI: Codeunit "BET FN Contoso Demo Tool SI";
    begin
        if BETFNContosoDemoToolSI.GetIsContosoDemoDataOnCompanyInitTransaction() then
            IsHandled := true;
    end;


}
