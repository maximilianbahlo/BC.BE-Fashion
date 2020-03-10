pageextension 5407717 "Location List Ext" extends "Location List"
{
    layout
    {
        addfirst(Control1)
        {
            field("Attached to Company"; "Attached to Company")
            {
                Editable = false;
            }
        }
        addafter(Code)
        {
            field(Description; Description)
            {
            }
        }
        addlast(Control1)
        {
            field("Name 2"; "Name 2")
            {
                Visible = false;
            }
            field(Address; Address)
            {
            }
            field("Address 2"; "Address 2")
            {
            }
            field("Post Code"; "Post Code")
            {
            }
            field(City; City)
            {
            }
            field("Country/Region Code"; "Country/Region Code")
            {
            }
            field("Direct Shipment"; "Direct Shipment")
            {
            }
            field(Active; Active)
            {
            }
            field(Shop; Shop)
            {
            }
            field("Main Warehouse"; "Main Warehouse")
            {
            }
            field("Require Receive"; "Require Receive")
            {
            }
            field("Require Shipment"; "Require Shipment")
            {
            }
            field("Advice Location"; "Advice Location")
            {
            }
            field("Advice Default Target Location"; "Advice Default Target Location")
            {
            }
            field("Use As In-Transit"; "Use As In-Transit")
            {
            }
            field("Location Price Group"; "Location Price Group")
            {
            }
            field("Allow Sales Inv. with ItemShip"; "Allow Sales Inv. with ItemShip")
            {
            }
            field("Allow Sales CrM. with ItemShip"; "Allow Sales CrM. with ItemShip")
            {
            }
            field("Allow Purch Inv. with ItemShip"; "Allow Purch Inv. with ItemShip")
            {
            }
            field("Allow Purch CrM. with ItemShip"; "Allow Purch CrM. with ItemShip")
            {
            }
            field("2 Step Multip. allowed"; "2 Step Multip. allowed")
            {
            }
            field("No Check Unit Cost necessary"; "No Check Unit Cost necessary")
            {
                Style = Strong;
                StyleExpr = TRUE;
                ToolTip = 'Field only to use if it is necessary to post Pos. Adjustmen without Unit Cost.';
            }
            field("Posting not allowed"; "Posting not allowed")
            {
            }
            field("Transfer with Invoice/Cr. Memo"; "Transfer with Invoice/Cr. Memo")
            {
            }
            field("Buy-from Vendor No."; "Buy-from Vendor No.")
            {
            }
            field("Sell-to Customer No."; "Sell-to Customer No.")
            {
            }
        }
    }

    actions
    {
        addafter("&Location")
        {
            action("Shop Classes")
            {
                Caption = 'Shop Classes';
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
