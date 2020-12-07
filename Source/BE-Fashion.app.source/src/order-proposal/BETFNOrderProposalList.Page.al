/// <summary>
/// [order-proposal]
/// Modules: 
/// </summary>
page 5232710 "BET FN Order Proposal List"
{
    // beterna MTH 17.08.18 KBS

    ApplicationArea = All;
    Caption = 'Order Proposal List';
    CardPageID = "BET FN Order Proposal";
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Order Proposal Header";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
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
                field(Status; Status)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Status.';
                }
                field("No. Series"; "No. Series")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No. Series.';
                }
                field("Type of Calculation"; "Type of Calculation")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Type of Calculation.';
                }
                field("Creation Date"; "Creation Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Creation Date.';
                }
                field("Creation Time"; "Creation Time")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Creation Time.';
                }
                field("User ID"; "User ID")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the User ID.';
                }
                field("Sales Orders until Ship.-Date"; "Sales Orders until Ship.-Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sales Orders until Ship.-Date.';
                }
                field("Purch.-Orders until Rcpt.-Date"; "Purch.-Orders until Rcpt.-Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Purch.-Orders until Rcpt.-Date.';
                }
                field("Order Season Filter"; "Order Season Filter")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Order Season Filter.';
                }
                field("Item No. Filter"; "Item No. Filter")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No. Filter.';
                }
                field("Item No. 2 Filter"; "Item No. 2 Filter")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No. 2 Filter.';
                }
                field("Item Category Filter"; "Item Category Filter")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Category Filter.';
                }
                field("Location Filter"; "Location Filter")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Filter.';
                }
                field("Location Group Filter"; "Location Group Filter")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Group Filter.';
                }
                field("Vendor Filter"; "Vendor Filter")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor Filter.';
                }
            }
        }
        area(factboxes)
        {
            systempart(Control5079220; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control5079200; Notes)
            {
                ApplicationArea = All;
            }
        }
    }

    actions
    {
    }
}

