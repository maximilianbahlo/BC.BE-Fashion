/// <summary>
/// [shipping-agent-label]
/// Modules: 
/// </summary>
page 5232726 "Ship. Agent own Authentication"
{
    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Ship. Agent own Authentication';
    PageType = List;
    SourceTable = "Ship. Agent own Authentication";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Interface Type"; "Interface Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Interface Type.';
                }
                field("Own Auth. Type"; "Own Auth. Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Own Authentication Type.';
                }
                field("Own Auth. Code"; "Own Auth. Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Own Authentication Code.';
                }
                field("UPS Shipper No."; "UPS Shipper No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the UPS Shipper No.';
                }
                field("UPS Access License No."; "UPS Access License No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the UPS Access License No.';
                }
                field("UPS User ID"; "UPS User ID")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the UPS User ID.';
                }
                field("UPS Password"; "UPS Password")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the UPS Password.';
                }
                field("UPS Test Shipper No."; "UPS Test Shipper No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the UPS Test Shipper No.';
                }
                field("UPS Test Access License No."; "UPS Test Access License No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the UPS Test Access License No.';
                }
                field("UPS Test User ID"; "UPS Test User ID")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the UPS Test User ID.';
                }
                field("UPS Test Password"; "UPS Test Password")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the UPS Test Password.';
                }
                field("UPS negotiated Rates"; "UPS negotiated Rates")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the UPS negotiated Rates.';
                }
            }
        }
    }

    actions
    {
    }
}

