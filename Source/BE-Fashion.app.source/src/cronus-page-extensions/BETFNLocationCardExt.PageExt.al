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
                ToolTip = 'Specifies the Description.';
            }
        }

        addlast(General)
        {
            field("BET FN Attached To Company"; Rec."BET FN Attached To Company")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Company where the location is attached to.';
            }
            field("BET FN No Check Unit Cost Nec"; Rec."BET FN No Check Unit Cost Nec")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies if a check of the Unit Cost is not necessary, e.g. if you want to post a positive adjustment without unit costs.';
                Style = Strong;
                StyleExpr = true;
            }
            field("BET FN Loc Gr Fltr Ut Cst Calc"; Rec."BET FN Loc Gr Fltr Ut Cst Calc")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies "Loc.Group Filter Unit Cost Calculate".';
            }
            field("BET FN Posting Not Allowed"; Rec."BET FN Posting Not Allowed")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies if Posting is not allowed.';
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
                ToolTip = 'Specifies the County.';
                Importance = Additional;
            }
        }

        addafter("Country/Region Code")
        {
            field("BET FN Area"; Rec."BET FN Area")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Area.';
            }
            field("BET FN Area Name"; Rec."BET FN Area Name")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Area Name.';
            }
        }

        addfirst(Warehouse)
        {
            field("BET FN Shipping Agent Code"; Rec."BET FN Shipping Agent Code")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Shipping Agent Code.';
            }
            field("BET FN Shipping Agt Serv Code"; Rec."BET FN Shipping Agt Serv Code")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Shipping Agent Service Code.';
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
                    ToolTip = 'Specifies the Type.';
                }
                field("BET FN Sequence"; Rec."BET FN Sequence")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Sequence.';
                }
                #region [store-manager]
                field("BET FN Store Manager Sequence"; Rec."BET FN Store Manager Sequence")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Store Manager Sequence.';
                }
                #endregion [store-manager]
                field("BET FN Active"; Rec."BET FN Active")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if the location is active.';
                    Importance = Promoted;
                }
                field("BET FN Main Warehouse"; Rec."BET FN Main Warehouse")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if the Location is a Main Warehouse.';
                    Importance = Promoted;
                }
                field("BET FN Shop"; Rec."BET FN Shop")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if the Location is a Shop.';
                    Importance = Promoted;
                }
                field("BET FN Direct Shipment"; Rec."BET FN Direct Shipment")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if Direct Shipment is used.';
                }
                #region [shadow-stock]
                field("BET FN Shadow Location"; Rec."BET FN Shadow Location")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Shadow Location.';
                }
                #endregion [shadow-stock]
                field("BET FN Location Price Group"; Rec."BET FN Location Price Group")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Location Price Group.';
                }
                field("BET FN Deliver With IN Transt"; Rec."BET FN Deliver With IN Transt")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if "Deliver with In-Transit" is used.';
                }
                field("BET FN Replenishment From Loc"; Rec."BET FN Replenishment From Loc")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Location Code where this location is replenished from.';
                }
                field("BET FN Sequence For Distrn"; Rec."BET FN Sequence For Distrn")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Sequence for distribution.';
                }
                field("BET FN Ranking"; Rec."BET FN Ranking")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Ranking.';
                }
                field("BET FN Chk PJ Exist Whse Rcpt"; Rec."BET FN Chk PJ Exist Whse Rcpt")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies wether the existance of a printjob is checked if a warehouse receipt ist posted.';
                }
                field("BET FN Chk PJ Exist Whse Shpt"; Rec."BET FN Chk PJ Exist Whse Shpt")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies wether the existance of a printjob is checked if a warehouse shipment ist posted.';
                }
                field("BET FN Advice Def Target Loc"; Rec."BET FN Advice Def Target Loc")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the default Target Location for advices.';
                }
                field("BET FN Advice Location"; Rec."BET FN Advice Location")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Advice Location.';
                    Editable = false;
                }
                field("BET FN Advice Location QM"; Rec."BET FN Advice Location QM")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Advice Location for Quality Management".';
                }
                field("BET FN Global Dim 1 Code"; Rec."BET FN Global Dim 1 Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Global Dimension 1 Code.';
                }
                field("BET FN Global Dim 2 Code"; Rec."BET FN Global Dim 2 Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Global Dimension 2 Code.';
                }
                field("BET FN Allow SalesInv ItemShpt"; Rec."BET FN Allow SalesInv ItemShpt")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if Sales Invoices with Item Shipping are allowed.';
                }
                field("BET FN Allow SalesCrM ItemShpt"; Rec."BET FN Allow SalesCrM ItemShpt")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if Sales Credit Memos with Item Shipping are allowed';
                }
                field("BET FN Allow PurchInv ItemShpt"; Rec."BET FN Allow PurchInv ItemShpt")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if Purchase Invoices with Item Shipping are allowed';
                }
                field("BET FN Allow PurchCrM ItemShpt"; Rec."BET FN Allow PurchCrM ItemShpt")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if Purchase Credit Memos with Item Shipping are allowed';
                }
                field("BET FN IC Drop Shipping"; Rec."BET FN IC Drop Shipping")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies that intercompany drop shipment is used with this location.';
                }
            }

            group("BET FN EDI")
            {
                Caption = 'EDI';
                field("BET FN No Of GLN"; Rec."BET FN No Of GLN")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Number of attached GLN.';
                }
            }

            group("BET FN BE.Logistik")
            {
                Caption = 'Logistics';
                field("BET FN Purchase Ret Bin Code"; Rec."BET FN Purchase Ret Bin Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the "Purchase Return Bin Code".';
                }
                field("BET FN Sales Return Bin Code"; Rec."BET FN Sales Return Bin Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the "Sales Return Bin Code".';
                }
                field("BET FN Available Loc Gr Purch"; Rec."BET FN Available Loc Gr Purch")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Location Group that is used to calculate the purchase quantities.';
                }
                field("BET FN Available Loc Gr Sales"; Rec."BET FN Available Loc Gr Sales")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Location Group that is used to calculate the sales quantities.';
                }
                field("BET FN Available Loc Gr Invt"; Rec."BET FN Available Loc Gr Invt")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Location Group that is used to calculate the inventory.';
                }
                field("BET FN Avail Loc Gr Sales Ord"; Rec."BET FN Avail Loc Gr Sales Ord")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Location Group that is used to calculate the sales order quantities.';
                }
                field("BET FN Available Invt Zn Gr"; Rec."BET FN Available Invt Zn Gr")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Zone Group that is used to calculate the inventory.';
                }
                field("BET FN Available Loc Gr Mdl"; Rec."BET FN Available Loc Gr Mdl")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Location Group that is used to calculate the assembly output.';
                }
                field("BET FN Avail Loc Gr Ingred"; Rec."BET FN Avail Loc Gr Ingred")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Location Group that is used to calculate the assembly input.';
                }
                field("BET FN Avail Loc Gr Prod Model"; Rec."BET FN Avail Loc Gr Prod Model")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Location Group that is used to calculate the production output.';
                }
                field("BET FN Avail LocGr Prod Ingred"; Rec."BET FN Avail LocGr Prod Ingred")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Location Group that is used to calculate the production input.';
                }
                field("BET FN Allocation Zone Group"; Rec."BET FN Allocation Zone Group")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Zone Group to allocate from.';
                }
            }
            group("BET FN Innercompany")
            {
                Caption = 'Innercompany';
                field("BET FN Trans With Inv Cr Memo"; Rec."BET FN Trans With Inv Cr Memo")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if innercompany transfers are realized via invoices and credit memos instead of transfer orders.';
                }
                field("BET FN Buying From Vendor No"; Rec."BET FN Buying From Vendor No")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Buy-from Vendor No.';
                }
                field("BET FN Sell To Customer No"; Rec."BET FN Sell To Customer No")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Sell-to Customer No.';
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
                ToolTip = 'Sales Areas';
                Image = Zones;
                RunObject = page "BET FN Sales Area";
                RunPageLink = "Location Code" = field(Code);
                RunPageView = sorting("Location Code", "Area Code", "Start Date", Type, Code);
            }
            action("BET FN &Opening Times")
            {
                ApplicationArea = All;
                Caption = 'Opening Times';
                ToolTip = 'Opening Times';
                Image = Timeline;
                RunObject = page "BET FN Opening Times";
                RunPageLink = "Location Code" = field(Code);
                RunPageView = sorting("Location Code", "Start Date", Weekday);
            }
            action("BET FN Replenishment")
            {
                ApplicationArea = All;
                Caption = 'Replenishment';
                ToolTip = 'Replenishment';
                Description = 'FN NOS';
                Image = Timeline;
                RunObject = page "BET FN Replenishment Locations";
                RunPageLink = "Location Code" = field(Code);
            }
            action("BET FN Shop Classification")
            {
                ApplicationArea = All;
                Caption = 'Shop Classes';
                ToolTip = 'Shop Classes';
                Enabled = Rec."BET FN Shop";
                Image = BOMLevel;
                RunObject = page "BET FN Shop Class Assgd";
                RunPageLink = "Location Code" = field(Code);
            }
            action("BET FN Actions")
            {
                ApplicationArea = All;
                Caption = 'Actions';
                ToolTip = 'Actions';
                Image = Campaign;
                RunObject = page "BET FN Branch Retail Actions";
                RunPageLink = "Location Code" = field(Code);
            }
            #region [location-attributes]
            action("BET FN Attributes")
            {
                AccessByPermission = tabledata "BET FN Location Attribute" = R;
                ApplicationArea = Basic, Suite;
                Caption = 'Attributes';
                Image = Category;
                ToolTip = 'View or edit the location''s attributes that help to describe the location.';

                trigger OnAction()
                begin
                    Page.RunModal(Page::"BET FN Loc Attr Value Editor", Rec);
                    CurrPage.SaveRecord();
                    CurrPage."BET FN Location Attr Factbox".Page.LoadLocationAttributesData(Rec.Code);
                end;
            }
            action("BET FN Location Attribute Categories")
            {
                AccessByPermission = tabledata "BET FN Location Attr Category" = R;
                ApplicationArea = Suite;
                Caption = 'Attribute Categories';
                Image = Category;
                Scope = Repeater;
                ToolTip = 'View or edit the location''s attribute categories.';

                RunObject = page "BET FN Loc Attr Category Card";
                RunPageLink = Code = field("BET FN Location Category Code");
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
