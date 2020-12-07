/// <summary>
/// [freight-document]
/// Modules: 
/// </summary>
page 5407855 "BET FN Freight Document Archs"
{
    ApplicationArea = All;
    Caption = 'Freight Document Archives';
    CardPageID = "BET FN Freight Document Arch";
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    PageType = List;
    SourceTable = "BET FN Freight Doc Hdr Arch";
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
                field("Shipping Agent Code"; "Shipping Agent Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipping Agent Code.';
                }
                field("Shipping Agent Service Code"; "Shipping Agent Service Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipping Agent Service Code.';
                }
                field("Shipping Agent Name"; "Shipping Agent Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipping Agent Name.';
                }
                field("Total Weight"; "Total Weight")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Total Weight.';
                }
                field("Total Quantity"; "Total Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Total Quantity.';
                }
                field("Shipment Date Filter"; "Shipment Date Filter")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipment Date Filter.';
                }
                field("Customer No."; "Customer No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Customer No.';
                }
                field("License plate truck"; "License plate truck")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the License plate truck.';
                }
                field("Seal Number"; "Seal Number")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Seal Number.';
                }
                field("Logistic Document are to post"; "Logistic Document are to post")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the logistic document should be posted.';
                }
                field("All Lines are posted"; "All Lines are posted")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies that all lines are posted.';
                }
                field("Error in Lines"; "Error in Lines")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies that an error exists in the lines.';
                }
                field("Registering Date"; "Registering Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Registering Date.';
                }
                field("Registering Time"; "Registering Time")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Registering Time.';
                }
                field("Registering by User"; "Registering by User")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the user that has registered the document.';
                }
                field("Document No."; "Document No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document No.';
                }
                field("Ship-to Name"; "Ship-to Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to Name.';
                }
                field("Ship-to Name 2"; "Ship-to Name 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to Name 2.';
                }
                field("Ship-to Name 3"; "Ship-to Name 3")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to Name 3.';
                }
                field("Ship-to Address"; "Ship-to Address")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to Address.';
                }
                field("Ship-to Address 2"; "Ship-to Address 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to Address 2.';
                }
                field("Ship-to City"; "Ship-to City")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to City.';
                }
                field("Ship-to Contact"; "Ship-to Contact")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to Contact.';
                }
                field("Ship-to Post Code"; "Ship-to Post Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to Post Code.';
                }
                field("Ship-to County"; "Ship-to County")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to County.';
                }
                field("Ship-to Country/Region Code"; "Ship-to Country/Region Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to Country/Region Code.';
                }
                field(Status; Status)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Status.';
                }
                field("Created Date"; "Created Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the creation date.';
                }
                field("Created Time"; "Created Time")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Creation Time.';
                }
                field("Created by user"; "Created by user")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the creating user.';
                }
                field("Printed Date"; "Printed Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the printing date.';
                }
                field("Printed Time"; "Printed Time")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the printing time.';
                }
                field("Printed by user"; "Printed by user")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the printing user.';
                }
                field("Sender Name"; "Sender Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sender Name.';
                }
                field("Sender Name 2"; "Sender Name 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sender Name 2.';
                    Visible = false;
                }
                field("Sender Address"; "Sender Address")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sender Address.';
                }
                field("Sender Address 2"; "Sender Address 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sender Address 2.';
                    Visible = false;
                }
                field("Sender City"; "Sender City")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sender City.';
                    Visible = false;
                }
                field("Sender Phone No."; "Sender Phone No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sender Phone No.';
                    Visible = false;
                }
                field("Sender Phone No. 2"; "Sender Phone No. 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sender Phone No. 2.';
                    Visible = false;
                }
                field("Sender Telex No."; "Sender Telex No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sender Telex No.';
                    Visible = false;
                }
                field("Sender Fax No."; "Sender Fax No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sender Fax No.';
                    Visible = false;
                }
                field("Sender Post Code"; "Sender Post Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sender Post Code.';
                    Visible = false;
                }
                field("Sender County"; "Sender County")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sender County.';
                    Visible = false;
                }
                field("Sender Country/Region Code"; "Sender Country/Region Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sender Country/Region Code.';
                }
            }
        }
        area(factboxes)
        {
            systempart(Control5079248; Links)
            {
                ApplicationArea = All;
            }
            systempart(Control5079247; Notes)
            {
                ApplicationArea = All;
            }
        }
    }

    actions
    {
    }
}

