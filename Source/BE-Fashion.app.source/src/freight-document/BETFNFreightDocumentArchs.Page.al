/// <summary>
/// [freight-document]
/// Modules: 
/// </summary>
page 5407855 "BET FN Freight Document Archs"
{
    ApplicationArea = All;
    Caption = 'Freight Document Archives';
    CardPageId = "BET FN Freight Document Arch";
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    PageType = List;
    SourceTable = "BET FN Freight Doc Hdr Arch";
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("No."; Rec."No.")
                {
                    ToolTip = 'Specifies the No.';
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the Description.';
                }
                field("Shipping Agent Code"; Rec."Shipping Agent Code")
                {
                    ToolTip = 'Specifies the Shipping Agent Code.';
                }
                field("Shipping Agent Service Code"; Rec."Shipping Agent Service Code")
                {
                    ToolTip = 'Specifies the Shipping Agent Service Code.';
                }
                field("Shipping Agent Name"; Rec."Shipping Agent Name")
                {
                    ToolTip = 'Specifies the Shipping Agent Name.';
                }
                field("Total Weight"; Rec."Total Weight")
                {
                    ToolTip = 'Specifies the Total Weight.';
                }
                field("Total Quantity"; Rec."Total Quantity")
                {
                    ToolTip = 'Specifies the Total Quantity.';
                }
                field("Shipment Date Filter"; Rec."Shipment Date Filter")
                {
                    ToolTip = 'Specifies the Shipment Date Filter.';
                }
                field("Customer No."; Rec."Customer No.")
                {
                    ToolTip = 'Specifies the Customer No.';
                }
                field("License plate truck"; Rec."License plate truck")
                {
                    ToolTip = 'Specifies the License plate truck.';
                }
                field("Seal Number"; Rec."Seal Number")
                {
                    ToolTip = 'Specifies the Seal Number.';
                }
                field("Logistic Document are to post"; Rec."Logistic Document are to post")
                {
                    ToolTip = 'Specifies if the logistic document should be posted.';
                }
                field("All Lines are posted"; Rec."All Lines are posted")
                {
                    ToolTip = 'Specifies that all lines are posted.';
                }
                field("Error in Lines"; Rec."Error in Lines")
                {
                    ToolTip = 'Specifies that an error exists in the lines.';
                }
                field("Registering Date"; Rec."Registering Date")
                {
                    ToolTip = 'Specifies the Registering Date.';
                }
                field("Registering Time"; Rec."Registering Time")
                {
                    ToolTip = 'Specifies the Registering Time.';
                }
                field("Registering by User"; Rec."Registering by User")
                {
                    ToolTip = 'Specifies the user that has registered the document.';
                }
                field("Document No."; Rec."Document No.")
                {
                    ToolTip = 'Specifies the Document No.';
                }
                field("Ship-to Name"; Rec."Ship-to Name")
                {
                    ToolTip = 'Specifies the Ship-to Name.';
                }
                field("Ship-to Name 2"; Rec."Ship-to Name 2")
                {
                    ToolTip = 'Specifies the Ship-to Name 2.';
                }
                field("Ship-to Name 3"; Rec."Ship-to Name 3")
                {
                    ToolTip = 'Specifies the Ship-to Name 3.';
                }
                field("Ship-to Address"; Rec."Ship-to Address")
                {
                    ToolTip = 'Specifies the Ship-to Address.';
                }
                field("Ship-to Address 2"; Rec."Ship-to Address 2")
                {
                    ToolTip = 'Specifies the Ship-to Address 2.';
                }
                field("Ship-to City"; Rec."Ship-to City")
                {
                    ToolTip = 'Specifies the Ship-to City.';
                }
                field("Ship-to Contact"; Rec."Ship-to Contact")
                {
                    ToolTip = 'Specifies the Ship-to Contact.';
                }
                field("Ship-to Post Code"; Rec."Ship-to Post Code")
                {
                    ToolTip = 'Specifies the Ship-to Post Code.';
                }
                field("Ship-to County"; Rec."Ship-to County")
                {
                    ToolTip = 'Specifies the Ship-to County.';
                }
                field("Ship-to Country/Region Code"; Rec."Ship-to Country/Region Code")
                {
                    ToolTip = 'Specifies the Ship-to Country/Region Code.';
                }
                field(Status; Rec.Status)
                {
                    ToolTip = 'Specifies the Status.';
                }
                field("Created Date"; Rec."Created Date")
                {
                    ToolTip = 'Specifies the creation date.';
                }
                field("Created Time"; Rec."Created Time")
                {
                    ToolTip = 'Specifies the Creation Time.';
                    Visible = false;
                    Enabled = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#29179 Pending removal - field will be replaced with System field';
                    ObsoleteTag = '23.1';
                }
                field("Created by user"; Rec."Created by user")
                {
                    ToolTip = 'Specifies the creating user.';
                    Visible = false;
                    Enabled = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#29179 Pending removal - field will be replaced with System field';
                    ObsoleteTag = '23.1';
                }
                field("Printed Date"; Rec."Printed Date")
                {
                    ToolTip = 'Specifies the printing date.';
                }
                field("Printed Time"; Rec."Printed Time")
                {
                    ToolTip = 'Specifies the printing time.';
                }
                field("Printed by user"; Rec."Printed by user")
                {
                    ToolTip = 'Specifies the printing user.';
                }
                field("Sender Name"; Rec."Sender Name")
                {
                    ToolTip = 'Specifies the Sender Name.';
                }
                field("Sender Name 2"; Rec."Sender Name 2")
                {
                    ToolTip = 'Specifies the Sender Name 2.';
                    Visible = false;
                }
                field("Sender Address"; Rec."Sender Address")
                {
                    ToolTip = 'Specifies the Sender Address.';
                }
                field("Sender Address 2"; Rec."Sender Address 2")
                {
                    ToolTip = 'Specifies the Sender Address 2.';
                    Visible = false;
                }
                field("Sender City"; Rec."Sender City")
                {
                    ToolTip = 'Specifies the Sender City.';
                    Visible = false;
                }
                field("Sender Phone No."; Rec."Sender Phone No.")
                {
                    ToolTip = 'Specifies the Sender Phone No.';
                    Visible = false;
                }
                field("Sender Phone No. 2"; Rec."Sender Phone No. 2")
                {
                    ToolTip = 'Specifies the Sender Phone No. 2.';
                    Visible = false;
                }
                field("Sender Telex No."; Rec."Sender Telex No.")
                {
                    ToolTip = 'Specifies the Sender Telex No.';
                    Visible = false;
                }
                field("Sender Fax No."; Rec."Sender Fax No.")
                {
                    ToolTip = 'Specifies the Sender Fax No.';
                    Visible = false;
                }
                field("Sender Post Code"; Rec."Sender Post Code")
                {
                    ToolTip = 'Specifies the Sender Post Code.';
                    Visible = false;
                }
                field("Sender County"; Rec."Sender County")
                {
                    ToolTip = 'Specifies the Sender County.';
                    Visible = false;
                }
                field("Sender Country/Region Code"; Rec."Sender Country/Region Code")
                {
                    ToolTip = 'Specifies the Sender Country/Region Code.';
                }
            }
        }
        area(FactBoxes)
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

