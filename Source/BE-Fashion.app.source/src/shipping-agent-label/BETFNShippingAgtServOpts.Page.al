/// <summary>
/// 
/// Modules: [shipping-agent-label]
/// </summary>
page 5232696 "BET FN Shipping Agt Serv Opts"
{
    // beterna bsf 29.10.2018 Objekt erstellt

    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Shipping Agent Service Options';
    PageType = List;
    SourceTable = "BET FN Shipping Agent Serv Opt";
    ObsoleteState = Pending;
    ObsoleteReason = 'Pending removal';
    ObsoleteTag = '20.2';

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Shipping Agent Code"; Rec."Shipping Agent Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipping Agent Code.';
                }
                field("Code"; Rec.Code)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Code.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field("Insurance Amount"; Rec."Insurance Amount")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Insurance Amount.';
                }
                field("Is Return Label"; Rec."Is Return Label")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Is Return Label.';
                }
                field("Return Label Code"; Rec."Return Label Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Return Label Code.';
                }
                field("DHL Express Service Type"; Rec."DHL Express Service Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the DHL Express Service Type.';
                }
                field("DHL Ex. Data Staging"; Rec."DHL Ex. Data Staging")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the DHL Ex. Data Staging.';
                }
                field("DHL Ex. Transport Insurance"; Rec."DHL Ex. Transport Insurance")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the DHL Ex. Transport Insurance.';
                }
                field("DHL Ex. Early Delivery before8"; Rec."DHL Ex. Early Delivery before8")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the DHL Ex. Early Delivery before8.';
                }
                field("DHL Ex. Evening Delivery 17-22"; Rec."DHL Ex. Evening Delivery 17-22")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the DHL Ex. Evening Delivery 17-22.';
                }
                field("DHL Ex. Saturday deliv. natio."; Rec."DHL Ex. Saturday deliv. natio.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the DHL Ex. Saturday deliv. natio.';
                }
                field("DHL Ex. Saturday deliv. inter."; Rec."DHL Ex. Saturday deliv. inter.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the DHL Ex. Saturday deliv. inter.';
                }
                field("DHL Ex.Sundays/Holidays Deliv."; Rec."DHL Ex.Sundays/Holidays Deliv.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the DHL Ex.Sundays/Holidays Deliv.';
                }
                field("DHL Ex. Late Pickup"; Rec."DHL Ex. Late Pickup")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the DHL Ex. Late Pickup.';
                }
                field("DHL Ex. Saturday Pickup"; Rec."DHL Ex. Saturday Pickup")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the DHL Ex. Saturday Pickup.';
                }
                field("DHL Ex. Hold for Collection"; Rec."DHL Ex. Hold for Collection")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the DHL Ex. Hold for Collection.';
                }
                field("DHL Ex. Neutral Delivery"; Rec."DHL Ex. Neutral Delivery")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the DHL Ex. Neutral Delivery.';
                }
                field("DHL Ex. Duties and Taxes Paid"; Rec."DHL Ex. Duties and Taxes Paid")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the DHL Ex. Duties and Taxes Paid.';
                }
                field("DHL Ex. Import Billing"; Rec."DHL Ex. Import Billing")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the DHL Ex. Import Billing.';
                }
                field("DHL Ex. Deliv. on Appointment"; Rec."DHL Ex. Deliv. on Appointment")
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
        if not ShippingAgent_LT.Get(Rec."Shipping Agent Code") then begin
            Clear(ShippingAgent_LT);
            if Rec.GetFilter("Shipping Agent Code") <> '' then
                ShippingAgent_LT.Code := Rec.GetFilter("Shipping Agent Code");
        end;

        ShowDhlExpr_G := ShippingAgent_LT."BET FN Interface Type" = ShippingAgent_LT."BET FN Interface Type"::"DHL Express";
        ShowInsuranceAmt_G := ShowDhlExpr_G;
    end;
}

