/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407717 "BET FN Location List Ext" extends "Location List"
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
        addlast(Control1)
        {
            field("BET FN Attached To Company"; Rec."BET FN Attached To Company")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("BET FN Name 2"; Rec."Name 2")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the name 2 of the location.';
                Visible = false;
            }
            field("BET FN Address"; Rec.Address)
            {
                ApplicationArea = All;
            }
            field("BET FN Address 2"; Rec."Address 2")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("BET FN Post Code"; Rec."Post Code")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("BET FN City"; Rec.City)
            {
                ApplicationArea = All;
            }
            field("BET FN Country/Region Code"; Rec."Country/Region Code")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("BET FN Direct Shipment"; Rec."BET FN Direct Shipment")
            {
                ApplicationArea = All;
                Visible = false;
                ObsoleteState = Pending;
                ObsoleteReason = '#37876 Pending removal - Unnecessary in list page (will be removed in 30.4)';
                ObsoleteTag = '28.4';
            }
            field("BET FN Active"; Rec."BET FN Active")
            {
                ApplicationArea = All;
            }
            field("BET FN Shop"; Rec."BET FN Shop")
            {
                ApplicationArea = All;
                Visible = false;
                ObsoleteState = Pending;
                ObsoleteReason = '#37876 Pending removal - Moved to new factbox (will be removed in 30.4)';
                ObsoleteTag = '28.4';
            }
            field("BET FN Main Warehouse"; Rec."BET FN Main Warehouse")
            {
                ApplicationArea = All;
                Visible = false;
                ObsoleteState = Pending;
                ObsoleteReason = '#37876 Pending removal - Moved to new factbox (will be removed in 30.4)';
                ObsoleteTag = '28.4';
            }
            field("BET FN Require Receive"; Rec."Require Receive")
            {
                ApplicationArea = All;
                Visible = false;
                ObsoleteState = Pending;
                ObsoleteReason = '#37876 Pending removal - Unnecessary in list page (will be removed in 30.4)';
                ObsoleteTag = '28.4';
            }
            field("BET FN Require Shipment"; Rec."Require Shipment")
            {
                ApplicationArea = All;
                Visible = false;
                ObsoleteState = Pending;
                ObsoleteReason = '#37876 Pending removal - Unnecessary in list page (will be removed in 30.4)';
                ObsoleteTag = '28.4';
            }
            field("BET FN Advice Location"; Rec."BET FN Advice Location")
            {
                ApplicationArea = All;
                Visible = false;
                ObsoleteState = Pending;
                ObsoleteReason = '#37876 Pending removal - Moved to new factbox (will be removed in 30.4)';
                ObsoleteTag = '28.4';
            }
            field("BET FN Advice Def Target Loc"; Rec."BET FN Advice Def Target Loc")
            {
                ApplicationArea = All;
                Visible = false;
                ObsoleteState = Pending;
                ObsoleteReason = '#37876 Pending removal - Unnecessary in list page (will be removed in 30.4)';
                ObsoleteTag = '28.4';
            }
            field("BET FN Use As In-Transit"; Rec."Use As In-Transit")
            {
                ApplicationArea = All;
                Visible = false;
                ObsoleteState = Pending;
                ObsoleteReason = '#37876 Pending removal - Moved to new factbox (will be removed in 30.4)';
                ObsoleteTag = '28.4';
            }
            field("BET FN Location Price Group"; Rec."BET FN Location Price Group")
            {
                ApplicationArea = All;
                Visible = false;
                ObsoleteState = Pending;
                ObsoleteReason = '#37876 Pending removal - Unnecessary in list page (will be removed in 30.4)';
                ObsoleteTag = '28.4';
            }
            field("BET FN Allow SalesInv ItemShpt"; Rec."BET FN Allow SalesInv ItemShpt")
            {
                ApplicationArea = All;
                Visible = false;
                ObsoleteState = Pending;
                ObsoleteReason = '#37876 Pending removal - Unnecessary in list page (will be removed in 30.4)';
                ObsoleteTag = '28.4';
            }
            field("BET FN Allow SalesCrM ItemShpt"; Rec."BET FN Allow SalesCrM ItemShpt")
            {
                ApplicationArea = All;
                Visible = false;
                ObsoleteState = Pending;
                ObsoleteReason = '#37876 Pending removal - Unnecessary in list page (will be removed in 30.4)';
                ObsoleteTag = '28.4';
            }
            field("BET FN Allow PurchInv ItemShpt"; Rec."BET FN Allow PurchInv ItemShpt")
            {
                ApplicationArea = All;
                Visible = false;
                ObsoleteState = Pending;
                ObsoleteReason = '#37876 Pending removal - Unnecessary in list page (will be removed in 30.4)';
                ObsoleteTag = '28.4';
            }
            field("BET FN Allow PurchCrM ItemShpt"; Rec."BET FN Allow PurchCrM ItemShpt")
            {
                ApplicationArea = All;
                Visible = false;
                ObsoleteState = Pending;
                ObsoleteReason = '#37876 Pending removal - Unnecessary in list page (will be removed in 30.4)';
                ObsoleteTag = '28.4';
            }
            field("BET FN No Check Unit Cost Nec"; Rec."BET FN No Check Unit Cost Nec")
            {
                ApplicationArea = All;
                Visible = false;
                ObsoleteState = Pending;
                ObsoleteReason = '#37876 Pending removal - Unnecessary in list page (will be removed in 30.4)';
                ObsoleteTag = '28.4';
            }
            field("BET FN Posting Not Allowed"; Rec."BET FN Posting Not Allowed")
            {
                ApplicationArea = All;
                Visible = false;
                ObsoleteState = Pending;
                ObsoleteReason = '#37876 Pending removal - Unnecessary in list page (will be removed in 30.4)';
                ObsoleteTag = '28.4';
            }
            field("BET FN Trans With Inv Cr Memo"; Rec."BET FN Trans With Inv Cr Memo")
            {
                ApplicationArea = All;
                Visible = false;
                ObsoleteState = Pending;
                ObsoleteReason = '#37876 Pending removal - Unnecessary in list page (will be removed in 30.4)';
                ObsoleteTag = '28.4';
            }
            field("BET FN Buying From Vendor No"; Rec."BET FN Buying From Vendor No")
            {
                ApplicationArea = All;
                Visible = false;
                ObsoleteState = Pending;
                ObsoleteReason = '#37876 Pending removal - Unnecessary in list page (will be removed in 30.4)';
                ObsoleteTag = '28.4';
            }
            field("BET FN Sell To Customer No"; Rec."BET FN Sell To Customer No")
            {
                ApplicationArea = All;
                Visible = false;
                ObsoleteState = Pending;
                ObsoleteReason = '#37876 Pending removal - Unnecessary in list page (will be removed in 30.4)';
                ObsoleteTag = '28.4';
            }
        }
        addlast(factboxes)
        {
            part("BET FN Location Details"; "BET FN Location Details")
            {
                ApplicationArea = Basic, Suite;
                SubPageLink = Code = field(Code);
            }
            part("BET FN Location Attr Factbox"; "BET FN Location Attr Factbox")
            {
                ApplicationArea = Basic, Suite;
                Visible = false;
            }
        }
    }

    actions
    {
        addafter("&Location")
        {
            action("BET FN Shop Classification")
            {
                ApplicationArea = All;
                Caption = 'Shop Classes';
                ToolTip = 'View or edit the location''s shop classes per item category that help to specify the classification of goods.';
                Image = BOMLevel;
                RunObject = page "BET FN Shop Class Assigned";
                RunPageLink = "Location Code" = field(Code);
            }
            #region [location-attributes]
            group("BET FN Location Attributes")
            {
                Image = NewWarehouse;
                Caption = 'Location Attributes';

                action("BET FN Attributes")
                {
                    AccessByPermission = tabledata "BET FN Location Attribute" = R;
                    ApplicationArea = Suite;
                    Caption = 'Attributes';
                    Image = Lot;
                    Scope = Repeater;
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

                    RunObject = page "BET FN Loc Attr Categories";
                }
                action("BET FN Filter By Attributes")
                {
                    AccessByPermission = tabledata "BET FN Location Attribute" = R;
                    ApplicationArea = Basic, Suite;
                    Caption = 'Filter by Attributes';
                    Image = EditFilter;
                    ToolTip = 'Find locations that match specific attributes. To make sure you include recent changes made by other users, clear the filter and then reset it.';

                    trigger OnAction()
                    var
                        LocationAttributeManagement: Codeunit "BET FN Loc Attr Mgt";
                        TypeHelper: Codeunit "Type Helper";
                        CloseAction: Action;
                        FilterPageID: Integer;
                        ParameterCount: Integer;
                        FilterText: Text;
                    begin
                        FilterPageID := Page::"BET FN Loc Attr Filter";
                        if ClientTypeManagement.GetCurrentClientType() = ClientType::Phone then
                            FilterPageID := Page::"BET FN Loc Attr Filter Phone";

                        CloseAction := Page.RunModal(FilterPageID, TempFilterLocationAttributesBuffer);
                        if (ClientTypeManagement.GetCurrentClientType() <> ClientType::Phone) and (CloseAction <> Action::LookupOK) then
                            exit;

                        if TempFilterLocationAttributesBuffer.IsEmpty() then begin
                            ClearAttributesFilter();
                            exit;
                        end;
                        TempLocationFilteredFromAttributes.Reset();
                        TempLocationFilteredFromAttributes.DeleteAll();
                        LocationAttributeManagement.FindLocationsByAttributes(TempFilterLocationAttributesBuffer, TempLocationFilteredFromAttributes);
                        FilterText := LocationAttributeManagement.GetLocationNoFilterText(TempLocationFilteredFromAttributes, ParameterCount);

                        if ParameterCount < TypeHelper.GetMaxNumberOfParametersInSQLQuery() - 100 then begin
                            Rec.FilterGroup(0);
                            Rec.MarkedOnly(false);
                            Rec.SetFilter(Code, FilterText);
                        end else begin
                            Rec.ClearMarks();
                            Rec.Reset();
                        end;
                    end;
                }
                action("BET FN Clear Attributes")
                {
                    AccessByPermission = tabledata "BET FN Location Attribute" = R;
                    ApplicationArea = Basic, Suite;
                    Caption = 'Clear Attributes Filter';
                    Image = RemoveFilterLines;
                    ToolTip = 'Remove the filter for specific Location attributes.';

                    trigger OnAction()
                    begin
                        ClearAttributesFilter();
                        TempLocationFilteredFromAttributes.Reset();
                        TempLocationFilteredFromAttributes.DeleteAll();

                        RestoreTempLocationFilteredFromAttributes();
                    end;
                }
            }
            #endregion [location-attributes]
        }
    }

    views
    {
        addlast
        {
            view("BET FN Main Warehouses")
            {
                Caption = 'Main Warehouses';
                Filters = where("BET FN Main Warehouse" = const(true));
            }
            view("BET FN Shops")
            {
                Caption = 'Shops';
                Filters = where("BET FN Shop" = const(true));
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        CurrPage."BET FN Location Attr Factbox".Page.LoadLocationAttributesData(Rec.Code);
    end;

    var
        TempFilterLocationAttributesBuffer: Record "BET FN Loc Attr Filter Buffer" temporary;
        TempLocationFilteredFromAttributes: Record Location temporary;
        TempLocationFilteredFromPickLocation: Record Location temporary;
        ClientTypeManagement: Codeunit "Client Type Management";

        RunOnPickLocation: Boolean;

    #region [location-attributes]
    local procedure ClearAttributesFilter()
    begin
        Rec.ClearMarks();
        Rec.MarkedOnly(false);
        TempFilterLocationAttributesBuffer.Reset();
        TempFilterLocationAttributesBuffer.DeleteAll();
        Rec.FilterGroup(0);
        Rec.SetRange(Code);
    end;

    local procedure RestoreTempLocationFilteredFromAttributes()
    begin
        if not RunOnPickLocation then
            exit;

        TempLocationFilteredFromAttributes.Reset();
        TempLocationFilteredFromAttributes.DeleteAll();

        if TempLocationFilteredFromPickLocation.FindSet() then
            repeat
                TempLocationFilteredFromAttributes := TempLocationFilteredFromPickLocation;
                TempLocationFilteredFromAttributes.Insert();
            until TempLocationFilteredFromPickLocation.Next() = 0;
    end;
    #endregion [location-attributes]
}
