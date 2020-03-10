pageextension 5407716 "Location Card Ext" extends "Location Card"
{
    layout
    {
        addafter(Code)
        {
            field(Description; Description)
            {
            }
        }

        addlast(General)
        {
            field("Attached to Company"; "Attached to Company")
            {
            }
            field("No Check Unit Cost necessary"; "No Check Unit Cost necessary")
            {
                Style = Strong;
                StyleExpr = TRUE;
                ToolTip = 'Field only to use if it is necessary to post Pos. Adjustmen without Unit Cost.';
            }
            field("Loc.Group Filter UnitCost Calc"; "Loc.Group Filter UnitCost Calc")
            {
            }
            field("Posting not allowed"; "Posting not allowed")
            {
                Style = Strong;
                StyleExpr = TRUE;
            }
        }

        addafter(City)
        {
            field(County; County)
            {
                Importance = Additional;
            }
        }

        addafter("Country/Region Code")
        {
            field("Area"; Area)
            {
            }
            field("Area Name"; "Area Name")
            {
            }
        }

        addfirst(Warehouse)
        {
            field("Shipping Agent Code"; "Shipping Agent Code")
            {
            }
            field("Shipping Agent Service Code"; "Shipping Agent Service Code")
            {
            }
        }

        addafter("Bin Policies")
        {
            group(Fashion)
            {
                Caption = 'Fashion';
                field(Type; Type)
                {
                }
                field(Sequence; Sequence)
                {
                }
                field(Active; Active)
                {
                    Importance = Promoted;
                }
                field("Main Warehouse"; "Main Warehouse")
                {
                    Importance = Promoted;
                }
                field(Shop; Shop)
                {
                    Importance = Promoted;
                }
                field("Direct Shipment"; "Direct Shipment")
                {
                }
                field("Location Price Group"; "Location Price Group")
                {
                }
                field("Deliver with In-Transit"; "Deliver with In-Transit")
                {
                }
                field("Replenishment from Location"; "Replenishment from Location")
                {
                }
                field("Sequence for distribution"; "Sequence for distribution")
                {
                }
                field("Ranking Base"; "Ranking Base")
                {
                }
                field(Ranking; Ranking)
                {
                }
                field("Check Printjob Exists Whs.Rec."; "Check Printjob Exists Whs.Rec.")
                {
                }
                field("Check Printjob Exists Whs.Shp."; "Check Printjob Exists Whs.Shp.")
                {
                }
                field("Advice Default Target Location"; "Advice Default Target Location")
                {
                }
                field("Advice Location"; "Advice Location")
                {
                    Editable = false;
                }
                field("Advice Location QM"; "Advice Location QM")
                {
                }
                field("Global Dimension 1 Code"; "Global Dimension 1 Code")
                {
                }
                field("Global Dimension 2 Code"; "Global Dimension 2 Code")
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
            }

            group(EDI)
            {
                Caption = 'EDI';
                field("No. of GLN"; "No. of GLN")
                {
                }
            }

            group("BE.Logistik")
            {
                Caption = 'BE.Logistik';
                field("Purchase Return Bin Code"; "Purchase Return Bin Code")
                {
                }
                field("Sales Return Bin Code"; "Sales Return Bin Code")
                {
                }
                field("Avail. Loc. Group Purchase"; "Avail. Loc. Group Purchase")
                {
                }
                field("Avail. Loc. Group Sales"; "Avail. Loc. Group Sales")
                {
                }
                field("Avail. Loc. Group Inventory"; "Avail. Loc. Group Inventory")
                {
                }
                field("Avail. Loc. Group Sales Order"; "Avail. Loc. Group Sales Order")
                {
                }
                field("Avail. Inventory Zone Group"; "Avail. Inventory Zone Group")
                {
                }
                field("Avail. Loc. Group Ass. Model"; "Avail. Loc. Group Ass. Model")
                {
                }
                field("Avail. Loc. Group Ass. Ingred."; "Avail. Loc. Group Ass. Ingred.")
                {
                }
                field("Avail. Loc. Group Prod.Model"; "Avail. Loc. Group Prod.Model")
                {
                }
                field("Avail. Loc. Group Prod.Ingred."; "Avail. Loc. Group Prod.Ingred.")
                {
                }
                field("Allocation Zone Group"; "Allocation Zone Group")
                {
                }
                group("2 Step Picking")
                {
                    Caption = '2 Step Picking';
                    field("2 Step Multip. allowed"; "2 Step Multip. allowed")
                    {
                    }
                    field("2 St. Multip. S. O. max. Lines"; "2 St. Multip. S. O. max. Lines")
                    {
                        Editable = "2 Step Multip. allowed";
                    }
                    field("2 St. Multip. S. O. max. Qty"; "2 St. Multip. S. O. max. Qty")
                    {
                        Editable = "2 Step Multip. allowed";
                    }
                    field("2 St. Multip. S. O. max. SKU Q"; "2 St. Multip. S. O. max. SKU Q")
                    {
                        Editable = "2 Step Multip. allowed";
                    }
                    field("2 St. Multip. max. No. of S. O"; "2 St. Multip. max. No. of S. O")
                    {
                        Editable = "2 Step Multip. allowed";
                    }
                    field("2 St. Multip. Pick from Zone"; "2 St. Multip. Pick from Zone")
                    {
                    }
                }
            }

            group(Innercompany)
            {
                Caption = 'Innercompany';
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
    }

    actions
    {
        addlast("&Location")
        {
            action("Sales Areas")
            {
                Caption = 'Sales Areas';
                Image = Zones;
                Promoted = true;
                PromotedCategory = Process;
                RunObject = Page "Sales Area";
                RunPageLink = "Location Code" = FIELD(Code);
                RunPageView = SORTING("Location Code", "Area Code", "Start Date", Type, Code);
            }
            action("&Opening Times")
            {
                Caption = '&Opening Times';
                Image = Timeline;
                RunObject = Page "Opening Times";
                RunPageLink = "Location Code" = FIELD(Code);
                RunPageView = SORTING("Location Code", "Start Date", Weekday);
            }
            action(Replenishment)
            {
                Caption = 'Replenishment';
                Description = 'FN NOS';
                Image = Timeline;
                Promoted = true;
                PromotedCategory = Process;
                RunObject = Page "Replenishment Locations";
                RunPageLink = "Location Code" = FIELD(Code);
            }
            action("Shop Classes")
            {
                Caption = 'Shop Classes';
                Enabled = Shop;
                Image = BOMLevel;
                Promoted = true;
                PromotedCategory = Process;
                RunObject = Page "Shop Classes Assigned";
                RunPageLink = "Location Code" = FIELD(Code);
            }
            action("Actions")
            {
                Caption = 'Actions';
                Image = Campaign;
                Promoted = true;
                PromotedCategory = Process;
                RunObject = Page "Branch Retail Actions";
                RunPageLink = "Location Code" = FIELD(Code);
            }
        }
    }
}
