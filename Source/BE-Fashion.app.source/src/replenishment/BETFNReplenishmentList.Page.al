/// <summary>
/// [replenishment]
/// Modules: 
/// </summary>
page 5079290 "BET FN Replenishment List"
{
    // Fashion NOS

    ApplicationArea = All;
    Caption = 'Replenishment List';
    CardPageID = "BET FN Replenishment";
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Replenishment Header";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field("No."; "No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No.';
                }
                field(Description; Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field("Turnover Time Calc. Formula"; "Turnover Time Calc. Formula")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Turnover Time Calculation Formula.';
                }
                field("Order Time Calc. Formula"; "Order Time Calc. Formula")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Order Time Calculation Formula.';
                }
                field("Location Filter"; "Location Filter")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Filter.';
                }
                field("Delete after Processing"; "Delete after Processing")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Delete after Processing.';
                }
                field("Order Date"; "Order Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Order Date.';
                }
                field("Purchaser Code"; "Purchaser Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Purchaser Code.';
                }
                field("Type of Replenishment"; "Type of Replenishment")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Type of Replenishment.';
                }
                field("No. Series"; "No. Series")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No. Series.';
                }
                field("Create Date"; "Create Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Creation Date.';
                }
                field("Create Time"; "Create Time")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the creation time.';
                }
                field("Create from User ID"; "Create from User ID")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the User ID that has created the document.';
                }
                field("Expected Receipt Date Order"; "Expected Receipt Date Order")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Expected Receipt Date Order.';
                }
                field("Purch. Order to Location"; "Purch. Order to Location")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Purch. Order to Location.';
                }
                field("Create Type of Purchase Order"; "Create Type of Purchase Order")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the order type of the purchase order.';
                }
                field("Sales Datefilter Text"; "Sales Datefilter Text")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sales Datefilter Text.';
                }
                field("Purch. Order Datefilter Text"; "Purch. Order Datefilter Text")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Purch. Order Datefilter Text.';
                }
                field("Documents Created"; "Documents Created")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Documents Created.';
                }
                field("Documents Created From User"; "Documents Created From User")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Documents Created From User.';
                }
                field("Documents Created Date"; "Documents Created Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Documents Created Date.';
                }
                field("Documents Created Time"; "Documents Created Time")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Documents Created Time.';
                }
            }
        }
        area(factboxes)
        {
            systempart(Control1900383207; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                ApplicationArea = All;
                Visible = true;
            }
        }
    }

    actions
    {
    }
}

