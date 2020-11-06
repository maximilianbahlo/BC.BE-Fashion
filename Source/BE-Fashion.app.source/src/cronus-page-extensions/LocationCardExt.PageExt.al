/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407716 "Location Card Ext" extends "Location Card"
{
    layout
    {
        addafter(Code)
        {
            field(Description; Description)
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Description.';
            }
        }

        addlast(General)
        {
            field("Attached to Company"; "Attached to Company")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Company where the location is attached to.';
            }
            field("No Check Unit Cost necessary"; "No Check Unit Cost necessary")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies if a check of the Unit Cost is not necessary, e.g. if you want to post a positive adjustment without unit costs.';
                Style = Strong;
                StyleExpr = TRUE;
            }
            field("Loc.Group Filter UnitCost Calc"; "Loc.Group Filter UnitCost Calc")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies "Loc.Group Filter Unit Cost Calculate".';
            }
            field("Posting not allowed"; "Posting not allowed")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies if Posting is not allowed.';
                Style = Strong;
                StyleExpr = TRUE;
            }
        }

        addafter(City)
        {
            field(County; County)
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the County.';
                Importance = Additional;
            }
        }

        addafter("Country/Region Code")
        {
            field("Area"; Area)
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Area.';
            }
            field("Area Name"; "Area Name")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Area Name.';
            }
        }

        addfirst(Warehouse)
        {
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
        }

        addafter("Bin Policies")
        {
            group(Fashion)
            {
                Caption = 'Fashion';
                field(Type; Type)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Type.';
                }
                field(Sequence; Sequence)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sequence.';
                }
                field(Active; Active)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the location is active.';
                    Importance = Promoted;
                }
                field("Main Warehouse"; "Main Warehouse")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the Location is a Main Warehouse.';
                    Importance = Promoted;
                }
                field(Shop; Shop)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the Location is a Shop.';
                    Importance = Promoted;
                }
                field("Direct Shipment"; "Direct Shipment")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if Direct Shipment is used.';
                }
                field("Location Price Group"; "Location Price Group")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Price Group.';
                }
                field("Deliver with In-Transit"; "Deliver with In-Transit")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if "Deliver with In-Transit" is used.';
                }
                field("Replenishment from Location"; "Replenishment from Location")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Code where this location is replenished from.';
                }
                field("Sequence for distribution"; "Sequence for distribution")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sequence for distribution.';
                }
                field("Ranking Base"; "Ranking Base")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ranking Base.';
                }
                field(Ranking; Ranking)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ranking.';
                }
                field("Check Printjob Exists Whs.Rec."; "Check Printjob Exists Whs.Rec.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies wether the existance of a printjob is checked if a warehouse receipt ist posted.';
                }
                field("Check Printjob Exists Whs.Shp."; "Check Printjob Exists Whs.Shp.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies wether the existance of a printjob is checked if a warehouse shipment ist posted.';
                }
                field("Advice Default Target Location"; "Advice Default Target Location")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the default Target Location for advices.';
                }
                field("Advice Location"; "Advice Location")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Advice Location.';
                    Editable = false;
                }
                field("Advice Location QM"; "Advice Location QM")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Advice Location for Quality Management".';
                }
                field("Global Dimension 1 Code"; "Global Dimension 1 Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Global Dimension 1 Code.';
                }
                field("Global Dimension 2 Code"; "Global Dimension 2 Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Global Dimension 2 Code.';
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
            }

            group(EDI)
            {
                Caption = 'EDI';
                field("No. of GLN"; "No. of GLN")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Number of attached GLN.';
                }
            }

            group("BE.Logistik")
            {
                Caption = 'BE.Logistik';
                field("Purchase Return Bin Code"; "Purchase Return Bin Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the "Purchase Return Bin Code".';
                }
                field("Sales Return Bin Code"; "Sales Return Bin Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the "Sales Return Bin Code".';
                }
                field("Avail. Loc. Group Purchase"; "Avail. Loc. Group Purchase")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Group that is used to calculate the inventory.';
                }
                field("Avail. Loc. Group Sales"; "Avail. Loc. Group Sales")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Group that is used to calculate the inventory.';
                }
                field("Avail. Loc. Group Inventory"; "Avail. Loc. Group Inventory")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Group that is used to calculate the inventory.';
                }
                field("Avail. Loc. Group Sales Order"; "Avail. Loc. Group Sales Order")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Group that is used to calculate the inventory.';
                }
                field("Avail. Inventory Zone Group"; "Avail. Inventory Zone Group")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Group that is used to calculate the inventory.';
                }
                field("Avail. Loc. Group Ass. Model"; "Avail. Loc. Group Ass. Model")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Group that is used to calculate the inventory.';
                }
                field("Avail. Loc. Group Ass. Ingred."; "Avail. Loc. Group Ass. Ingred.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Group that is used to calculate the inventory.';
                }
                field("Avail. Loc. Group Prod.Model"; "Avail. Loc. Group Prod.Model")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Group that is used to calculate the inventory.';
                }
                field("Avail. Loc. Group Prod.Ingred."; "Avail. Loc. Group Prod.Ingred.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Group that is used to calculate the inventory.';
                }
                field("Allocation Zone Group"; "Allocation Zone Group")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Allocation Zone Group.';
                }
                group("2 Step Picking")
                {
                    Caption = '2 Step Picking';
                    field("2 Step Multip. allowed"; "2 Step Multip. allowed")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies if 2-Step-Multipicking is allowed.';
                    }
                    field("2 St. Multip. S. O. max. Lines"; "2 St. Multip. S. O. max. Lines")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the maximum number of sales order lines.';
                        Editable = "2 Step Multip. allowed";
                    }
                    field("2 St. Multip. S. O. max. Qty"; "2 St. Multip. S. O. max. Qty")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the maximum quantity in a sales order.';
                        Editable = "2 Step Multip. allowed";
                    }
                    field("2 St. Multip. S. O. max. SKU Q"; "2 St. Multip. S. O. max. SKU Q")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the maximum number of SKUs in a sales order.';
                        Editable = "2 Step Multip. allowed";
                    }
                    field("2 St. Multip. max. No. of S. O"; "2 St. Multip. max. No. of S. O")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the maximum number of sales orders.';
                        Editable = "2 Step Multip. allowed";
                    }
                    field("2 St. Multip. Pick from Zone"; "2 St. Multip. Pick from Zone")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies zone code where the items are picked from.';
                    }
                }
            }

            group(Innercompany)
            {
                Caption = 'Innercompany';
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
    }

    actions
    {
        addlast("&Location")
        {
            action("Sales Areas")
            {
                ApplicationArea = All;
                Caption = 'Sales Areas';
                Tooltip = 'Sales Areas';
                Image = Zones;
                Promoted = true;
                PromotedCategory = Process;
                RunObject = Page "Sales Area";
                RunPageLink = "Location Code" = FIELD(Code);
                RunPageView = SORTING("Location Code", "Area Code", "Start Date", Type, Code);
            }
            action("&Opening Times")
            {
                ApplicationArea = All;
                Caption = '&Opening Times';
                Tooltip = '&Opening Times';
                Image = Timeline;
                RunObject = Page "Opening Times";
                RunPageLink = "Location Code" = FIELD(Code);
                RunPageView = SORTING("Location Code", "Start Date", Weekday);
            }
            action(Replenishment)
            {
                ApplicationArea = All;
                Caption = 'Replenishment';
                Tooltip = 'Replenishment';
                Description = 'FN NOS';
                Image = Timeline;
                Promoted = true;
                PromotedCategory = Process;
                RunObject = Page "Replenishment Locations";
                RunPageLink = "Location Code" = FIELD(Code);
            }
            action("Shop Classes")
            {
                ApplicationArea = All;
                Caption = 'Shop Classes';
                Tooltip = 'Shop Classes';
                Enabled = Shop;
                Image = BOMLevel;
                Promoted = true;
                PromotedCategory = Process;
                RunObject = Page "Shop Classes Assigned";
                RunPageLink = "Location Code" = FIELD(Code);
            }
            action("Actions")
            {
                ApplicationArea = All;
                Caption = 'Actions';
                Tooltip = 'Actions';
                Image = Campaign;
                Promoted = true;
                PromotedCategory = Process;
                RunObject = Page "Branch Retail Actions";
                RunPageLink = "Location Code" = FIELD(Code);
            }
        }
    }
}
