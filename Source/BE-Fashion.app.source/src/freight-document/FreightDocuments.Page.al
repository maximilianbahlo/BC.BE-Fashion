page 5079334 "Freight Documents"
{
    Caption = 'Freight Documents';
    CardPageID = "Freight Document";
    Editable = false;
    PageType = List;
    SourceTable = "Freight Document Header";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field(Status; Status)
                {
                }
                field("No."; "No.")
                {
                }
                field(Description; Description)
                {
                }
                field("Shipping Agent Code"; "Shipping Agent Code")
                {
                }
                field("Shipping Agent Service Code"; "Shipping Agent Service Code")
                {
                }
                field("Shipping Agent Name"; "Shipping Agent Name")
                {
                }
                field("Total Quantity"; "Total Quantity")
                {
                }
                field("Total Weight"; "Total Weight")
                {
                }
                field("Customer No."; "Customer No.")
                {
                }
                field("Ship-to Name"; "Ship-to Name")
                {
                }
                field("Ship-to Address"; "Ship-to Address")
                {
                }
                field("Ship-to City"; "Ship-to City")
                {
                }
                field("Ship-to Contact"; "Ship-to Contact")
                {
                }
                field("Ship-to Post Code"; "Ship-to Post Code")
                {
                }
                field("Ship-to County"; "Ship-to County")
                {
                }
                field("Ship-to Country/Region Code"; "Ship-to Country/Region Code")
                {
                }
                field("Created Date"; "Created Date")
                {
                }
                field("Printed Date"; "Printed Date")
                {
                }
                field("Sender Name"; "Sender Name")
                {
                }
                field("Sender Address"; "Sender Address")
                {
                }
                field("Sender City"; "Sender City")
                {
                }
                field("Sender County"; "Sender County")
                {
                }
                field("Sender Country/Region Code"; "Sender Country/Region Code")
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

