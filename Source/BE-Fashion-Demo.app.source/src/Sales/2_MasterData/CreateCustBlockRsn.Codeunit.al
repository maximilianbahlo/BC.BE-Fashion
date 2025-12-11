namespace BeTerna.Fashion.Demo.Sales;

using BeTerna.Fashion.Demo.Tool;

codeunit 5240949 "Create Cust Block Rsn"
{
    Access = Internal;
    Permissions =
                    tabledata "BET FN Customer Block Reason" = rimd;

    var
        BETFNCustomerBlockReasonGlobal: Record "BET FN Customer Block Reason";
        SalesLbl: Codeunit "Sales Labels";

    trigger OnRun()
    var
        DemoToolHelper: Codeunit "Demo Tool Helper";
    begin
        CreateCustomerBlockReasonNoBlock();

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
        CreateCustomerBlockReason(BETFNCustomerBlockReasonGlobal, SalesLbl.GetBlockReason000Tok(), SalesLbl.GetNoBlockLbl(), false, false, false, false);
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

    procedure CreateCustomerBlockReasonDF(): Code[10]
    begin
        Clear(BETFNCustomerBlockReasonGlobal);
        CreateCustomerBlockReason(BETFNCustomerBlockReasonGlobal, SalesLbl.GetBlockReasonDFTok(), '', false, false, false, false);
        exit(BETFNCustomerBlockReasonGlobal.Code);
    end;

    procedure CreateCustomerBlockReasonKK(): Code[10]
    begin
        Clear(BETFNCustomerBlockReasonGlobal);
        CreateCustomerBlockReason(BETFNCustomerBlockReasonGlobal, SalesLbl.GetBlockReasonKKTok(), SalesLbl.GetSmallCustomerLbl(), true, false, false, false);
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
        BETFNCustomerBlockReason.Code := Code;
        BETFNCustomerBlockReason.Description := Description;
        if Default then
            BETFNCustomerBlockReason.Default := Default;
        if BlockOrder then
            BETFNCustomerBlockReason."Block Order" := BlockOrder;
        if BlockAllocation then
            BETFNCustomerBlockReason."Block Allocation" := BlockAllocation;
        if BlockShipment then
            BETFNCustomerBlockReason."Block Shipment" := BlockShipment;
        BETFNCustomerBlockReason.CalcFields("No. of Customers");
        BETFNCustomerBlockReason.Insert(true);
    end;
}