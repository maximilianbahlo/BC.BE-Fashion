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
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field("Shipping Agent Code"; Rec."Shipping Agent Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipping Agent Code.';
                }
                field("Shipping Agent Service Code"; Rec."Shipping Agent Service Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipping Agent Service Code.';
                }
                field("Shipping Agent Name"; Rec."Shipping Agent Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipping Agent Name.';
                }
                field("Total Weight"; Rec."Total Weight")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Total Weight.';
                }
                field("Total Quantity"; Rec."Total Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Total Quantity.';
                }
                field("Shipment Date Filter"; Rec."Shipment Date Filter")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipment Date Filter.';
                }
                field("Customer No."; Rec."Customer No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Customer No.';
                }
                field("License plate truck"; Rec."License plate truck")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the License plate truck.';
                }
                field("Seal Number"; Rec."Seal Number")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Seal Number.';
                }
                field("Logistic Document are to post"; Rec."Logistic Document are to post")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the logistic document should be posted.';
                }
                field("All Lines are posted"; Rec."All Lines are posted")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies that all lines are posted.';
                }
                field("Error in Lines"; Rec."Error in Lines")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies that an error exists in the lines.';
                }
                field("Registering Date"; Rec."Registering Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Registering Date.';
                }
                field("Registering Time"; Rec."Registering Time")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Registering Time.';
                }
                field("Registering by User"; Rec."Registering by User")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the user that has registered the document.';
                }
                field("Document No."; Rec."Document No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document No.';
                }
                field("Ship-to Name"; Rec."Ship-to Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to Name.';
                }
                field("Ship-to Name 2"; Rec."Ship-to Name 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to Name 2.';
                }
                field("Ship-to Name 3"; Rec."Ship-to Name 3")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to Name 3.';
                }
                field("Ship-to Address"; Rec."Ship-to Address")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to Address.';
                }
                field("Ship-to Address 2"; Rec."Ship-to Address 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to Address 2.';
                }
                field("Ship-to City"; Rec."Ship-to City")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to City.';
                }
                field("Ship-to Contact"; Rec."Ship-to Contact")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to Contact.';
                }
                field("Ship-to Post Code"; Rec."Ship-to Post Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to Post Code.';
                }
                field("Ship-to County"; Rec."Ship-to County")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to County.';
                }
                field("Ship-to Country/Region Code"; Rec."Ship-to Country/Region Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to Country/Region Code.';
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Status.';
                }
                field("Created Date"; Rec."Created Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the creation date.';
                }
                field("Created Time"; Rec."Created Time")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Creation Time.';
                }
                field("Created by user"; Rec."Created by user")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the creating user.';
                }
                field("Printed Date"; Rec."Printed Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the printing date.';
                }
                field("Printed Time"; Rec."Printed Time")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the printing time.';
                }
                field("Printed by user"; Rec."Printed by user")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the printing user.';
                }
                field("Sender Name"; Rec."Sender Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sender Name.';
                }
                field("Sender Name 2"; Rec."Sender Name 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sender Name 2.';
                    Visible = false;
                }
                field("Sender Address"; Rec."Sender Address")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sender Address.';
                }
                field("Sender Address 2"; Rec."Sender Address 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sender Address 2.';
                    Visible = false;
                }
                field("Sender City"; Rec."Sender City")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sender City.';
                    Visible = false;
                }
                field("Sender Phone No."; Rec."Sender Phone No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sender Phone No.';
                    Visible = false;
                }
                field("Sender Phone No. 2"; Rec."Sender Phone No. 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sender Phone No. 2.';
                    Visible = false;
                }
                field("Sender Telex No."; Rec."Sender Telex No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sender Telex No.';
                    Visible = false;
                }
                field("Sender Fax No."; Rec."Sender Fax No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sender Fax No.';
                    Visible = false;
                }
                field("Sender Post Code"; Rec."Sender Post Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sender Post Code.';
                    Visible = false;
                }
                field("Sender County"; Rec."Sender County")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sender County.';
                    Visible = false;
                }
                field("Sender Country/Region Code"; Rec."Sender Country/Region Code")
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

