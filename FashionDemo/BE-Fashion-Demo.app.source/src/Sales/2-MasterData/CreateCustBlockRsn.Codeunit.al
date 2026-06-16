namespace BeTerna.Fashion.Demo.Sales;

using BeTerna.Fashion.Demo.Tool;

codeunit 5240949 "Create Cust Block Rsn"
{
    Access = Internal;
    Permissions =
        tabledata "BET FN Customer Block Reason" = ri;

    var
        BETFNCustomerBlockReasonGlobal: Record "BET FN Customer Block Reason";
        SalesLbl: Codeunit "Sales Labels";

    trigger OnRun()
    var
        DemoToolHelper: Codeunit "Demo Tool Helper";
    begin
        CreateCustomerBlockReasonNoBlock();
        CreateCustomerBlockReason006SalesOrderBlocked();
        CreateCustomerBlockReason007PickingProposalBlocked();
        CreateCustomerBlockReason008ShipmentBlocked();
        CreateCustomerBlockReason999AllBlocked();

        if DemoToolHelper.IsDataCreationTypeMinimal() then
            exit;

        CreateCustomerBlockReasonNewApplication();
        CreateCustomerBlockReasonOrderEntryBlock();
        CreateCustomerBlockReasonAllocationAndDeliveryBlock();
        CreateCustomerBlockReasonDeliveryBlock();
        CreateCustomerBlockReasonDF();
        CreateCustomerBlockReasonKK();
        CreateCustomerBlockReasonLU();
        CreateCustomerBlockReasonSZ();
    end;

    procedure CreateCustomerBlockReasonNoBlock(): Code[10]
    begin
        Clear(BETFNCustomerBlockReasonGlobal);
        CreateCustomerBlockReason(BETFNCustomerBlockReasonGlobal, SalesLbl.GetBlockReason000Tok(), SalesLbl.GetNoBlockLbl(), true, false, false, false);
        exit(BETFNCustomerBlockReasonGlobal.Code);
    end;

    procedure CreateCustomerBlockReasonNewApplication(): Code[10]
    begin
        Clear(BETFNCustomerBlockReasonGlobal);
        CreateCustomerBlockReason(BETFNCustomerBlockReasonGlobal, SalesLbl.GetBlockReason001Tok(), SalesLbl.GetNewApplicationLbl(), false, true, true, true);
        exit(BETFNCustomerBlockReasonGlobal.Code);
    end;

    procedure CreateCustomerBlockReasonOrderEntryBlock(): Code[10]
    begin
        Clear(BETFNCustomerBlockReasonGlobal);
        CreateCustomerBlockReason(BETFNCustomerBlockReasonGlobal, SalesLbl.GetBlockReason002Tok(), SalesLbl.GetOrderEntryBlockLbl(), false, true, false, false);
        exit(BETFNCustomerBlockReasonGlobal.Code);
    end;

    procedure CreateCustomerBlockReasonAllocationAndDeliveryBlock(): Code[10]
    begin
        Clear(BETFNCustomerBlockReasonGlobal);
        CreateCustomerBlockReason(BETFNCustomerBlockReasonGlobal, SalesLbl.GetBlockReason003Tok(), SalesLbl.GetAllocationAndDeliveryBlockLbl(), false, false, true, true);
        exit(BETFNCustomerBlockReasonGlobal.Code);
    end;

    procedure CreateCustomerBlockReasonDeliveryBlock(): Code[10]
    begin
        Clear(BETFNCustomerBlockReasonGlobal);
        CreateCustomerBlockReason(BETFNCustomerBlockReasonGlobal, SalesLbl.GetBlockReason004Tok(), SalesLbl.GetDeliveryBlockLbl(), false, false, false, true);
        exit(BETFNCustomerBlockReasonGlobal.Code);
    end;

    procedure CreateCustomerBlockReason006SalesOrderBlocked(): Code[10]
    begin
        Clear(BETFNCustomerBlockReasonGlobal);
        CreateCustomerBlockReason(BETFNCustomerBlockReasonGlobal, SalesLbl.GetBlockReason006ORDTok(), SalesLbl.GetSalesOrderBlockedLbl(), false, true, false, false);
        exit(BETFNCustomerBlockReasonGlobal.Code);
    end;

    procedure CreateCustomerBlockReason007PickingProposalBlocked(): Code[10]
    begin
        Clear(BETFNCustomerBlockReasonGlobal);
        CreateCustomerBlockReason(BETFNCustomerBlockReasonGlobal, SalesLbl.GetBlockReason007PPPTok(), SalesLbl.GetPickingProposalBlockedLbl(), false, false, true, false);
        exit(BETFNCustomerBlockReasonGlobal.Code);
    end;

    procedure CreateCustomerBlockReason008ShipmentBlocked(): Code[10]
    begin
        Clear(BETFNCustomerBlockReasonGlobal);
        CreateCustomerBlockReason(BETFNCustomerBlockReasonGlobal, SalesLbl.GetBlockReason008SHIPTok(), SalesLbl.GetShipmentBlockedLbl(), false, false, false, true);
        exit(BETFNCustomerBlockReasonGlobal.Code);
    end;

    procedure CreateCustomerBlockReason999AllBlocked(): Code[10]
    begin
        Clear(BETFNCustomerBlockReasonGlobal);
        CreateCustomerBlockReason(BETFNCustomerBlockReasonGlobal, SalesLbl.GetBlockReason999TOTALTok(), SalesLbl.GetAllBlockedLbl(), false, true, true, true);
        exit(BETFNCustomerBlockReasonGlobal.Code);
    end;

    procedure CreateCustomerBlockReasonDF(): Code[10]
    begin
        Clear(BETFNCustomerBlockReasonGlobal);
        CreateCustomerBlockReason(BETFNCustomerBlockReasonGlobal, SalesLbl.GetBlockReasonDFTok(), '', false, false, false, false);
        exit(BETFNCustomerBlockReasonGlobal.Code);
    end;

    procedure CreateCustomerBlockReasonKK(): Code[10]
    begin
        Clear(BETFNCustomerBlockReasonGlobal);
        CreateCustomerBlockReason(BETFNCustomerBlockReasonGlobal, SalesLbl.GetBlockReasonKKTok(), SalesLbl.GetSmallCustomerLbl(), false, false, false, false);
        exit(BETFNCustomerBlockReasonGlobal.Code);
    end;

    procedure CreateCustomerBlockReasonLU(): Code[10]
    begin
        Clear(BETFNCustomerBlockReasonGlobal);
        CreateCustomerBlockReason(BETFNCustomerBlockReasonGlobal, SalesLbl.GetBlockReasonLUTok(), SalesLbl.GetLogisticsChangeLbl(), false, false, false, true);
        exit(BETFNCustomerBlockReasonGlobal.Code);
    end;

    procedure CreateCustomerBlockReasonSZ(): Code[10]
    begin
        Clear(BETFNCustomerBlockReasonGlobal);
        CreateCustomerBlockReason(BETFNCustomerBlockReasonGlobal, SalesLbl.GetBlockReasonSZTok(), SalesLbl.GetPoorPayerLbl(), false, true, true, true);
        exit(BETFNCustomerBlockReasonGlobal.Code);
    end;

    local procedure CreateCustomerBlockReason(var BETFNCustomerBlockReason: Record "BET FN Customer Block Reason"; Code: Code[10]; Description: Text[50]; Default: Boolean; BlockOrder: Boolean; BlockAllocation: Boolean; BlockShipment: Boolean)
    begin
        if BETFNCustomerBlockReason.Get(Code) then
            exit;

        BETFNCustomerBlockReason.Init();
        BETFNCustomerBlockReason.Validate(Code, Code);
        BETFNCustomerBlockReason.Validate(Description, Description);
        if Default then
            BETFNCustomerBlockReason.Validate(Default, Default);
        if BlockOrder then
            BETFNCustomerBlockReason.Validate("Block Order", BlockOrder);
        if BlockAllocation then
            BETFNCustomerBlockReason.Validate("Block Allocation", BlockAllocation);
        if BlockShipment then
            BETFNCustomerBlockReason.Validate("Block Shipment", BlockShipment);
        BETFNCustomerBlockReason.CalcFields("No. of Customers");
        BETFNCustomerBlockReason.Insert(true);
    end;
}