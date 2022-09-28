/// <summary>
/// 
/// Modules: [shipping-agent-label]
/// </summary>
page 5232726 "BET FN Shpg Agt Own Authn"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Shipping Agent Label Own Authentication';
    PageType = List;
    SourceTable = "BET FN Shipping Agt Own Authn";
    ObsoleteState = Pending;
    ObsoleteReason = 'Pending removal';
    ObsoleteTag = '20.2';

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Interface Type"; Rec."Interface Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Interface Type.';
                }
                field("Own Auth. Type"; Rec."Own Auth. Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Own Authentication Type.';
                }
                field("Own Auth. Code"; Rec."Own Auth. Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Own Authentication Code.';
                }
                field("UPS Shipper No."; Rec."UPS Shipper No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the UPS Shipper No.';
                }
                field("UPS Access License No."; Rec."UPS Access License No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the UPS Access License No.';
                }
                field("UPS User ID"; Rec."UPS User ID")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the UPS User ID.';
                }
                field("UPS Password"; Rec."UPS Password")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the UPS Password.';
                }
                field("UPS Test Shipper No."; Rec."UPS Test Shipper No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the UPS Test Shipper No.';
                }
                field("UPS Test Access License No."; Rec."UPS Test Access License No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the UPS Test Access License No.';
                }
                field("UPS Test User ID"; Rec."UPS Test User ID")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the UPS Test User ID.';
                }
                field("UPS Test Password"; Rec."UPS Test Password")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the UPS Test Password.';
                }
                field("UPS negotiated Rates"; Rec."UPS negotiated Rates")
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

