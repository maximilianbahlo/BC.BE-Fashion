namespace BeTerna.Fashion.Demo.Core;

using BeTerna.Fashion.Demo.Tool;
codeunit 5241201 "Create Order Type"
{
    Access = Internal;
    Permissions = tabledata "BET FN Fashion Setup" = rm,
        tabledata "BET FN Order Type" = ri;

    var
        BETFNOrderTypeGlobal: Record "BET FN Order Type";
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        PreorderLbl: Label 'PREORDER', MaxLength = 10;
        PreorderPurchLbl: Label 'Preorder Purchase';
        ReorderCodeTok: Label 'REORDER', Locked = true;
        ReorderLbl: Label 'Reorder';
        RawMaterialTok: Label 'RAW', Locked = true;
        RawMaterialLbl: Label 'Raw material';
        SampleCodeTok: Label 'SAMPLE', Locked = true;
        SamplePurchLbl: Label 'Sample';
        SampleSalesLbl: Label 'Sample order to Customers';
        ImmediateOrderLbl: Label 'IMMEDIATE', MaxLength = 10;
        ImmediateOrderDescLbl: Label 'Immediate order';
        PreorderSalesLbl: Label 'PREORDER', MaxLength = 10;
        PreorderSalesDescLbl: Label 'Preorder Sales';
        ICCodeTok: Label 'IC', Locked = true;
        ICPurchaseLbl: Label 'Intercompany Purchase', MaxLength = 30;
        ICSalesLbl: Label 'Intercompany Sales', MaxLength = 30;

    trigger OnRun()
    var
        DemoToolHelper: Codeunit "Demo Tool Helper";
    begin
        CreatePreOrder();
        CreateReorder();
        CreateRawMaterialOrder();
        CreateSamplePurchaseOrder();
        CreateSampleSalesOrder();
        CreateImmediateOrder();
        CreatePreorderSalesOrder();
        UpdateFashionSetup();

        if DemoToolHelper.IsDataCreationTypeMinimal() then
            exit;
    end;

    procedure CreatePreOrder(): Code[10]
    begin
        Clear(BETFNOrderTypeGlobal);
        CreateOrderType(BETFNOrderTypeGlobal, BETFNOrderTypeGlobal.Type::Purchase, PreorderLbl, PreorderPurchLbl, false, false);
        exit(BETFNOrderTypeGlobal.Code);
    end;

    procedure CreateReorder(): Code[10]
    begin
        Clear(BETFNOrderTypeGlobal);
        CreateOrderType(BETFNOrderTypeGlobal, BETFNOrderTypeGlobal.Type::Purchase, ReorderCodeTok, ReorderLbl, false, false);
        exit(BETFNOrderTypeGlobal.Code);
    end;

    procedure CreateRawMaterialOrder(): Code[10]
    begin
        Clear(BETFNOrderTypeGlobal);
        CreateOrderType(BETFNOrderTypeGlobal, BETFNOrderTypeGlobal.Type::Purchase, RawMaterialTok, RawMaterialLbl, false, false);
        exit(BETFNOrderTypeGlobal.Code);
    end;

    procedure CreateSamplePurchaseOrder(): Code[10]
    begin
        Clear(BETFNOrderTypeGlobal);
        CreateOrderType(BETFNOrderTypeGlobal, BETFNOrderTypeGlobal.Type::Purchase, SampleCodeTok, SamplePurchLbl, false, false);
        exit(BETFNOrderTypeGlobal.Code);
    end;

    procedure CreateSampleSalesOrder(): Code[10]
    begin
        Clear(BETFNOrderTypeGlobal);
        CreateOrderType(BETFNOrderTypeGlobal, BETFNOrderTypeGlobal.Type::Sale, SampleCodeTok, SampleSalesLbl, false, false);
        exit(BETFNOrderTypeGlobal.Code);
    end;

    procedure CreateImmediateOrder(): Code[10]
    begin
        Clear(BETFNOrderTypeGlobal);
        CreateOrderType(BETFNOrderTypeGlobal, BETFNOrderTypeGlobal.Type::Sale, ImmediateOrderLbl, ImmediateOrderDescLbl, true, false);
        exit(BETFNOrderTypeGlobal.Code);
    end;

    procedure CreatePreorderSalesOrder(): Code[10]
    begin
        Clear(BETFNOrderTypeGlobal);
        CreateOrderType(BETFNOrderTypeGlobal, BETFNOrderTypeGlobal.Type::Sale, PreorderSalesLbl, PreorderSalesDescLbl, false, true);
        exit(BETFNOrderTypeGlobal.Code);
    end;

    // Not called in OnRun: created by the Intercompany module for the IC sales company.
    procedure CreateICPurchaseOrder(): Code[10]
    begin
        Clear(BETFNOrderTypeGlobal);
        CreateOrderType(BETFNOrderTypeGlobal, BETFNOrderTypeGlobal.Type::Purchase, ICCodeTok, ICPurchaseLbl, false, false);
        exit(ICCodeTok);
    end;

    // Not called in OnRun: created by the Intercompany module for the IC warehouse company.
    procedure CreateICSalesOrder(): Code[10]
    begin
        Clear(BETFNOrderTypeGlobal);
        CreateOrderType(BETFNOrderTypeGlobal, BETFNOrderTypeGlobal.Type::Sale, ICCodeTok, ICSalesLbl, false, false);
        exit(ICCodeTok);
    end;

    procedure UpdateFashionSetup()
    begin
        if not BETFNFashionSetup.Get() then
            exit;
        BETFNFashionSetup.Validate("Sales Preorder Order Type", PreorderSalesLbl);
        BETFNFashionSetup.Validate("Sales Reorder Order Type", ImmediateOrderLbl);
        BETFNFashionSetup.Validate("Purch. Preorder Order Type", PreorderLbl);
        BETFNFashionSetup.Validate("Purch. Reorder Order Type", ReorderCodeTok);
        BETFNFashionSetup.Modify(false);
    end;

    // TODO: Replace Option with Enum once "BET FN Order Type".Type is migrated to Enum in the main app (LC0088)
#pragma warning disable LC0088
    local procedure CreateOrderType(var BETFNOrderType: Record "BET FN Order Type"; OrderTypeType: Option Purchase,Sale; OrdTypeCode: Code[10]; Description: Text[30]; CheckAvail: Boolean; CheckSeasCol: Boolean)
#pragma warning restore LC0088
    begin
        // Use both key fields (Type + Code) when retrieving the record. The table uses a composite key.
        if not BETFNOrderType.Get(OrderTypeType, OrdTypeCode) then begin
            BETFNOrderType.Init();
            BETFNOrderType.Validate(Code, OrdTypeCode);
            BETFNOrderType.Validate(Description, Description);
            BETFNOrderType.Validate(Type, OrderTypeType);
            BETFNOrderType.Validate("Check Availability", CheckAvail);
            BETFNOrderType.Validate("Check Season Colours", CheckSeasCol);
            BETFNOrderType.Insert(true);
        end;
    end;
}
