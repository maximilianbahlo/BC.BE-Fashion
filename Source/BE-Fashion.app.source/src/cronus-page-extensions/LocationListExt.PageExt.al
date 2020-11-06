/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407717 "Location List Ext" extends "Location List"
{
    layout
    {
        addfirst(Control1)
        {
            field("Attached to Company"; "Attached to Company")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Company where the location is attached to.';
                Editable = false;
            }
        }
        addafter(Code)
        {
            field(Description; Description)
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Description.';
            }
        }
        addlast(Control1)
        {
            field("Name 2"; "Name 2")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Name 2.';
                Visible = false;
            }
            field(Address; Address)
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Address.';
            }
            field("Address 2"; "Address 2")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Address 2.';
            }
            field("Post Code"; "Post Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Post Code.';
            }
            field(City; City)
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the City.';
            }
            field("Country/Region Code"; "Country/Region Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Country/Region Code.';
            }
            field("Direct Shipment"; "Direct Shipment")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies if Direct Shipment is used.';
            }
            field(Active; Active)
            {
                ApplicationArea = All;
                Tooltip = 'Specifies if the location is active.';
            }
            field(Shop; Shop)
            {
                ApplicationArea = All;
                Tooltip = 'Specifies if the Location is a Shop.';
            }
            field("Main Warehouse"; "Main Warehouse")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies if the Location is a Main Warehouse.';
            }
            field("Require Receive"; "Require Receive")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies if the location requires a receipt document when receiving items.';
            }
            field("Require Shipment"; "Require Shipment")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies if the location requires a shipment document when shipping items.';
            }
            field("Advice Location"; "Advice Location")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies if the location is an advice location.';
            }
            field("Advice Default Target Location"; "Advice Default Target Location")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the default Target Location for advices.';
            }
            field("Use As In-Transit"; "Use As In-Transit")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies that this location is an in-transit location.';
            }
            field("Location Price Group"; "Location Price Group")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Location Price Group.';
            }
            field("Allow Sales Inv. with ItemShip"; "Allow Sales Inv. with ItemShip")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies if Sales Invoices with Item Shipping are allowed.';
            }
            field("Allow Sales CrM. with ItemShip"; "Allow Sales CrM. with ItemShip")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies if Sales Credit Memos with Item Shipping are allowed';
            }
            field("Allow Purch Inv. with ItemShip"; "Allow Purch Inv. with ItemShip")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies if Purchase Invoices with Item Shipping are allowed';
            }
            field("Allow Purch CrM. with ItemShip"; "Allow Purch CrM. with ItemShip")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies if Purchase Credit Memos with Item Shipping are allowed';
            }
            field("2 Step Multip. allowed"; "2 Step Multip. allowed")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies if 2-Step-Multipicking is allowed.';
            }
            field("No Check Unit Cost necessary"; "No Check Unit Cost necessary")
            {
                ApplicationArea = All;
                Style = Strong;
                StyleExpr = TRUE;
                ToolTip = 'Specifies if a check of the Unit Cost is not necessary, e.g. if you want to post a positive adjustment without unit costs.';
            }
            field("Posting not allowed"; "Posting not allowed")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies if Posting is not allowed.';
            }
            field("Transfer with Invoice/Cr. Memo"; "Transfer with Invoice/Cr. Memo")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies if innercompany transfers are realized via invoices and credit memos instead of transfer orders.';
            }
            field("Buy-from Vendor No."; "Buy-from Vendor No.")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Buy-from Vendor No.';
            }
            field("Sell-to Customer No."; "Sell-to Customer No.")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Sell-to Customer No.';
            }
        }
    }

    actions
    {
        addafter("&Location")
        {
            action("Shop Classes")
            {
                ApplicationArea = All;
                Caption = 'Shop Classes';
                Tooltip = 'Shop Classes';
                Enabled = Shop;
                Image = BOMLevel;
                //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                //PromotedCategory = Process;
                RunObject = Page "Shop Classes Assigned";
                RunPageLink = "Location Code" = FIELD(Code);
            }
        }
    }
}
