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
            field("BET FN Description"; Rec."BET FN Description")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Description.';
            }
        }

        addlast(General)
        {
            field("BET FN Attached To Company"; Rec."BET FN Attached To Company")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Company where the location is attached to.';
            }
            field("BET FN No Check Unit Cost Nec"; Rec."BET FN No Check Unit Cost Nec")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies if a check of the Unit Cost is not necessary, e.g. if you want to post a positive adjustment without unit costs.';
                Style = Strong;
                StyleExpr = true;
            }
            field("BET FN Loc Gr Fltr Ut Cst Calc"; Rec."BET FN Loc Gr Fltr Ut Cst Calc")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies "Loc.Group Filter Unit Cost Calculate".';
            }
            field("BET FN Posting Not Allowed"; Rec."BET FN Posting Not Allowed")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies if Posting is not allowed.';
                Style = Strong;
                StyleExpr = true;
            }
            field("BET FN Prepay. per Whse. Shpt."; Rec."BET FN Prepay. per Whse. Shpt.")
            {
                ToolTip = 'Specifies the value of the BET FN Prepayment per Whse. Shpt. field.';
                ApplicationArea = All;
            }
        }

        addafter(City)
        {
            field("BET FN County"; Rec.County)
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the County.';
                Importance = Additional;
            }
        }

        addafter("Country/Region Code")
        {
            field("BET FN Area"; Rec."BET FN Area")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Area.';
            }
            field("BET FN Area Name"; Rec."BET FN Area Name")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Area Name.';
            }
        }

        addfirst(Warehouse)
        {
            field("BET FN Shipping Agent Code"; Rec."BET FN Shipping Agent Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Shipping Agent Code.';
            }
            field("BET FN Shipping Agt Serv Code"; Rec."BET FN Shipping Agt Serv Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Shipping Agent Service Code.';
            }
        }

        addafter("Bin Policies")
        {
            group("BET FN BeFashion")
            {
                Caption = 'BE-terna Fashion';
                field("BET FN Type"; Rec."BET FN Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Type.';
                }
                field("BET FN Sequence"; Rec."BET FN Sequence")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sequence.';
                }
                #region [store-manager]
                field("BET FN Store Manager Sequence"; Rec."BET FN Store Manager Sequence")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Store Manager Sequence.';
                }
                #endregion [store-manager]
                field("BET FN Active"; Rec."BET FN Active")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the location is active.';
                    Importance = Promoted;
                }
                field("BET FN Main Warehouse"; Rec."BET FN Main Warehouse")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the Location is a Main Warehouse.';
                    Importance = Promoted;
                }
                field("BET FN Shop"; Rec."BET FN Shop")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the Location is a Shop.';
                    Importance = Promoted;
                }
                field("BET FN Direct Shipment"; Rec."BET FN Direct Shipment")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if Direct Shipment is used.';
                }
                field("BET FN Location Price Group"; Rec."BET FN Location Price Group")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Price Group.';
                }
                field("BET FN Deliver With IN Transt"; Rec."BET FN Deliver With IN Transt")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if "Deliver with In-Transit" is used.';
                }
                field("BET FN Replenishment From Loc"; Rec."BET FN Replenishment From Loc")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Code where this location is replenished from.';
                }
                field("BET FN Sequence For Distrn"; Rec."BET FN Sequence For Distrn")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sequence for distribution.';
                }
                field("BET FN Ranking Base"; Rec."BET FN Ranking Base")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ranking Base.';
                    Visible = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#19270 Pending removal - field will be removed in future updates';
                    ObsoleteTag = '20.4';
                }
                field("BET FN Ranking"; Rec."BET FN Ranking")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ranking.';
                }
                field("BET FN Chk PJ Exist Whse Rcpt"; Rec."BET FN Chk PJ Exist Whse Rcpt")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies wether the existance of a printjob is checked if a warehouse receipt ist posted.';
                }
                field("BET FN Chk PJ Exist Whse Shpt"; Rec."BET FN Chk PJ Exist Whse Shpt")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies wether the existance of a printjob is checked if a warehouse shipment ist posted.';
                }
                field("BET FN Advice Def Target Loc"; Rec."BET FN Advice Def Target Loc")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the default Target Location for advices.';
                }
                field("BET FN Advice Location"; Rec."BET FN Advice Location")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Advice Location.';
                    Editable = false;
                }
                field("BET FN Advice Location QM"; Rec."BET FN Advice Location QM")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Advice Location for Quality Management".';
                }
                field("BET FN Global Dim 1 Code"; Rec."BET FN Global Dim 1 Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Global Dimension 1 Code.';
                }
                field("BET FN Global Dim 2 Code"; Rec."BET FN Global Dim 2 Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Global Dimension 2 Code.';
                }
                field("BET FN Allow SalesInv ItemShpt"; Rec."BET FN Allow SalesInv ItemShpt")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if Sales Invoices with Item Shipping are allowed.';
                }
                field("BET FN Allow SalesCrM ItemShpt"; Rec."BET FN Allow SalesCrM ItemShpt")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if Sales Credit Memos with Item Shipping are allowed';
                }
                field("BET FN Allow PurchInv ItemShpt"; Rec."BET FN Allow PurchInv ItemShpt")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if Purchase Invoices with Item Shipping are allowed';
                }
                field("BET FN Allow PurchCrM ItemShpt"; Rec."BET FN Allow PurchCrM ItemShpt")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if Purchase Credit Memos with Item Shipping are allowed';
                }
            }

            group("BET FN EDI")
            {
                Caption = 'EDI';
                field("BET FN No Of GLN"; Rec."BET FN No Of GLN")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Number of attached GLN.';
                }
            }

            group("BET FN BE.Logistik")
            {
                Caption = 'Logistics';
                field("BET FN Purchase Ret Bin Code"; Rec."BET FN Purchase Ret Bin Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the "Purchase Return Bin Code".';
                }
                field("BET FN Sales Return Bin Code"; Rec."BET FN Sales Return Bin Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the "Sales Return Bin Code".';
                }
                field("BET FN Available Loc Gr Purch"; Rec."BET FN Available Loc Gr Purch")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Group that is used to calculate the inventory.';
                }
                field("BET FN Available Loc Gr Sales"; Rec."BET FN Available Loc Gr Sales")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Group that is used to calculate the inventory.';
                }
                field("BET FN Available Loc Gr Invt"; Rec."BET FN Available Loc Gr Invt")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Group that is used to calculate the inventory.';
                }
                field("BET FN Avail Loc Gr Sales Ord"; Rec."BET FN Avail Loc Gr Sales Ord")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Group that is used to calculate the inventory.';
                }
                field("BET FN Available Invt Zn Gr"; Rec."BET FN Available Invt Zn Gr")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Group that is used to calculate the inventory.';
                }
                field("BET FN Available Loc Gr Mdl"; Rec."BET FN Available Loc Gr Mdl")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Group that is used to calculate the inventory.';
                }
                field("BET FN Avail Loc Gr Ingred"; Rec."BET FN Avail Loc Gr Ingred")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Group that is used to calculate the inventory.';
                }
                field("BET FN Avail Loc Gr Prod Model"; Rec."BET FN Avail Loc Gr Prod Model")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Group that is used to calculate the inventory.';
                }
                field("BET FN Avail LocGr Prod Ingred"; Rec."BET FN Avail LocGr Prod Ingred")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Group that is used to calculate the inventory.';
                }
                field("BET FN Allocation Zone Group"; Rec."BET FN Allocation Zone Group")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Allocation Zone Group.';
                }
                group("BET FN 2 Step Picking")
                {
                    Caption = '2 Step Picking';
                    Visible = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#19865 Pending removal - group will be removed in future updates';
                    ObsoleteTag = '20.4';
                    field("BET FN 2MP Allowed"; Rec."BET FN 2MP Allowed")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies if 2-Step-Multipicking is allowed.';
                        Visible = false;
                        ObsoleteState = Pending;
                        ObsoleteReason = '#19865 Pending removal - field will be removed in future updates';
                        ObsoleteTag = '20.4';
                    }
                    field("BET FN 2MP Sales Ord Max Lns"; Rec."BET FN 2MP Sales Ord Max Lns")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the maximum number of sales order lines.';
                        Editable = Rec."BET FN 2MP Allowed";
                        Visible = false;
                        ObsoleteState = Pending;
                        ObsoleteReason = '#19865 Pending removal - field will be removed in future updates';
                        ObsoleteTag = '20.4';
                    }
                    field("BET FN 2MP Sales Ord Max Qty"; Rec."BET FN 2MP Sales Ord Max Qty")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the maximum quantity in a sales order.';
                        Editable = Rec."BET FN 2MP Allowed";
                        Visible = false;
                        ObsoleteState = Pending;
                        ObsoleteReason = '#19865 Pending removal - field will be removed in future updates';
                        ObsoleteTag = '20.4';
                    }
                    field("BET FN 2MP Sales Ord Max SKU"; Rec."BET FN 2MP Sales Ord Max SKU")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the maximum number of SKUs in a sales order.';
                        Editable = Rec."BET FN 2MP Allowed";
                        Visible = false;
                        ObsoleteState = Pending;
                        ObsoleteReason = '#19865 Pending removal - field will be removed in future updates';
                        ObsoleteTag = '20.4';
                    }
                    field("BET FN 2MP Max No Of Sales Ord"; Rec."BET FN 2MP Max No Of Sales Ord")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the maximum number of sales orders.';
                        Editable = Rec."BET FN 2MP Allowed";
                        Visible = false;
                        ObsoleteState = Pending;
                        ObsoleteReason = '#19865 Pending removal - field will be removed in future updates';
                        ObsoleteTag = '20.4';
                    }
                    field("BET FN 2MP Pick From Zone"; Rec."BET FN 2MP Pick From Zone")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies zone code where the items are picked from.';
                        Visible = false;
                        ObsoleteState = Pending;
                        ObsoleteReason = '#19865 Pending removal - field will be removed in future updates';
                        ObsoleteTag = '20.4';
                    }
                }
            }
            group("BET FN Innercompany")
            {
                Caption = 'Innercompany';
                field("BET FN Trans With Inv Cr Memo"; Rec."BET FN Trans With Inv Cr Memo")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if innercompany transfers are realized via invoices and credit memos instead of transfer orders.';
                }
                field("BET FN Buying From Vendor No"; Rec."BET FN Buying From Vendor No")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Buy-from Vendor No.';
                }
                field("BET FN Sell To Customer No"; Rec."BET FN Sell To Customer No")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sell-to Customer No.';
                }
            }
            #region [location-attributes]
            group("BET FN Location Attribute")
            {
                Caption = 'Location Attribute';
                field("BET FN Location Category Code"; Rec."BET FN Location Category Code")
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies the category that the Location belongs to. Location categories also contain any assigned Location attributes.';

                    trigger OnValidate()
                    begin
                        CurrPage."BET FN Location Attr Factbox".Page.LoadLocationAttributesData(Rec.Code);
                    end;
                }
            }
            #endregion [location-attributes]
        }
        #region [location-attributes]
        addlast(factboxes)
        {
            part("BET FN Location Attr Factbox"; "BET FN Location Attr Factbox")
            {
                ApplicationArea = Basic, Suite;

            }
        }
        #endregion [location-attributes]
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
                RunObject = Page "BET FN Sales Area";
                RunPageLink = "Location Code" = FIELD(Code);
                RunPageView = SORTING("Location Code", "Area Code", "Start Date", Type, Code);
            }
            action("BET FN &Opening Times")
            {
                ApplicationArea = All;
                Caption = 'Opening Times';
                ToolTip = 'Opening Times';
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
                RunObject = Page "BET FN Shop Class Assgd";
                RunPageLink = "Location Code" = FIELD(Code);
            }
            action("BET FN Actions")
            {
                ApplicationArea = All;
                Caption = 'Actions';
                Tooltip = 'Actions';
                Image = Campaign;
                RunObject = Page "BET FN Branch Retail Actions";
                RunPageLink = "Location Code" = FIELD(Code);
            }
            #region [location-attributes]
            action("BET FN Attributes")
            {
                AccessByPermission = TableData "BET FN Location Attribute" = R;
                ApplicationArea = Basic, Suite;
                Caption = 'Attributes';
                Image = Category;
                ToolTip = 'View or edit the location''s attributes that help to describe the location.';

                trigger OnAction()
                begin
                    Page.RunModal(Page::"Item Attribute Value Editor", Rec);
                    CurrPage.SaveRecord();
                    CurrPage."BET FN Location Attr Factbox".Page.LoadLocationAttributesData(Rec.Code);
                end;
            }
            action("BET FN Location Attribute Categories")
            {
                AccessByPermission = TableData "BET FN Location Attr Category" = R;
                ApplicationArea = Suite;
                Caption = 'Attribute Categories';
                Image = Category;
                Scope = Repeater;
                ToolTip = 'View or edit the location''s attribute categories.';

                RunObject = Page "BET FN Loc Attr Category Card";
                RunPageLink = Code = Field("BET FN Location Category Code");
            }
            #endregion [location-attributes]
        }
        addlast(Category_Process)
        {
            actionref("BET FN Sales Areas_Promoted"; "BET FN Sales Areas")
            {
            }
            actionref("BET FN Replenishment_Promoted"; "BET FN Replenishment")
            {
            }
            actionref("BET FN Shop Classification_Promoted"; "BET FN Shop Classification")
            {
            }
            actionref("BET FN Actions_Promoted"; "BET FN Actions")
            {
            }
        }
        addlast(Category_Category4)
        {
            actionref("BET FN Attributes_Promoted"; "BET FN Attributes")
            {
            }
        }
    }
    #region [location-attributes]
    trigger OnAfterGetCurrRecord()
    begin
        CurrPage."BET FN Location Attr Factbox".Page.LoadLocationAttributesData(Rec.Code);
    end;
    #endregion [location-attributes]
}
