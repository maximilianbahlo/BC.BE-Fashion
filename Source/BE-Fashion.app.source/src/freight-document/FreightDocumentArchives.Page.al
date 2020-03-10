page 5407855 "Freight Document Archives"
{
    Caption = 'Freight Document Archives';
    CardPageID = "Freight Document Archive";
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    PageType = List;
    SourceTable = "Freight DocumentHeader Archive";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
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
                field("Total Weight"; "Total Weight")
                {
                }
                field("Total Quantity"; "Total Quantity")
                {
                }
                field("Shipment Date Filter"; "Shipment Date Filter")
                {
                }
                field("Customer No."; "Customer No.")
                {
                }
                field("License plate truck"; "License plate truck")
                {
                }
                field("Seal Number"; "Seal Number")
                {
                }
                field("Logistic Document are to post"; "Logistic Document are to post")
                {
                }
                field("All Lines are posted"; "All Lines are posted")
                {
                }
                field("Error in Lines"; "Error in Lines")
                {
                }
                field("Registering Date"; "Registering Date")
                {
                }
                field("Registering Time"; "Registering Time")
                {
                }
                field("Registering by User"; "Registering by User")
                {
                }
                field("Document No."; "Document No.")
                {
                }
                field("Ship-to Name"; "Ship-to Name")
                {
                }
                field("Ship-to Name 2"; "Ship-to Name 2")
                {
                }
                field("Ship-to Name 3"; "Ship-to Name 3")
                {
                }
                field("Ship-to Address"; "Ship-to Address")
                {
                }
                field("Ship-to Address 2"; "Ship-to Address 2")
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
                field(Status; Status)
                {
                }
                field("Created Date"; "Created Date")
                {
                }
                field("Created Time"; "Created Time")
                {
                }
                field("Created by user"; "Created by user")
                {
                }
                field("Printed Date"; "Printed Date")
                {
                }
                field("Printed Time"; "Printed Time")
                {
                }
                field("Printed by user"; "Printed by user")
                {
                }
                field("Sender Name"; "Sender Name")
                {
                }
                field("Sender Name 2"; "Sender Name 2")
                {
                    Visible = false;
                }
                field("Sender Address"; "Sender Address")
                {
                }
                field("Sender Address 2"; "Sender Address 2")
                {
                    Visible = false;
                }
                field("Sender City"; "Sender City")
                {
                    Visible = false;
                }
                field("Sender Phone No."; "Sender Phone No.")
                {
                    Visible = false;
                }
                field("Sender Phone No. 2"; "Sender Phone No. 2")
                {
                    Visible = false;
                }
                field("Sender Telex No."; "Sender Telex No.")
                {
                    Visible = false;
                }
                field("Sender Fax No."; "Sender Fax No.")
                {
                    Visible = false;
                }
                field("Sender Post Code"; "Sender Post Code")
                {
                    Visible = false;
                }
                field("Sender County"; "Sender County")
                {
                    Visible = false;
                }
                field("Sender Country/Region Code"; "Sender Country/Region Code")
                {
                }
            }
        }
        area(factboxes)
        {
            systempart(Control5079248; Links)
            {
            }
            systempart(Control5079247; Notes)
            {
            }
        }
    }

    actions
    {
    }
}

