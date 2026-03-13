namespace BeTerna.Fashion.Demo.Core;

using BeTerna.Fashion.Demo.Tool;
codeunit 5240901 "Create Order Type"
{
    Access = Internal;
    Permissions = tabledata "BET FN Order Type" = ri,
                  tabledata "BET FN Fashion Setup" = rim;

    var
        BETFNOrderTypeGlobal: Record "BET FN Order Type";
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        PreorderLbl: Label 'PREORDER';
        PreorderPurchLbl: Label 'Preorder Purchase';
        ReorderCodeLbl: Label 'REORDER', Locked = true;
        ReorderLbl: Label 'Reorder';
        RawMaterialTok: Label 'RAW', Locked = true;
        RawMaterialLbl: Label 'Raw material';
        SampleCodeLbl: Label 'SAMPLE', Locked = true;
        SamplePurchLbl: Label 'Sample';
        SampleSalesLbl: Label 'Sample order to Customers';
        ImmediateOrderLbl: Label 'IMMEDIATE';
        ImmediateOrderDescLbl: Label 'Immediate order';
        PreorderSalesLbl: Label 'PREORDER';
        PreorderSalesDescLbl: Label 'Preorder Sales';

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
        CreateOrderType(BETFNOrderTypeGlobal, BETFNOrderTypeGlobal.Type::Purchase, ReorderCodeLbl, ReorderLbl, false, false);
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
        CreateOrderType(BETFNOrderTypeGlobal, BETFNOrderTypeGlobal.Type::Purchase, SampleCodeLbl, SamplePurchLbl, false, false);
        exit(BETFNOrderTypeGlobal.Code);
    end;

    procedure CreateSampleSalesOrder(): Code[10]
    begin
        Clear(BETFNOrderTypeGlobal);
        CreateOrderType(BETFNOrderTypeGlobal, BETFNOrderTypeGlobal.Type::Sale, SampleCodeLbl, SampleSalesLbl, false, false);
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

    procedure UpdateFashionSetup()
    begin
        BETFNFashionSetup.Get();
        BETFNFashionSetup.Validate("Use Order Type (Variable) Sal.", true);
        BETFNFashionSetup.Validate("Sales Preorder Order Type", PreorderSalesLbl);
        BETFNFashionSetup.Validate("Sales Reorder Order Type", ImmediateOrderLbl);
#pragma warning disable AL0432
        BETFNFashionSetup.Validate("Use Order Type (Variable) Pur.", true);
#pragma warning restore AL0432
        BETFNFashionSetup.Validate("Purch. Preorder Order Type", PreorderLbl);
        BETFNFashionSetup.Validate("Purch. Reorder Order Type", ReorderCodeLbl);
        BETFNFashionSetup.Modify();
    end;

    local procedure CreateOrderType(var BETFNOrderType: Record "BET FN Order Type"; OrderTypeType: Option Purchase,Sale; OrdTypeCode: Code[10]; Description: Text[30]; CheckAvail: Boolean; CheckSeasCol: Boolean)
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