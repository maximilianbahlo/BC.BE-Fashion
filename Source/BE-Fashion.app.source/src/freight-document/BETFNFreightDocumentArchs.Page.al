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
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("No."; Rec."No.")
                {
                }
                field(Description; Rec.Description)
                {
                }
                field("Shipping Agent Code"; Rec."Shipping Agent Code")
                {
                }
                field("Shipping Agent Service Code"; Rec."Shipping Agent Service Code")
                {
                }
                field("Shipping Agent Name"; Rec."Shipping Agent Name")
                {
                }
                field("Total Weight"; Rec."Total Weight")
                {
                }
                field("Total Quantity"; Rec."Total Quantity")
                {
                }
                field("Shipment Date Filter"; Rec."Shipment Date Filter")
                {
                }
                field("Customer No."; Rec."Customer No.")
                {
                }
                field("License plate truck"; Rec."License plate truck")
                {
                }
                field("Seal Number"; Rec."Seal Number")
                {
                }
                field("Logistic Document are to post"; Rec."Logistic Document are to post")
                {
                }
                field("All Lines are posted"; Rec."All Lines are posted")
                {
                }
                field("Error in Lines"; Rec."Error in Lines")
                {
                }
                field("Registering Date"; Rec."Registering Date")
                {
                }
                field("Registering Time"; Rec."Registering Time")
                {
                }
                field("Registering by User"; Rec."Registering by User")
                {
                }
                field("Document No."; Rec."Document No.")
                {
                }
                field("Ship-to Name"; Rec."Ship-to Name")
                {
                }
                field("Ship-to Name 2"; Rec."Ship-to Name 2")
                {
                }
                field("Ship-to Name 3"; Rec."Ship-to Name 3")
                {
                }
                field("Ship-to Address"; Rec."Ship-to Address")
                {
                }
                field("Ship-to Address 2"; Rec."Ship-to Address 2")
                {
                }
                field("Ship-to City"; Rec."Ship-to City")
                {
                }
                field("Ship-to Contact"; Rec."Ship-to Contact")
                {
                }
                field("Ship-to Post Code"; Rec."Ship-to Post Code")
                {
                }
                field("Ship-to County"; Rec."Ship-to County")
                {
                }
                field("Ship-to Country/Region Code"; Rec."Ship-to Country/Region Code")
                {
                }
                field(Status; Rec.Status)
                {
                }
                field("Created Date"; Rec."Created Date")
                {
                }
                field("Created Time"; Rec."Created Time")
                {
                    Visible = false;
                    Enabled = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#29179 Pending removal - field will be replaced with System field';
                    ObsoleteTag = '23.1';
                }
                field("Created by user"; Rec."Created by user")
                {
                    Visible = false;
                    Enabled = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#29179 Pending removal - field will be replaced with System field';
                    ObsoleteTag = '23.1';
                }
                field("Printed Date"; Rec."Printed Date")
                {
                }
                field("Printed Time"; Rec."Printed Time")
                {
                }
                field("Printed by user"; Rec."Printed by user")
                {
                }
                field("Sender Name"; Rec."Sender Name")
                {
                }
                field("Sender Name 2"; Rec."Sender Name 2")
                {
                    Visible = false;
                }
                field("Sender Address"; Rec."Sender Address")
                {
                }
                field("Sender Address 2"; Rec."Sender Address 2")
                {
                    Visible = false;
                }
                field("Sender City"; Rec."Sender City")
                {
                    Visible = false;
                }
                field("Sender Phone No."; Rec."Sender Phone No.")
                {
                    Visible = false;
                }
                field("Sender Phone No. 2"; Rec."Sender Phone No. 2")
                {
                    Visible = false;
                }
                field("Sender Telex No."; Rec."Sender Telex No.")
                {
                    Visible = false;
                }
                field("Sender Fax No."; Rec."Sender Fax No.")
                {
                    Visible = false;
                }
                field("Sender Post Code"; Rec."Sender Post Code")
                {
                    Visible = false;
                }
                field("Sender County"; Rec."Sender County")
                {
                    Visible = false;
                }
                field("Sender Country/Region Code"; Rec."Sender Country/Region Code")
                {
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

