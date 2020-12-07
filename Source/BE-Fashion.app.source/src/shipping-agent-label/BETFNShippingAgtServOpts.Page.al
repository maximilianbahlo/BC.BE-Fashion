/// <summary>
/// [shipping-agent-label]
/// Modules: 
/// </summary>
page 5232696 "BET FN Shipping Agt Serv Opts"
{
    // beterna bsf 29.10.2018 Objekt erstellt

    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Shipping Agent Service Options';
    PageType = List;
    SourceTable = "BET FN Shipping Agent Serv Opt";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Shipping Agent Code"; "Shipping Agent Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipping Agent Code.';
                }
                field("Code"; Code)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Code.';
                }
                field(Description; Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field("Insurance Amount"; "Insurance Amount")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Insurance Amount.';
                }
                field("Is Return Label"; "Is Return Label")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Is Return Label.';
                }
                field("Return Label Code"; "Return Label Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Return Label Code.';
                }
                field("DHL Express Service Type"; "DHL Express Service Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the DHL Express Service Type.';
                }
                field("DHL Ex. Data Staging"; "DHL Ex. Data Staging")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the DHL Ex. Data Staging.';
                }
                field("DHL Ex. Transport Insurance"; "DHL Ex. Transport Insurance")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the DHL Ex. Transport Insurance.';
                }
                field("DHL Ex. Early Delivery before8"; "DHL Ex. Early Delivery before8")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the DHL Ex. Early Delivery before8.';
                }
                field("DHL Ex. Evening Delivery 17-22"; "DHL Ex. Evening Delivery 17-22")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the DHL Ex. Evening Delivery 17-22.';
                }
                field("DHL Ex. Saturday deliv. natio."; "DHL Ex. Saturday deliv. natio.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the DHL Ex. Saturday deliv. natio.';
                }
                field("DHL Ex. Saturday deliv. inter."; "DHL Ex. Saturday deliv. inter.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the DHL Ex. Saturday deliv. inter.';
                }
                field("DHL Ex.Sundays/Holidays Deliv."; "DHL Ex.Sundays/Holidays Deliv.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the DHL Ex.Sundays/Holidays Deliv.';
                }
                field("DHL Ex. Late Pickup"; "DHL Ex. Late Pickup")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the DHL Ex. Late Pickup.';
                }
                field("DHL Ex. Saturday Pickup"; "DHL Ex. Saturday Pickup")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the DHL Ex. Saturday Pickup.';
                }
                field("DHL Ex. Hold for Collection"; "DHL Ex. Hold for Collection")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the DHL Ex. Hold for Collection.';
                }
                field("DHL Ex. Neutral Delivery"; "DHL Ex. Neutral Delivery")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the DHL Ex. Neutral Delivery.';
                }
                field("DHL Ex. Duties and Taxes Paid"; "DHL Ex. Duties and Taxes Paid")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the DHL Ex. Duties and Taxes Paid.';
                }
                field("DHL Ex. Import Billing"; "DHL Ex. Import Billing")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the DHL Ex. Import Billing.';
                }
                field("DHL Ex. Deliv. on Appointment"; "DHL Ex. Deliv. on Appointment")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the DHL Ex. Deliv. on Appointment.';
                }
            }
        }
    }

    actions
    {
    }

    trigger OnAfterGetRecord()
    begin
        ShowControls();
    end;

    trigger OnOpenPage()
    begin
        ShowControls();
    end;

    var
        ShowDhlExpr_G: Boolean;
        ShowInsuranceAmt_G: Boolean;

    local procedure ShowControls()
    var
        ShippingAgent_LT: Record "Shipping Agent";
    begin
        if not ShippingAgent_LT.Get("Shipping Agent Code") then begin
            Clear(ShippingAgent_LT);
            if GetFilter("Shipping Agent Code") <> '' then
                ShippingAgent_LT.Code := GetFilter("Shipping Agent Code");
        end;

        ShowDhlExpr_G := ShippingAgent_LT."BET FN Interface Type" = ShippingAgent_LT."BET FN Interface Type"::"DHL Express";
        ShowInsuranceAmt_G := ShowDhlExpr_G;
    end;
}

