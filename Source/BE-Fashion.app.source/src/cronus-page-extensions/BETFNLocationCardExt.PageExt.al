/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407716 "BET FN Location Card Ext" extends "Location Card"
{
    layout
    {
        addafter(Code)
        {
            field(Description; Rec."BET FN Description")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Description.';
            }
        }

        addlast(General)
        {
            field("Attached to Company"; Rec."BET FN Attached To Company")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Company where the location is attached to.';
            }
            field("No Check Unit Cost necessary"; Rec."BET FN No Check Unit Cost Nec")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies if a check of the Unit Cost is not necessary, e.g. if you want to post a positive adjustment without unit costs.';
                Style = Strong;
                StyleExpr = TRUE;
            }
            field("Loc.Group Filter UnitCost Calc"; Rec."BET FN Loc Gr Fltr Ut Cst Calc")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies "Loc.Group Filter Unit Cost Calculate".';
            }
            field("Posting not allowed"; Rec."BET FN Posting Not Allowed")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies if Posting is not allowed.';
                Style = Strong;
                StyleExpr = TRUE;
            }
        }

        addafter(City)
        {
            field(County; Rec.County)
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the County.';
                Importance = Additional;
            }
        }

        addafter("Country/Region Code")
        {
            field("Area"; Rec."BET FN Area")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Area.';
            }
            field("Area Name"; Rec."BET FN Area Name")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Area Name.';
            }
        }

        addfirst(Warehouse)
        {
            field("Shipping Agent Code"; Rec."BET FN Shipping Agent Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Shipping Agent Code.';
            }
            field("Shipping Agent Service Code"; Rec."BET FN Shipping Agt Serv Code")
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
                field(Type; Rec."BET FN Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Type.';
                }
                field(Sequence; Rec."BET FN Sequence")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sequence.';
                }
                field(Active; Rec."BET FN Active")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the location is active.';
                    Importance = Promoted;
                }
                field("Main Warehouse"; Rec."BET FN Main Warehouse")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the Location is a Main Warehouse.';
                    Importance = Promoted;
                }
                field(Shop; Rec."BET FN Shop")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the Location is a Shop.';
                    Importance = Promoted;
                }
                field("Direct Shipment"; Rec."BET FN Direct Shipment")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if Direct Shipment is used.';
                }
                field("Location Price Group"; Rec."BET FN Location Price Group")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Price Group.';
                }
                field("Deliver with In-Transit"; Rec."BET FN Deliver With IN Transt")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if "Deliver with In-Transit" is used.';
                }
                field("Replenishment from Location"; Rec."BET FN Replenishment From Loc")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Code where this location is replenished from.';
                }
                field("Sequence for distribution"; Rec."BET FN Sequence For Distrn")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sequence for distribution.';
                }
                field("Ranking Base"; Rec."BET FN Ranking Base")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ranking Base.';
                }
                field(Ranking; Rec."BET FN Ranking")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ranking.';
                }
                field("Check Printjob Exists Whs.Rec."; Rec."BET FN Chk PJ Exist Whse Rcpt")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies wether the existance of a printjob is checked if a warehouse receipt ist posted.';
                }
                field("Check Printjob Exists Whs.Shp."; Rec."BET FN Chk PJ Exist Whse Shpt")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies wether the existance of a printjob is checked if a warehouse shipment ist posted.';
                }
                field("Advice Default Target Location"; Rec."BET FN Advice Def Target Loc")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the default Target Location for advices.';
                }
                field("Advice Location"; Rec."BET FN Advice Location")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Advice Location.';
                    Editable = false;
                }
                field("Advice Location QM"; Rec."BET FN Advice Location QM")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Advice Location for Quality Management".';
                }
                field("Global Dimension 1 Code"; Rec."BET FN Global Dim 1 Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Global Dimension 1 Code.';
                }
                field("Global Dimension 2 Code"; Rec."BET FN Global Dim 2 Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Global Dimension 2 Code.';
                }
                field("Allow Sales Inv. with ItemShip"; Rec."BET FN Allow SalesInv ItemShpt")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if Sales Invoices with Item Shipping are allowed.';
                }
                field("Allow Sales CrM. with ItemShip"; Rec."BET FN Allow SalesCrM ItemShpt")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if Sales Credit Memos with Item Shipping are allowed';
                }
                field("Allow Purch Inv. with ItemShip"; Rec."BET FN Allow PurchInv ItemShpt")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if Purchase Invoices with Item Shipping are allowed';
                }
                field("Allow Purch CrM. with ItemShip"; Rec."BET FN Allow PurchCrM ItemShpt")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if Purchase Credit Memos with Item Shipping are allowed';
                }
            }

            group(EDI)
            {
                Caption = 'EDI';
                field("No. of GLN"; Rec."BET FN No Of GLN")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Number of attached GLN.';
                }
            }

            group("BE.Logistik")
            {
                Caption = 'BE.Logistik';
                field("Purchase Return Bin Code"; Rec."BET FN Purchase Ret Bin Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the "Purchase Return Bin Code".';
                }
                field("Sales Return Bin Code"; Rec."BET FN Sales Return Bin Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the "Sales Return Bin Code".';
                }
                field("Avail. Loc. Group Purchase"; Rec."BET FN Available Loc Gr Purch")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Group that is used to calculate the inventory.';
                }
                field("Avail. Loc. Group Sales"; Rec."BET FN Available Loc Gr Sales")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Group that is used to calculate the inventory.';
                }
                field("Avail. Loc. Group Inventory"; Rec."BET FN Available Loc Gr Invt")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Group that is used to calculate the inventory.';
                }
                field("Avail. Loc. Group Sales Order"; Rec."BET FN Avail Loc Gr Sales Ord")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Group that is used to calculate the inventory.';
                }
                field("Avail. Inventory Zone Group"; Rec."BET FN Available Invt Zn Gr")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Group that is used to calculate the inventory.';
                }
                field("Avail. Loc. Group Ass. Model"; Rec."BET FN Available Loc Gr Mdl")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Group that is used to calculate the inventory.';
                }
                field("Avail. Loc. Group Ass. Ingred."; Rec."BET FN Avail Loc Gr Ingred")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Group that is used to calculate the inventory.';
                }
                field("Avail. Loc. Group Prod.Model"; Rec."BET FN Avail Loc Gr Prod Model")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Group that is used to calculate the inventory.';
                }
                field("Avail. Loc. Group Prod.Ingred."; Rec."BET FN Avail LocGr Prod Ingred")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Group that is used to calculate the inventory.';
                }
                field("Allocation Zone Group"; Rec."BET FN Allocation Zone Group")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Allocation Zone Group.';
                }
                group("2 Step Picking")
                {
                    Caption = '2 Step Picking';
                    field("2 Step Multip. allowed"; Rec."BET FN 2MP Allowed")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies if 2-Step-Multipicking is allowed.';
                    }
                    field("2 St. Multip. S. O. max. Lines"; Rec."BET FN 2MP Sales Ord Max Lns")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the maximum number of sales order lines.';
                        Editable = Rec."BET FN 2MP Allowed";
                    }
                    field("2 St. Multip. S. O. max. Qty"; Rec."BET FN 2MP Sales Ord Max Qty")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the maximum quantity in a sales order.';
                        Editable = Rec."BET FN 2MP Allowed";
                    }
                    field("2 St. Multip. S. O. max. SKU Q"; Rec."BET FN 2MP Sales Ord Max SKU")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the maximum number of SKUs in a sales order.';
                        Editable = Rec."BET FN 2MP Allowed";
                    }
                    field("2 St. Multip. max. No. of S. O"; Rec."BET FN 2MP Max No Of Sales Ord")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the maximum number of sales orders.';
                        Editable = Rec."BET FN 2MP Allowed";
                    }
                    field("2 St. Multip. Pick from Zone"; Rec."BET FN 2MP Pick From Zone")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies zone code where the items are picked from.';
                    }
                }
            }

            group(Innercompany)
            {
                Caption = 'Innercompany';
                field("Transfer with Invoice/Cr. Memo"; Rec."BET FN Trans With Inv Cr Memo")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if innercompany transfers are realized via invoices and credit memos instead of transfer orders.';
                }
                field("Buy-from Vendor No."; Rec."BET FN Buying From Vendor No")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Buy-from Vendor No.';
                }
                field("Sell-to Customer No."; Rec."BET FN Sell To Customer No")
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
            action("BET FN Sales Areas")
            {
                ApplicationArea = All;
                Caption = 'Sales Areas';
                Tooltip = 'Sales Areas';
                Image = Zones;
                Promoted = true;
                PromotedCategory = Process;
                RunObject = Page "BET FN Sales Area";
                RunPageLink = "Location Code" = FIELD(Code);
                RunPageView = SORTING("Location Code", "Area Code", "Start Date", Type, Code);
            }
            action("BET FN &Opening Times")
            {
                ApplicationArea = All;
                Caption = '&Opening Times';
                Tooltip = '&Opening Times';
                Image = Timeline;
                RunObject = Page "BET FN Opening Times";
                RunPageLink = "Location Code" = FIELD(Code);
                RunPageView = SORTING("Location Code", "Start Date", Weekday);
            }
            action("BET FN Replenishment")
            {
                ApplicationArea = All;
                Caption = 'Replenishment';
                Tooltip = 'Replenishment';
                Description = 'FN NOS';
                Image = Timeline;
                Promoted = true;
                PromotedCategory = Process;
                RunObject = Page "BET FN Replenishment Locations";
                RunPageLink = "Location Code" = FIELD(Code);
            }
            action("BET FN Shop Classification")
            {
                ApplicationArea = All;
                Caption = 'Shop Classes';
                Tooltip = 'Shop Classes';
                Enabled = Rec."BET FN Shop";
                Image = BOMLevel;
                Promoted = true;
                PromotedCategory = Process;
                RunObject = Page "BET FN Shop Class Assgd";
                RunPageLink = "Location Code" = FIELD(Code);
            }
            action("BET FN Actions")
            {
                ApplicationArea = All;
                Caption = 'Actions';
                Tooltip = 'Actions';
                Image = Campaign;
                Promoted = true;
                PromotedCategory = Process;
                RunObject = Page "BET FN Branch Retail Actions";
                RunPageLink = "Location Code" = FIELD(Code);
            }
        }
    }
}
