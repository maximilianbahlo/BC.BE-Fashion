namespace BeTerna.Fashion.Demo.Intercompany;

using BeTerna.Fashion.Demo.Core;
using BeTerna.Fashion.Demo.Sales;
using BeTerna.Fashion.Demo.Tool;
using Microsoft.Intercompany.Partner;
using Microsoft.Sales.Customer;

codeunit 5594405 "Create IC Customer"
{
    Access = Internal;
    Permissions =
        tabledata Customer = rm,
        tabledata "IC Partner" = rm;

    trigger OnRun()
    var
        DemoToolHelper: Codeunit "Demo Tool Helper";
        CreateOrderType: Codeunit "Create Order Type";
    begin
        if DemoToolHelper.GetDemoICRole() = Enum::"Demo IC Role"::"IC Warehouse" then begin
            CreateCustomerICFashionSales();
            CreateOrderType.CreateICSalesOrder();
        end;
    end;

    procedure CreateCustomerICFashionSales(): Code[20]
    var
        CreateICPartner: Codeunit "Create IC Partner";
        CreateFashionCustomer: Codeunit "Create Fashion Customer";
    begin
        exit(LinkCustomerToICPartner(CreateFashionCustomer.CreateCustomerICFashionSales(), CreateICPartner.CreateICPartnerSales()));
    end;

    local procedure LinkCustomerToICPartner(CustomerNo: Code[20]; ICPartnerCode: Code[20]): Code[20]
    var
        Customer: Record Customer;
        ICPartner: Record "IC Partner";
    begin
        if not ICPartner.Get(ICPartnerCode) then
            exit(CustomerNo);

        if ICPartner."Customer No." <> CustomerNo then begin
            ICPartner.Validate("Customer No.", CustomerNo);
            ICPartner.Modify(true);
        end;

        // IC Partner validation normally sets the IC Partner Code on the customer.
        if Customer.Get(CustomerNo) then
            if Customer."IC Partner Code" <> ICPartnerCode then begin
                Customer."IC Partner Code" := ICPartnerCode;
                Customer.Modify(true);
            end;
        exit(CustomerNo);
    end;
}
