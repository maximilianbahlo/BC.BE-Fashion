/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407716 "BET FN Location Card Ext" extends "Location Card"
{
    layout
    {
        addafter(Name)
        {
            field("BET FN Description"; Rec."BET FN Description")
            {
                ApplicationArea = All;
            }
        }



        addafter(City)
        {
            field("BET FN County"; Rec.County)
            {
                ApplicationArea = All;
                Importance = Additional;
                Visible = false;
                ObsoleteState = Pending;
                ObsoleteReason = '#37876 Pending removal - Already exists in base application (will be removed in 30.4)';
                ObsoleteTag = '28.4';
            }
        }

        addafter("Country/Region Code")
        {
            field("BET FN Area"; Rec."BET FN Area")
            {
                ApplicationArea = All;
                Visible = false;
                ObsoleteState = Pending;
                ObsoleteReason = '#37876 Pending removal - Already exists in base application (will be removed in 30.4)';
                ObsoleteTag = '28.4';
            }
            field("BET FN Area Name"; Rec."BET FN Area Name")
            {
                ApplicationArea = All;
                Visible = false;
                ObsoleteState = Pending;
                ObsoleteReason = '#37876 Pending removal - Already exists in base application (will be removed in 30.4)';
                ObsoleteTag = '28.4';
            }
        }

        addafter("Bin Policies")
        {
            group("BET FN BeFashion")
            {
                Caption = 'BE-terna Fashion';

                group("BET FN General")
                {
                    Caption = 'General';

                    field("BET FN Attached To Company"; Rec."BET FN Attached To Company")
                    {
                        ApplicationArea = All;
                    }
                    field("BET FN Active"; Rec."BET FN Active")
                    {
                        ApplicationArea = All;
                    }
                    field("BET FN Posting Not Allowed"; Rec."BET FN Posting Not Allowed")
                    {
                        ApplicationArea = All;
                    }
                    field("BET FN Global Dim 1 Code"; Rec."BET FN Global Dim 1 Code")
                    {
                        ApplicationArea = All;
                        Importance = Additional;
                    }
                    field("BET FN Global Dim 2 Code"; Rec."BET FN Global Dim 2 Code")
                    {
                        ApplicationArea = All;
                        Importance = Additional;
                    }
                }

                group("BET FN Location Type")
                {
                    Caption = 'Location Type';

                    field("BET FN Type"; Rec."BET FN Type")
                    {
                        ApplicationArea = All;
                        Importance = Promoted;
                    }
                    field("BET FN Main Warehouse"; Rec."BET FN Main Warehouse")
                    {
                        ApplicationArea = All;
                    }
                    field("BET FN Advice Location"; Rec."BET FN Advice Location")
                    {
                        ApplicationArea = All;
                        Editable = false;
                    }
                    field("BET FN Advice Def Target Loc"; Rec."BET FN Advice Def Target Loc")
                    {
                        ApplicationArea = All;
                        Importance = Promoted;
                    }
                    field("BET FN Shop"; Rec."BET FN Shop")
                    {
                        ApplicationArea = All;
                    }
                    #region [shadow-stock]
                    field("BET FN Shadow Location"; Rec."BET FN Shadow Location")
                    {
                        ApplicationArea = All;
                    }
                    #endregion [shadow-stock]
                    field("BET FN Consignment Location"; Rec."BET FN Consignment Location")
                    {
                        ApplicationArea = All;
                    }
                }

                group("BET FN Pricing")
                {
                    Caption = 'Pricing';

                    field("BET FN No Check Unit Cost Nec"; Rec."BET FN No Check Unit Cost Nec")
                    {
                        ApplicationArea = All;
                    }
                    field("BET FN Loc Gr Fltr Ut Cst Calc"; Rec."BET FN Loc Gr Fltr Ut Cst Calc")
                    {
                        ApplicationArea = All;
                        Importance = Additional;
                    }
                    field("BET FN Location Price Group"; Rec."BET FN Location Price Group")
                    {
                        ApplicationArea = All;
                        Importance = Additional;
                    }
                }

                group("BET FN Allow Item Shipment")
                {
                    Caption = 'Allow Item Shipment';
                    field("BET FN Allow PurchInv ItemShpt"; Rec."BET FN Allow PurchInv ItemShpt")
                    {
                        ApplicationArea = All;
                        Caption = 'Purchase Invoice';
                        Importance = Additional;
                    }
                    field("BET FN Allow PurchCrM ItemShpt"; Rec."BET FN Allow PurchCrM ItemShpt")
                    {
                        ApplicationArea = All;
                        Caption = 'Purchase Credit Memo';
                        Importance = Additional;
                    }
                    field("BET FN Allow SalesInv ItemShpt"; Rec."BET FN Allow SalesInv ItemShpt")
                    {
                        ApplicationArea = All;
                        Caption = 'Sales Invoice';
                        Importance = Additional;
                    }
                    field("BET FN Allow SalesCrM ItemShpt"; Rec."BET FN Allow SalesCrM ItemShpt")
                    {
                        ApplicationArea = All;
                        Caption = 'Sales Credit Memo';
                        Importance = Additional;
                    }
                }

                group("BET FN Warehouse")
                {
                    Caption = 'Warehouse';
                    field("BET FN Shipping Agent Code"; Rec."BET FN Shipping Agent Code")
                    {
                        ApplicationArea = All;
                        Importance = Additional;
                    }
                    field("BET FN Shipping Agt Serv Code"; Rec."BET FN Shipping Agt Serv Code")
                    {
                        ApplicationArea = All;
                        Importance = Additional;
                    }
                    field("BET FN Allocation Zone Group"; Rec."BET FN Allocation Zone Group")
                    {
                        ApplicationArea = All;
                        Importance = Promoted;
                    }
                    field("BET FN Advice Location QM"; Rec."BET FN Advice Location QM")
                    {
                        ApplicationArea = All;
                    }
                    field("BET FN Purchase Ret Bin Code"; Rec."BET FN Purchase Ret Bin Code")
                    {
                        ApplicationArea = All;
                        Importance = Additional;
                    }
                    field("BET FN Sales Return Bin Code"; Rec."BET FN Sales Return Bin Code")
                    {
                        ApplicationArea = All;
                        Importance = Additional;
                    }
                    field("BET FN Prepay. per Whse. Shpt."; Rec."BET FN Prepay. per Whse. Shpt.")
                    {
                        ApplicationArea = All;
                        Importance = Additional;
                    }
                }

                group("BET FN Merchandise Management")
                {
                    Caption = 'Merchandise Management';

                    field("BET FN Replenishment From Loc"; Rec."BET FN Replenishment From Loc")
                    {
                        ApplicationArea = All;
                        Importance = Promoted;
                    }
                    field("BET FN Sequence For Distrn"; Rec."BET FN Sequence For Distrn")
                    {
                        ApplicationArea = All;
                    }

                    field("BET FN Sequence"; Rec."BET FN Sequence")
                    {
                        ApplicationArea = All;
                        Importance = Additional;
                    }
                    field("BET FN Ranking"; Rec."BET FN Ranking")
                    {
                        ApplicationArea = All;
                        Importance = Additional;
                    }

                    #region [store-manager]
                    field("BET FN Store Manager Sequence"; Rec."BET FN Store Manager Sequence")
                    {
                        ApplicationArea = All;
                        Importance = Additional;
                    }
                    #endregion [store-manager]
                    field("BET FN Direct Shipment"; Rec."BET FN Direct Shipment")
                    {
                        ApplicationArea = All;
                        Importance = Additional;
                    }
                    field("BET FN IC Drop Shipping"; Rec."BET FN IC Drop Shipping")
                    {
                        ApplicationArea = All;
                        Importance = Additional;
                    }
                }

                #region [Adjustment for Transfer Shipment]
                group("BET FN Transfer Adjustment")
                {
                    Caption = 'Transfer Adjustment';

                    field("BET FN Aut. Adj. Neg. Inv. Tr."; Rec."BET FN Aut. Adj. Neg. Inv. Tr.")
                    {
                        ApplicationArea = All;
                        Importance = Additional;
                    }
                    field("BET FN Adjustment Location"; Rec."BET FN Adjustment Location")
                    {
                        ApplicationArea = All;
                        Importance = Additional;
                    }
                    field("BET FN Adj. Location Code"; Rec."BET FN Adj. Location Code")
                    {
                        ApplicationArea = All;
                        Importance = Additional;
                    }
                    field("BET FN Gen. Bus. PG Aut. Adj."; Rec."BET FN Gen. Bus. PG Aut. Adj.")
                    {
                        ApplicationArea = All;
                        Importance = Additional;
                    }
                }
                #endregion [Adjustment for Transfer Shipment]
            }

            group("BET FN Modules")
            {
                Caption = 'FN Modules';

                group("BET FN EDI")
                {
                    Caption = 'EDI';

                    field("BET FN No Of GLN"; Rec."BET FN No Of GLN")
                    {
                        ApplicationArea = All;
                    }
                }

                group("BET FN Innercompany")
                {
                    Caption = 'Innercompany';
                    field("BET FN Trans With Inv Cr Memo"; Rec."BET FN Trans With Inv Cr Memo")
                    {
                        ApplicationArea = All;
                        Importance = Additional;
                    }
                    field("BET FN Buying From Vendor No"; Rec."BET FN Buying From Vendor No")
                    {
                        ApplicationArea = All;
                        Importance = Additional;
                    }
                    field("BET FN Sell To Customer No"; Rec."BET FN Sell To Customer No")
                    {
                        ApplicationArea = All;
                        Importance = Additional;
                    }
                }
                #region [location-attributes]
                group("BET FN Location Attribute")
                {
                    Caption = 'Location Attribute';
                    field("BET FN Location Category Code"; Rec."BET FN Location Category Code")
                    {
                        ApplicationArea = Basic, Suite;
                        Importance = Additional;
                        trigger OnValidate()
                        begin
                            CurrPage."BET FN Location Attr Factbox".Page.LoadLocationAttributesData(Rec.Code);
                        end;
                    }
                }
                #endregion [location-attributes]

                group("BET FN Others")
                {
                    Caption = 'Others';

                    field("BET FN Deliver With IN Transt"; Rec."BET FN Deliver With IN Transt")
                    {
                        ApplicationArea = All;
                    }
                    field("BET FN Chk PJ Exist Whse Rcpt"; Rec."BET FN Chk PJ Exist Whse Rcpt")
                    {
                        ApplicationArea = All;
                    }
                    field("BET FN Chk PJ Exist Whse Shpt"; Rec."BET FN Chk PJ Exist Whse Shpt")
                    {
                        ApplicationArea = All;
                    }
                }
            }

            group("BET FN BE.Logistik")
            {
                Caption = 'FN Availability';

                field("BET FN Available Invt Zn Gr"; Rec."BET FN Available Invt Zn Gr")
                {
                    ApplicationArea = All;
                    Caption = 'Zone Group Inventory';
                    Importance = Promoted;
                }

                group("BET FN Location Groups")
                {
                    Caption = 'Location Groups';
                    field("BET FN Available Loc Gr Purch"; Rec."BET FN Available Loc Gr Purch")
                    {
                        ApplicationArea = All;
                        Caption = 'Purchase';
                        Importance = Promoted;
                    }
                    field("BET FN Available Loc Gr Sales"; Rec."BET FN Available Loc Gr Sales")
                    {
                        ApplicationArea = All;
                        Caption = 'Sales';
                        Importance = Promoted;
                    }
                    field("BET FN Available Loc Gr Invt"; Rec."BET FN Available Loc Gr Invt")
                    {
                        ApplicationArea = All;
                        Caption = 'Inventory';
                        Importance = Promoted;
                    }
                    field("BET FN Available Loc Gr Mdl"; Rec."BET FN Available Loc Gr Mdl")
                    {
                        ApplicationArea = All;
                        Caption = 'Assembly Order Model';
                        Importance = Additional;
                    }
                    field("BET FN Avail Loc Gr Ingred"; Rec."BET FN Avail Loc Gr Ingred")
                    {
                        ApplicationArea = All;
                        Caption = 'Assembly Order Ingredient';
                        Importance = Additional;
                    }
                    field("BET FN Avail Loc Gr Prod Model"; Rec."BET FN Avail Loc Gr Prod Model")
                    {
                        ApplicationArea = All;
                        Caption = 'Production Order Model';
                        Importance = Additional;
                    }
                    field("BET FN Avail LocGr Prod Ingred"; Rec."BET FN Avail LocGr Prod Ingred")
                    {
                        ApplicationArea = All;
                        Caption = 'Production Order Ingredient';
                        Importance = Additional;
                    }
                    field("BET FN Avail Loc Gr Sales Ord"; Rec."BET FN Avail Loc Gr Sales Ord")
                    {
                        ApplicationArea = All;
                        Caption = 'Sales Order Matrix';
                        Importance = Additional;
                    }
                }
            }
        }
        #region [location-attributes]
        addlast(factboxes)
        {
            part("BET FN Location Attr Factbox"; "BET FN Location Attr Factbox")
            {
                ApplicationArea = Basic, Suite;
                Visible = false;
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
                ToolTip = 'View or edit the location''s sales areas that help to specify the areas of the shop.';
                Image = Zones;
                RunObject = page "BET FN Sales Area";
                RunPageLink = "Location Code" = field(Code);
                RunPageView = sorting("Location Code", "Area Code", "Start Date", Type, Code);
            }
            action("BET FN &Opening Times")
            {
                ApplicationArea = All;
                Caption = 'Opening Times';
                ToolTip = 'View or edit the location''s opening times that help to specify the accessibility of the shop.';
                Image = Timeline;
                RunObject = page "BET FN Opening Times";
                RunPageLink = "Location Code" = field(Code);
                RunPageView = sorting("Location Code", "Start Date", Weekday);
            }
            action("BET FN Replenishment")
            {
                ApplicationArea = All;
                Caption = 'Replenishment';
                ToolTip = 'View or edit the location''s replenishment settings that help to specify whether the shop''s items should be replenished.';
                Image = Timeline;
                RunObject = page "BET FN Replenishment Locations";
                RunPageLink = "Location Code" = field(Code);
            }
            action("BET FN Shop Classification")
            {
                ApplicationArea = All;
                Caption = 'Shop Classes';
                ToolTip = 'View or edit the location''s shop classes per item category that help to specify the classification of goods.';
                Image = BOMLevel;
                RunObject = page "BET FN Shop Class Assigned";
                RunPageLink = "Location Code" = field(Code);
            }
            action("BET FN Actions")
            {
                ApplicationArea = All;
                Caption = 'Actions';
                ToolTip = 'View or edit the location''s campaigns and define their starting and ending dates.';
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
                Visible = false;
                ObsoleteState = Pending;
                ObsoleteReason = '#37876 Pending removal - No promotion necessary (will be removed in 30.4)';
                ObsoleteTag = '28.4';
            }
            actionref("BET FN Replenishment_Promoted"; "BET FN Replenishment")
            {
                Visible = false;
                ObsoleteState = Pending;
                ObsoleteReason = '#37876 Pending removal - No promotion necessary (will be removed in 30.4)';
                ObsoleteTag = '28.4';
            }
            actionref("BET FN Shop Classification_Promoted"; "BET FN Shop Classification")
            {
                Visible = false;
                ObsoleteState = Pending;
                ObsoleteReason = '#37876 Pending removal - No promotion necessary (will be removed in 30.4)';
                ObsoleteTag = '28.4';
            }
            actionref("BET FN Actions_Promoted"; "BET FN Actions")
            {
                Visible = false;
                ObsoleteState = Pending;
                ObsoleteReason = '#37876 Pending removal - No promotion necessary (will be removed in 30.4)';
                ObsoleteTag = '28.4';
            }
        }
        addlast(Category_Category4)
        {
            actionref("BET FN Attributes_Promoted"; "BET FN Attributes")
            {
                Visible = false;
                ObsoleteState = Pending;
                ObsoleteReason = '#37876 Pending removal - No promotion necessary (will be removed in 30.4)';
                ObsoleteTag = '28.4';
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
