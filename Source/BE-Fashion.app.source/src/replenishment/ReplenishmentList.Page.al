page 5079290 "Replenishment List"
{
    // Fashion NOS

    Caption = 'Replenishment List';
    CardPageID = Replenishment;
    Editable = false;
    PageType = List;
    SourceTable = "Replenishment Header";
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
                }
                field(Description; Description)
                {
                }
                field("Turnover Time Calc. Formula"; "Turnover Time Calc. Formula")
                {
                }
                field("Order Time Calc. Formula"; "Order Time Calc. Formula")
                {
                }
                field("Location Filter"; "Location Filter")
                {
                }
                field("Delete after Processing"; "Delete after Processing")
                {
                }
                field("Order Date"; "Order Date")
                {
                }
                field("Purchaser Code"; "Purchaser Code")
                {
                }
                field("Type of Replenishment"; "Type of Replenishment")
                {
                }
                field("No. Series"; "No. Series")
                {
                }
                field("Create Date"; "Create Date")
                {
                }
                field("Create Time"; "Create Time")
                {
                }
                field("Create from User ID"; "Create from User ID")
                {
                }
                field("Expected Receipt Date Order"; "Expected Receipt Date Order")
                {
                }
                field("Purch. Order to Location"; "Purch. Order to Location")
                {
                }
                field("Create Type of Purchase Order"; "Create Type of Purchase Order")
                {
                }
                field("Sales Datefilter Text"; "Sales Datefilter Text")
                {
                }
                field("Purch. Order Datefilter Text"; "Purch. Order Datefilter Text")
                {
                }
                field("Documents Created"; "Documents Created")
                {
                }
                field("Documents Created From User"; "Documents Created From User")
                {
                }
                field("Documents Created Date"; "Documents Created Date")
                {
                }
                field("Documents Created Time"; "Documents Created Time")
                {
                }
            }
        }
        area(factboxes)
        {
            systempart(Control1900383207; Links)
            {
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                Visible = true;
            }
        }
    }

    actions
    {
    }
}

