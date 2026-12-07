namespace BeTerna.Fashion.Demo.Intercompany;

using BeTerna.Fashion.Demo.Core;
using BeTerna.Fashion.Demo.Tool;
using Microsoft.Intercompany.Setup;

codeunit 5240928 "Demo Intercompany Setup"
{
    Access = Internal;
    Permissions =
        tabledata "BET FN Intercompany Setup" = rim,
        tabledata "IC Setup" = rim;

    var
        IntercompanyLabels: Codeunit "Intercompany Labels";
        DemoToolHelper: Codeunit "Demo Tool Helper";

    trigger OnRun()
    begin
        SetICSetup();
        CreateFashionICSetup();
    end;

    local procedure SetICSetup()

    begin
        case DemoToolHelper.GetDemoICRole() of
            Enum::"Demo IC Role"::"IC Warehouse":
                SetOwnICPartnerCode(IntercompanyLabels.GetICPartnerWarehouseTok());
            Enum::"Demo IC Role"::"IC Sales":
                SetOwnICPartnerCode(IntercompanyLabels.GetICPartnerSalesTok());
        end;
    end;

    local procedure SetOwnICPartnerCode(ICPartnerCode: Code[20])
    var
        ICSetup: Record "IC Setup";
    begin
        if not ICSetup.Get() then begin
            ICSetup.Init();
            ICSetup.Insert(true);
        end;

        if ICSetup."IC Partner Code" = ICPartnerCode then
            exit;

        ICSetup.Validate("IC Partner Code", ICPartnerCode);
        ICSetup.Modify(true);
    end;

    local procedure CreateFashionICSetup()
    var
        BETFNICSetup: Record "BET FN Intercompany Setup";
        CreateICVendor: Codeunit "Create IC Vendor";
        CreateOrderType: Codeunit "Create Order Type";
    begin
        if DemoToolHelper.GetDemoICRole() = Enum::"Demo IC Role"::"No Setup" then
            exit;

        if not BETFNICSetup.Get() then begin
            BETFNICSetup.Init();
            BETFNICSetup.Insert(true);
        end;

        BETFNICSetup.Validate("Use Fashion IC", true);
        BETFNICSetup.Validate("Post Whse. Receipts", true);
        BETFNICSetup.Validate("Post Purchase Invoice", true);
        BETFNICSetup.Validate("IC Drop Shipping", true);

        if DemoToolHelper.GetDemoICRole() = Enum::"Demo IC Role"::"IC Warehouse" then begin
            BETFNICSetup.Validate("Post Whse-Rcpt Return-Shipment", true);
            BETFNICSetup.Validate("Post Purchase Credit Memo", true);
            BETFNICSetup.Validate("Allow SalesInv no prev. Shipm.", true);
            BETFNICSetup.Validate("Allow SalesCM no prev. RetRec", true);
        end;

        if DemoToolHelper.GetDemoICRole() = Enum::"Demo IC Role"::"IC Sales" then begin
            BETFNICSetup.Validate("Vendor No", CreateICVendor.CreateVendorICFashionWarehouse());
            BETFNICSetup.Validate("Purchase Order Type Var", CreateOrderType.CreateICPurchaseOrder());
        end;

        BETFNICSetup.Modify(true);
    end;
}