/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407717 "BET FN Location List Ext" extends "Location List"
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
            field("BET FN Attached To Company"; Rec."BET FN Attached To Company")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Company where the location is attached to.';
                Editable = false;
            }
        }
        addlast(Control1)
        {
            field("BET FN Name 2"; Rec."Name 2")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Name 2.';
                Visible = false;
            }
            field("BET FN Address"; Rec.Address)
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Address.';
            }
            field("BET FN Address 2"; Rec."Address 2")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Address 2.';
            }
            field("BET FN Post Code"; Rec."Post Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Post Code.';
            }
            field("BET FN City"; Rec.City)
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the City.';
            }
            field("BET FN Country/Region Code"; Rec."Country/Region Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Country/Region Code.';
            }
            field("BET FN Direct Shipment"; Rec."BET FN Direct Shipment")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies if Direct Shipment is used.';
            }
            field("BET FN Active"; Rec."BET FN Active")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies if the location is active.';
            }
            field("BET FN Shop"; Rec."BET FN Shop")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies if the Location is a Shop.';
            }
            field("BET FN Main Warehouse"; Rec."BET FN Main Warehouse")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies if the Location is a Main Warehouse.';
            }
            field("BET FN Require Receive"; Rec."Require Receive")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies if the location requires a receipt document when receiving items.';
            }
            field("BET FN Require Shipment"; Rec."Require Shipment")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies if the location requires a shipment document when shipping items.';
            }
            field("BET FN Advice Location"; Rec."BET FN Advice Location")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies if the location is an advice location.';
            }
            field("BET FN Advice Def Target Loc"; Rec."BET FN Advice Def Target Loc")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the default Target Location for advices.';
            }
            field("BET FN Use As In-Transit"; Rec."Use As In-Transit")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies that this location is an in-transit location.';
            }
            field("BET FN Location Price Group"; Rec."BET FN Location Price Group")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Location Price Group.';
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
            field("BET FN 2MP Allowed"; Rec."BET FN 2MP Allowed")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies if 2-Step-Multipicking is allowed.';
                Visible = false;
                ObsoleteState = Pending;
                ObsoleteReason = '#19865 Pending removal - field will be removed in future updates';
                ObsoleteTag = '20.4';
            }
            field("BET FN No Check Unit Cost Nec"; Rec."BET FN No Check Unit Cost Nec")
            {
                ApplicationArea = All;
                Style = Strong;
                StyleExpr = true;
                ToolTip = 'Specifies if a check of the Unit Cost is not necessary, e.g. if you want to post a positive adjustment without unit costs.';
            }
            field("BET FN Posting Not Allowed"; Rec."BET FN Posting Not Allowed")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies if Posting is not allowed.';
            }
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
        addlast(factboxes)
        {
            part("BET FN Location Attr Factbox"; "BET FN Location Attr Factbox")
            {
                ApplicationArea = Basic, Suite;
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
                Tooltip = 'Shop Classes';
                Enabled = Rec."BET FN Shop";
                Image = BOMLevel;
                //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                //PromotedCategory = Process;
                RunObject = Page "BET FN Shop Class Assgd";
                RunPageLink = "Location Code" = FIELD(Code);
            }
            #region [location-attributes]
            group("BET FN Location Attributes")
            {
                Image = NewWarehouse;

                action("BET FN Attributes")
                {
                    AccessByPermission = TableData "BET FN Location Attribute" = R;
                    ApplicationArea = Suite;
                    Caption = 'Attributes';
                    Image = Lot;
                    Scope = Repeater;
                    ToolTip = 'View or edit the location''s attributes that help to describe the location.';

                    trigger OnAction()
                    begin
                        PAGE.RunModal(PAGE::"BET FN Loc Attr Value Editor", Rec);
                        CurrPage.SaveRecord();
                        CurrPage."BET FN Location Attr Factbox".PAGE.LoadlocationAttributesData(Rec.Code);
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

                    RunObject = Page "BET FN Loc Attr Categories";
                }
                action("BET FN Filter By Attributes")
                {
                    AccessByPermission = TableData "BET FN Location Attribute" = R;
                    ApplicationArea = Basic, Suite;
                    Caption = 'Filter by Attributes';
                    Image = EditFilter;
                    ToolTip = 'Find locations that match specific attributes. To make sure you include recent changes made by other users, clear the filter and then reset it.';

                    trigger OnAction()
                    var
                        LocationAttributeManagement: Codeunit "BET FN Loc Attr Mgt";
                        TypeHelper: Codeunit "Type Helper";
                        CloseAction: Action;
                        FilterText: Text;
                        FilterPageID: Integer;
                        ParameterCount: Integer;
                    begin
                        FilterPageID := PAGE::"BET FN Loc Attr Filter";
                        if ClientTypeManagement.GetCurrentClientType = CLIENTTYPE::Phone then
                            FilterPageID := PAGE::"BET FN Loc Attr Filter Phone";

                        CloseAction := PAGE.RunModal(FilterPageID, TempFilterLocationAttributesBuffer);
                        if (ClientTypeManagement.GetCurrentClientType <> CLIENTTYPE::Phone) and (CloseAction <> ACTION::LookupOK) then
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
                            RunOnTempRec := true;
                            Rec.ClearMarks();
                            Rec.Reset();
                        end;
                    end;
                }
                action("BET FN Clear Attributes")
                {
                    AccessByPermission = TableData "BET FN Location Attribute" = R;
                    ApplicationArea = Basic, Suite;
                    Caption = 'Clear Attributes Filter';
                    Image = RemoveFilterLines;
                    //Promoted = true;
                    //PromotedCategory = Category10;
                    //PromotedOnly = true;
                    ToolTip = 'Remove the filter for specific Location attributes.';

                    trigger OnAction()
                    begin
                        ClearAttributesFilter();
                        TempLocationFilteredFromAttributes.Reset();
                        TempLocationFilteredFromAttributes.DeleteAll();
                        RunOnTempRec := false;

                        RestoreTempLocationFilteredFromAttributes();
                    end;
                }
            }
            #endregion [location-attributes]
        }
    }
    trigger OnAfterGetCurrRecord()
    begin
        CurrPage."BET FN Location Attr Factbox".PAGE.LoadLocationAttributesData(Rec.Code);
    end;


    // TODO not needed?
    // trigger OnFindRecord(Which: Text): Boolean
    // var
    //     Found: Boolean;
    // begin
    //     if RunOnTempRec then begin
    //         TempLocationFilteredFromAttributes.Copy(Rec);
    //         Found := TempLocationFilteredFromAttributes.Find(Which);
    //         if Found then
    //             Rec := TempLocationFilteredFromAttributes;
    //         exit(Found);
    //     end;
    //     exit(Rec.Find(Which));
    // end;

    // TODO not needed?
    // trigger OnNextRecord(Steps: Integer): Integer
    // var
    //     ResultSteps: Integer;
    // begin
    //     if RunOnTempRec then begin
    //         TempLocationFilteredFromAttributes.Copy(Rec);
    //         ResultSteps := TempLocationFilteredFromAttributes.Next(Steps);
    //         if ResultSteps <> 0 then
    //             Rec := TempLocationFilteredFromAttributes;
    //         exit(ResultSteps);
    //     end;
    //     exit(Rec.Next(Steps));
    // end;

    var
        TempFilterLocationAttributesBuffer: Record "BET FN Loc Attr Filter Buffer" temporary;
        TempLocationFilteredFromAttributes: Record Location temporary;
        TempLocationFilteredFromPickLocation: Record Location temporary;
        ClientTypeManagement: Codeunit "Client Type Management";

        RunOnPickLocation: Boolean;
        RunOnTempRec: Boolean;

    #region [location-attributes]
    local procedure ClearAttributesFilter()
    begin
        Rec.ClearMarks;
        Rec.MarkedOnly(false);
        TempFilterLocationAttributesBuffer.Reset();
        TempFilterLocationAttributesBuffer.DeleteAll();
        Rec.FilterGroup(0);
        Rec.SetRange(Code);
    end;

    // TODO not needed?
    // procedure SetTempFilteredLocationRec(var Location: Record Location)
    // begin
    //     TempLocationFilteredFromAttributes.Reset();
    //     TempLocationFilteredFromAttributes.DeleteAll();

    //     TempLocationFilteredFromPickLocation.Reset();
    //     TempLocationFilteredFromPickLocation.DeleteAll();

    //     RunOnTempRec := true;
    //     RunOnPickLocation := true;

    //     if Location.FindSet() then
    //         repeat
    //             TempLocationFilteredFromAttributes := Location;
    //             TempLocationFilteredFromAttributes.Insert();
    //             TempLocationFilteredFromPickLocation := Location;
    //             TempLocationFilteredFromPickLocation.Insert();
    //         until Location.Next() = 0;
    // end;

    local procedure RestoreTempLocationFilteredFromAttributes()
    begin
        if not RunOnPickLocation then
            exit;

        TempLocationFilteredFromAttributes.Reset();
        TempLocationFilteredFromAttributes.DeleteAll();
        RunOnTempRec := true;

        if TempLocationFilteredFromPickLocation.FindSet() then
            repeat
                TempLocationFilteredFromAttributes := TempLocationFilteredFromPickLocation;
                TempLocationFilteredFromAttributes.Insert();
            until TempLocationFilteredFromPickLocation.Next() = 0;
    end;
    #endregion [location-attributes]
}
