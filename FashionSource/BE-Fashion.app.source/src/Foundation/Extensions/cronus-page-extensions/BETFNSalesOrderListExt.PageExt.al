/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407905 "BET FN Sales Order List Ext" extends "Sales Order List"
{
    // SKe 30.08.2021 - #15345 added BETFNGetSelectionFilter().

    layout
    {
        modify("No.")
        {
            Style = Attention;
            StyleExpr = NoAttention_G;
        }

        addafter("No.")
        {
            field("BET FN Prices Including VAT"; Rec."Prices Including VAT")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies if the prices include VAT.';
            }
            field("BET FN Substitute Order"; Rec."BET FN Substitute Order")
            {
                ApplicationArea = All;
            }
            #region [distribution]
            field("BET FN Attached To Blk Ord No"; Rec."BET FN Attached To Blk Ord No")
            {
                ApplicationArea = All;
            }
            #endregion [distribution]
        }

        addafter("Sell-to Customer Name")
        {
            field("BET FN Order Season"; Rec."BET FN Order Season")
            {
                ApplicationArea = All;
            }
            field("BET FN Order Type Variable"; Rec."BET FN Order Type Variable")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Order Type (variable).';
            }
            field("BET FN Order Date"; Rec."Order Date")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Order Date.';
            }
        }

        addafter("Salesperson Code")
        {
            field("BET FN Agent No"; Rec."BET FN Agent No")
            {
                ApplicationArea = All;
            }
        }

        addafter(Status)
        {
            field("BET FN Order Quantity"; Rec."BET FN Order Quantity")
            {
                ApplicationArea = All;
            }
            field("BET FN Outstanding Order Qty"; Rec."BET FN Outstanding Order Qty")
            {
                ApplicationArea = All;
            }
            field("BET FN Net Outstanding Ord Amt"; Rec."BET FN Net Outstanding Ord Amt")
            {
                ApplicationArea = All;
                BlankZero = true;
            }
            #region [distribution]
            field("BET FN Block Order"; Rec."BET FN Block Order")
            {
                ApplicationArea = All;
            }
            #endregion [distribution]
        }

        addafter("Due Date")
        {
            field("BET FN Payment Method Code"; Rec."Payment Method Code")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Payment Method Code.';
            }
        }

        addafter("Shipping Agent Code")
        {
            field("BET FN Collective Delivery"; Rec."BET FN Collective Delivery")
            {
                ApplicationArea = All;
            }
        }

        modify("Shipment Date")
        {
            StyleExpr = ShipDateStyle_G;
        }
    }

    actions
    {
        modify("Create &Warehouse Shipment")
        {
            Visible = ShowMicrosoftWhseShipmentCreationAction;
        }

        addafter("Create &Warehouse Shipment")
        {
            action("BET FN Create Whse. Shipment (Pick.Prop.)")
            {
                ApplicationArea = All;
                Caption = 'Create Whs.Ship. (Pick.Prop.)';
                ToolTip = 'Creates a picking proposal for all order lines with a shipment date less than or equal to the work date. The lines are allocated, and if sufficient allocable inventory is available, a warehouse shipment is created.';
                Image = PickLines;
                Visible = ShowFashionWhseShipmentCreationAction;

                trigger OnAction()
                var
                    BETFNPickingProposalMgt: Codeunit "BET FN Picking Proposal Mgt";
                begin
                    // [licensing]
                    BETFNLicenseCheckMgt.CheckLicense();

                    Clear(BETFNPickingProposalMgt);
                    BETFNPickingProposalMgt.CreatePickingPropFromSalesOrderFromSalesOrderPage(Rec, true, false, true); // ShowWhseShipment,ReleaseWhsShipment,AskConfirm
                end;
            }
        }
        addafter(PostedSalesInvoices)
        {
            action("BET FN PostedSalesInvoices_FN")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Invoices';
                Image = Invoice;
                ToolTip = 'View a list of ongoing sales invoices for the order.';
                ObsoleteState = Pending;
                ObsoleteReason = '#38183 Pending removal - Reason (will be removed on version 29.0)';
                ObsoleteTag = '26.0';

                trigger OnAction()

                begin
#pragma warning disable AL0432
                    //AvailabilityCalcMgt_LC.ShowSalesInvoicesFromOrder(Rec."No.");
#pragma warning restore AL0432
                    Message('This action is pending removal.');
                end;
            }
        }

        addlast(Documents)
        {
            action("BET FN Customer Structure List")
            {
                ApplicationArea = All;
                Caption = 'Customer Structure List';
                ToolTip = 'Customer Structure List';
                Image = Hierarchy;

                trigger OnAction()
                var
                    BETFNCustomerStructList: Page "BET FN Customer Struct List";
                begin
                    BETFNCustomerStructList.SetCustomerNoFilter(Rec."Sell-to Customer No.");
                    BETFNCustomerStructList.Run();
                end;
            }
        }
        addlast(Category_Category9)
        {
#pragma warning disable AL0432
            actionref("BET FN PostedSalesInvoices_FN_Promoted"; "BET FN PostedSalesInvoices_FN")
            {
                ObsoleteState = Pending;
                ObsoleteReason = '#38183 Pending removal - Reason (will be removed on version 29.0)';
                ObsoleteTag = '26.0';
            }
#pragma warning restore AL0432
        }
        addlast("F&unctions")
        {
            action("BET FN UpdateCommission")
            {
                Caption = 'Update Commission';
                ToolTip = 'Create new Commission lines. Existing Lines would be deleted.';
                Image = RefreshLines;
                ApplicationArea = All;
                Visible = false;
                ObsoleteState = Pending;
                ObsoleteReason = '#36047 Pending removal - moved to BE-terna Fashion Commission app (will be removed in 31.0)';
                ObsoleteTag = '29.0';
                trigger OnAction()
                var
                    SalesHeader: Record "Sales Header";
                    BETFNSalesHeaderFunctions: Codeunit "BET FN Sales Header Functions";
                begin
                    CurrPage.SetSelectionFilter(SalesHeader);
#pragma warning disable AL0432
                    BETFNSalesHeaderFunctions.UpdateCommissionFromSalesOrderList(SalesHeader, true);
#pragma warning restore AL0432
                end;
            }
            action("BET FN Cancel Remaining Qty.")
            {
                ApplicationArea = All;
                Caption = 'Cancel Remaining Quantities';
                ToolTip = 'Cancels the remaining quantities of all lines of the selected sales orders with one cancel reason. Lines that are included in an unposted warehouse shipment are not canceled.';
                Image = CancelLine;

                trigger OnAction()
                var
                    SalesHeader: Record "Sales Header";
                    BETFNSalesHeaderFunctions: Codeunit "BET FN Sales Header Functions";
                begin
                    // [licensing]
                    BETFNLicenseCheckMgt.CheckLicense();

                    CurrPage.SetSelectionFilter(SalesHeader);
                    BETFNSalesHeaderFunctions.CancelRemainingQtyFromSalesOrderList(SalesHeader);
                end;
            }
        }
        addafter("Create &Warehouse Shipment_Promoted")
        {
            actionref("BET FN Create Whse. Shipment (Pick.Prop.)_Promoted"; "BET FN Create Whse. Shipment (Pick.Prop.)")
            {
            }
        }
    }
    analysisviews
    {
        addlast
        {
            analysisview("Sales Orders by Season and Customer")
            {
                DefinitionFile = './analysis/Sales Orders by Season and Customer.analysis.json';
                Caption = 'Sales Orders by Season and Customer';
                ToolTip = 'View sales orders with open quantities by season and customer.';
                Visible = true;
            }
        }
    }

    trigger OnOpenPage()
    var
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        BETFNHelpersSetup.GetFashionSetup(BETFNFashionSetup);
        UpdateWhseShipmentCreationActionVisibility();
    end;

    trigger OnAfterGetRecord()
    var
        SalesHeaderFunctions_LC: Codeunit "BET FN Sales Header Functions";
    begin
        NoAttention_G := Rec.Status = Rec.Status::Open;
        ShipDateStyle_G := SalesHeaderFunctions_LC.SetShipDateStyle_FN(Rec);
    end;

    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        BETFNLicenseCheckMgt: Codeunit "BET FN License Check Mgt";
        NoAttention_G: Boolean;
        ShipDateStyle_G: Text;
        ShowMicrosoftWhseShipmentCreationAction: Boolean;
        ShowFashionWhseShipmentCreationAction: Boolean;

    local procedure UpdateWhseShipmentCreationActionVisibility()
    begin
        ShowMicrosoftWhseShipmentCreationAction := BETFNFashionSetup."Show Whse. Shpt. Crt. in SO" in [BETFNFashionSetup."Show Whse. Shpt. Crt. in SO"::All, BETFNFashionSetup."Show Whse. Shpt. Crt. in SO"::Microsoft];
        ShowFashionWhseShipmentCreationAction := BETFNFashionSetup."Show Whse. Shpt. Crt. in SO" in [BETFNFashionSetup."Show Whse. Shpt. Crt. in SO"::All, BETFNFashionSetup."Show Whse. Shpt. Crt. in SO"::Fashion];
    end;

    /// <summary>
    /// BETFNGetSelectionFilter.
    /// </summary>
    /// <returns>Return value of type Text.</returns>
    procedure BETFNGetSelectionFilter(): Text
    var
        SalesHeader: Record "Sales Header";
        BETFNSelctnFltrMgtFuncs: Codeunit "BET FN Selctn Fltr Mgt Funcs";
    begin
        CurrPage.SetSelectionFilter(SalesHeader);
        exit(BETFNSelctnFltrMgtFuncs.GetSelectionFilter(SalesHeader, SalesHeader.FieldNo("No.")));
    end;
}
