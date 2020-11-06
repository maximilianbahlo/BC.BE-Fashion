/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5079214 "Shipping Agent Services Ext" extends "Shipping Agent Services"
{
    layout
    {
        addafter(CustomizedCalendar)
        {
            field("DHL ProductCode"; "DHL ProductCode")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies a parameter for the DHL interface. Please refer to the official documentation.';
                Visible = ShowDhlBoth_G;
            }
            field("DHL allow partially delivery"; "DHL allow partially delivery")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies a parameter for the DHL-interface. Please refer to the official documentation.';
                Visible = ShowDhlIntra_G;
            }
            field("DHL Multipack"; "DHL Multipack")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies a parameter for the DHL-interface. Please refer to the official documentation.';
                Visible = ShowDhlIntra_G;
            }
            field("DHL Teilnahme"; "DHL Teilnahme")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies a parameter for the DHL-interface. Please refer to the official documentation.';
                Visible = ShowDhlVers_G;
            }
            field("DHL Go Green"; "DHL Go Green")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies a parameter for the DHL-interface. Please refer to the official documentation.';
                Visible = ShowDhlVers_G;
            }
            field("DHL Notification"; "DHL Notification")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies a parameter for the DHL-interface. Please refer to the official documentation.';
                Visible = ShowDhlVers_G;
            }
            field("DHL Return Label"; "DHL Return Label")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies a parameter for the DHL-interface. Please refer to the official documentation.';
                Visible = ShowDhlVers_G;
            }
            field("DHL Export Doc."; "DHL Export Doc.")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies a parameter for the DHL-interface. Please refer to the official documentation.';
                Visible = ShowDhlVers_G;
            }
            field("DHL Notice of non Deliverabil."; "DHL Notice of non Deliverabil.")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies a parameter for the DHL-interface. Please refer to the official documentation.';
                Visible = ShowDhlVers_G;
            }
            field("DHL Add. Insurance"; "DHL Add. Insurance")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies a parameter for the DHL-interface. Please refer to the official documentation.';
                Visible = ShowDhlVers_G;
            }
            field("Insurance Amount"; "Insurance Amount")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies a parameter for the DHL-interface. Please refer to the official documentation.';
                Visible = ShowInsuranceAmt_G;
            }
            field("UPS Service Code"; "UPS Service Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies a parameter for the UPS-interface. Please refer to the official documentation.';
                Visible = ShowUps_G;
            }
            field("UPS Multipack"; "UPS Multipack")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies a parameter for the UPS-interface. Please refer to the official documentation.';
                Visible = ShowUps_G;
            }
            field("UPS Return Shipment"; "UPS Return Shipment")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies a parameter for the UPS-interface. Please refer to the official documentation.';
                Visible = ShowUps_G;
            }
            field("UPS Ret. Ship. Code"; "UPS Ret. Ship. Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies a parameter for the UPS-interface. Please refer to the official documentation.';
                Visible = ShowUps_G;
            }
            field("DPD Ship. Service"; "DPD Ship. Service")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies a parameter for the DPD-interface. Please refer to the official documentation.';
                Visible = ShowDpd_G;
            }
            field("PCH ServiceGroupID"; "PCH ServiceGroupID")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies a parameter for the DPD-interface. Please refer to the official documentation.';
                Visible = ShowPCH_G;
            }
            field("PCH Basic Sevice Code"; "PCH Basic Sevice Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies a parameter for the DPD-interface. Please refer to the official documentation.';
                Visible = ShowPCH_G;
            }
            field("PCH Retoure"; "PCH Retoure")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies a parameter for the DPD-interface. Please refer to the official documentation..';
                Visible = ShowPCH_G;
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        ShowControls();
    end;

    trigger OnOpenPage()
    begin
        ShowControls();
    end;

    local procedure ShowControls()
    var
        ShippingAgent_LT: Record "Shipping Agent";
    begin
        if not ShippingAgent_LT.Get("Shipping Agent Code") then begin
            Clear(ShippingAgent_LT);
            if GetFilter("Shipping Agent Code") <> '' then
                ShippingAgent_LT.Code := GetFilter("Shipping Agent Code");
        end;
        ShowDhlIntra_G := ShippingAgent_LT."Interface Type" = ShippingAgent_LT."Interface Type"::"DHL Intraship";
        ShowDhlVers_G := ShippingAgent_LT."Interface Type" = ShippingAgent_LT."Interface Type"::"DHL Versenden";
        ShowDhlBoth_G := ShowDhlVers_G or ShowDhlIntra_G;

        ShowUps_G := ShippingAgent_LT."Interface Type" = ShippingAgent_LT."Interface Type"::UPS;
        ShowDpd_G := ShippingAgent_LT."Interface Type" in
          [ShippingAgent_LT."Interface Type"::"DPD Cloud", ShippingAgent_LT."Interface Type"::"Core DPD"];

        ShowPCH_G := ShippingAgent_LT."Interface Type" = ShippingAgent_LT."Interface Type"::"Post CH";

        ShowInsuranceAmt_G := ShowDhlVers_G;
    end;

    var
        ShowDhlBoth_G: Boolean;
        ShowDhlIntra_G: Boolean;
        ShowDhlVers_G: Boolean;
        ShowUps_G: Boolean;
        ShowDpd_G: Boolean;
        ShowPCH_G: Boolean;
        ShowInsuranceAmt_G: Boolean;
}
