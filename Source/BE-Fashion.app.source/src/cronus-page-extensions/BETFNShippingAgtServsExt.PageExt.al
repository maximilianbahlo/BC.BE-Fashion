/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5079214 "BET FN Shipping Agt Servs Ext" extends "Shipping Agent Services"
{
    ObsoleteState = Pending;
    ObsoleteReason = 'Pending Removal';
    ObsoleteTag = '20.2';

    layout
    {
        addafter(CustomizedCalendar)
        {
            field("BET FN DHL Product Code"; Rec."BET FN DHL Product Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies a parameter for the DHL interface. Please refer to the official documentation.';
                Visible = ShowDhlBoth_G;
                ObsoleteState = Pending;
                ObsoleteReason = 'Pending removal';
                ObsoleteTag = '20.2';
            }
            field("BET FN DHL Allowance Part Dlvy"; Rec."BET FN DHL Allowance Part Dlvy")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies a parameter for the DHL-interface. Please refer to the official documentation.';
                Visible = ShowDhlIntra_G;
                ObsoleteState = Pending;
                ObsoleteReason = 'Pending removal';
                ObsoleteTag = '20.2';
            }
            field("BET FN DHL Multipack"; Rec."BET FN DHL Multipack")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies a parameter for the DHL-interface. Please refer to the official documentation.';
                Visible = ShowDhlIntra_G;
                ObsoleteState = Pending;
                ObsoleteReason = 'Pending removal';
                ObsoleteTag = '20.2';
            }
            field("BET FN DHL Participation"; Rec."BET FN DHL Participation")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies a parameter for the DHL-interface. Please refer to the official documentation.';
                Visible = ShowDhlVers_G;
                ObsoleteState = Pending;
                ObsoleteReason = 'Pending removal';
                ObsoleteTag = '20.2';
            }
            field("BET FN DHL Go Green"; Rec."BET FN DHL Go Green")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies a parameter for the DHL-interface. Please refer to the official documentation.';
                Visible = ShowDhlVers_G;
                ObsoleteState = Pending;
                ObsoleteReason = 'Pending removal';
                ObsoleteTag = '20.2';
            }
            field("BET FN DHL Notification"; Rec."BET FN DHL Notification")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies a parameter for the DHL-interface. Please refer to the official documentation.';
                Visible = ShowDhlVers_G;
                ObsoleteState = Pending;
                ObsoleteReason = 'Pending removal';
                ObsoleteTag = '20.2';
            }
            field("BET FN DHL Return Label"; Rec."BET FN DHL Return Label")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies a parameter for the DHL-interface. Please refer to the official documentation.';
                Visible = ShowDhlVers_G;
                ObsoleteState = Pending;
                ObsoleteReason = 'Pending removal';
                ObsoleteTag = '20.2';
            }
            field("BET FN DHL Export Document"; Rec."BET FN DHL Export Document")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies a parameter for the DHL-interface. Please refer to the official documentation.';
                Visible = ShowDhlVers_G;
                ObsoleteState = Pending;
                ObsoleteReason = 'Pending removal';
                ObsoleteTag = '20.2';
            }
            field("BET FN DHL Notice Of Non Dlvby"; Rec."BET FN DHL Notice Of Non Dlvby")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies a parameter for the DHL-interface. Please refer to the official documentation.';
                Visible = ShowDhlVers_G;
                ObsoleteState = Pending;
                ObsoleteReason = 'Pending removal';
                ObsoleteTag = '20.2';
            }
            field("BET FN DHL Additional Insur"; Rec."BET FN DHL Additional Insur")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies a parameter for the DHL-interface. Please refer to the official documentation.';
                Visible = ShowDhlVers_G;
                ObsoleteState = Pending;
                ObsoleteReason = 'Pending removal';
                ObsoleteTag = '20.2';
            }
            field("BET FN Insurance Amount"; Rec."BET FN Insurance Amount")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies a parameter for the DHL-interface. Please refer to the official documentation.';
                Visible = ShowInsuranceAmt_G;
                ObsoleteState = Pending;
                ObsoleteReason = 'Pending removal';
                ObsoleteTag = '20.2';
            }
            field("BET FN UPS Service Code"; Rec."BET FN UPS Service Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies a parameter for the UPS-interface. Please refer to the official documentation.';
                Visible = ShowUps_G;
                ObsoleteState = Pending;
                ObsoleteReason = 'Pending removal';
                ObsoleteTag = '20.2';
            }
            field("BET FN UPS Multipack"; Rec."BET FN UPS Multipack")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies a parameter for the UPS-interface. Please refer to the official documentation.';
                Visible = ShowUps_G;
                ObsoleteState = Pending;
                ObsoleteReason = 'Pending removal';
                ObsoleteTag = '20.2';
            }
            field("BET FN UPS Return Shipment"; Rec."BET FN UPS Return Shipment")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies a parameter for the UPS-interface. Please refer to the official documentation.';
                Visible = ShowUps_G;
                ObsoleteState = Pending;
                ObsoleteReason = 'Pending removal';
                ObsoleteTag = '20.2';
            }
            field("BET FN UPS Return Shpt Code"; Rec."BET FN UPS Return Shpt Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies a parameter for the UPS-interface. Please refer to the official documentation.';
                Visible = ShowUps_G;
                ObsoleteState = Pending;
                ObsoleteReason = 'Pending removal';
                ObsoleteTag = '20.2';
            }
            field("BET FN DPD Shipping Service"; Rec."BET FN DPD Shipping Service")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies a parameter for the DPD-interface. Please refer to the official documentation.';
                Visible = ShowDpd_G;
                ObsoleteState = Pending;
                ObsoleteReason = 'Pending removal';
                ObsoleteTag = '20.2';
            }
            field("BET FN PCH Service Group ID"; Rec."BET FN PCH Service Group ID")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies a parameter for the DPD-interface. Please refer to the official documentation.';
                Visible = ShowPCH_G;
                ObsoleteState = Pending;
                ObsoleteReason = 'Pending removal';
                ObsoleteTag = '20.2';
            }
            field("BET FN PCH Basic Service Code"; Rec."BET FN PCH Basic Service Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies a parameter for the DPD-interface. Please refer to the official documentation.';
                Visible = ShowPCH_G;
                ObsoleteState = Pending;
                ObsoleteReason = 'Pending removal';
                ObsoleteTag = '20.2';
            }
            field("BET FN PCH Return"; Rec."BET FN PCH Return")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies a parameter for the DPD-interface. Please refer to the official documentation..';
                Visible = ShowPCH_G;
                ObsoleteState = Pending;
                ObsoleteReason = 'Pending removal';
                ObsoleteTag = '20.2';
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

    [Obsolete('Pending Removal', '20.2')]
    local procedure ShowControls()
    var
        ShippingAgent_LT: Record "Shipping Agent";
    begin
        if not ShippingAgent_LT.Get(Rec."Shipping Agent Code") then begin
            Clear(ShippingAgent_LT);
            if Rec.GetFilter("Shipping Agent Code") <> '' then
                ShippingAgent_LT.Code := Rec.GetFilter("Shipping Agent Code");
        end;
        ShowDhlIntra_G := ShippingAgent_LT."BET FN Interface Type" = ShippingAgent_LT."BET FN Interface Type"::"DHL Intraship";
        ShowDhlVers_G := ShippingAgent_LT."BET FN Interface Type" = ShippingAgent_LT."BET FN Interface Type"::"DHL Shipping";
        ShowDhlBoth_G := ShowDhlVers_G or ShowDhlIntra_G;

        ShowUps_G := ShippingAgent_LT."BET FN Interface Type" = ShippingAgent_LT."BET FN Interface Type"::UPS;
        ShowDpd_G := ShippingAgent_LT."BET FN Interface Type" in
          [ShippingAgent_LT."BET FN Interface Type"::"DPD Cloud", ShippingAgent_LT."BET FN Interface Type"::"DPD Core"];

        ShowPCH_G := ShippingAgent_LT."BET FN Interface Type" = ShippingAgent_LT."BET FN Interface Type"::"Swiss Post";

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
