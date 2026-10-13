namespace BeTerna.Fashion.Demo.Core;

using Microsoft.Foundation.Shipping;
using Microsoft.Sales.Customer;

codeunit 5399176 "Create Shipping Agent"
{
    Access = Internal;
    Permissions =
        tabledata "Shipping Agent" = ri,
        tabledata "Shipping Agent Services" = ri,
        tabledata Customer = m;

    var
        ShippingLabels: Codeunit "Shipping Labels";
        ShippingAgentCounter: Integer;

    trigger OnRun()
    begin
        CreateUPSWithStandardService();
    end;

    local procedure CreateUPSWithStandardService()
    var
        ShippingAgent: Record "Shipping Agent";
        ShippingAgentServices: Record "Shipping Agent Services";
    begin
        if not ShippingAgent.Get(ShippingLabels.GetUPSTok()) then begin
            ShippingAgent.Init();
            ShippingAgent.Validate(Code, ShippingLabels.GetUPSTok());
            ShippingAgent.Validate(Name, ShippingLabels.GetUPSTok());
            ShippingAgent.Insert(true);
        end;

        if ShippingAgentServices.Get(ShippingLabels.GetUPSTok(), ShippingLabels.GetStandardShippingAgentServiceCodeTok()) then
            exit;

        ShippingAgentServices.Init();
        ShippingAgentServices.Validate("Shipping Agent Code", ShippingLabels.GetUPSTok());
        ShippingAgentServices.Validate(Code, ShippingLabels.GetStandardShippingAgentServiceCodeTok());
        ShippingAgentServices.Validate(Description, ShippingLabels.GetStandardShippingAgentServiceDescriptionLbl());
        ShippingAgentServices.Insert(true);
    end;

    procedure AssignToCustomer(var Customer: Record Customer)
    begin
        ShippingAgentCounter += 1;
        if ShippingAgentCounter mod 2 = 1 then
            Customer.Validate("Shipping Agent Code", ShippingLabels.GetDHLTok())
        else
            Customer.Validate("Shipping Agent Code", ShippingLabels.GetUPSTok());
        Customer.Validate("Shipping Agent Service Code", ShippingLabels.GetStandardShippingAgentServiceCodeTok());
        Customer.Modify(true);
    end;
}