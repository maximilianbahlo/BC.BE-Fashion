#pragma warning disable LC0015 // Obsolete codeunit
#pragma warning disable LC0011
#pragma warning disable AA0247
codeunit 5594448 "BET FD Create Cust Block Rsn"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#37634 Replaced by new demo data creation framework. (I did it better)';
    ObsoleteTag = '27.0';
    trigger OnRun()
    begin
        CreateCustomerBlockReasons();
    end;

    /// <summary>
    /// Creates BE-terna Fashion Demo customer block reasons
    /// </summary>
    /// <param name="BETFNCustomerBlockReason"></param>
    /// <param name="Code"></param>
    /// <param name="Description"></param>
    /// <param name="Default"></param>
    /// <param name="BlockOrder"></param>
    /// <param name="BlockAllocation"></param>
    /// <param name="BlockShipment"></param>
    local procedure CreateCustomerBlockReason(var BETFNCustomerBlockReason: Record "BET FN Customer Block Reason"; Code: Code[10]; Description: Text[50]; Default: Boolean; BlockOrder: Boolean; BlockAllocation: Boolean; BlockShipment: Boolean)
    begin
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

    /// <summary>
    /// Creates fashion customer block reasons
    /// </summary>
    local procedure CreateCustomerBlockReasons()
    var
        BETFNCustomerBlockReason: Record "BET FN Customer Block Reason";
    begin
        Clear(BETFNCustomerBlockReason);
        CreateCustomerBlockReason(BETFNCustomerBlockReason, '000', 'No Block', false, false, false, false);
        Clear(BETFNCustomerBlockReason);
        CreateCustomerBlockReason(BETFNCustomerBlockReason, '001', 'New application', false, true, true, true);
        Clear(BETFNCustomerBlockReason);
        CreateCustomerBlockReason(BETFNCustomerBlockReason, '002', 'Order entry block', false, true, false, false);
        Clear(BETFNCustomerBlockReason);
        CreateCustomerBlockReason(BETFNCustomerBlockReason, '003', 'Allocation and delivery block', false, false, true, true);
        Clear(BETFNCustomerBlockReason);
        CreateCustomerBlockReason(BETFNCustomerBlockReason, '004', 'Delivery block', false, false, false, true);
        Clear(BETFNCustomerBlockReason);
        CreateCustomerBlockReason(BETFNCustomerBlockReason, 'DF', '', false, false, false, false);
        Clear(BETFNCustomerBlockReason);
        CreateCustomerBlockReason(BETFNCustomerBlockReason, 'KK', 'Small customer', true, false, false, false);
        Clear(BETFNCustomerBlockReason);
        CreateCustomerBlockReason(BETFNCustomerBlockReason, 'LU', 'Logistics change', false, false, false, true);
        Clear(BETFNCustomerBlockReason);
        CreateCustomerBlockReason(BETFNCustomerBlockReason, 'SZ', 'Poor payer', false, true, true, true);
    end;
}