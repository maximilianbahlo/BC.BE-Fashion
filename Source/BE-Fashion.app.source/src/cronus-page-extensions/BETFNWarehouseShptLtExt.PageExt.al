/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5079236 "BET FN Warehouse Shpt Lt Ext" extends "Warehouse Shipment List"
{
    layout
    {
        addafter("No.")
        {
            field("BET FN Blocked"; Rec."BET FN Blocked")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies if the warehouse shipment is blocked.';
            }
            #region [pmde]
            field("BET FN Picking Type"; Rec."BET FN Picking Type")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the picking type.';
            }
            #endregion [pmde]
            field("BET FN Prepayment Necessary"; Rec."BET FN Prepayment Necessary")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies if a prepayment is necessary.';
            }
            field("BET FN Advance Prepayments"; Rec."BET FN Advance Prepayments")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies whether the prepayment has been made.';
            }
        }

        modify(Status)
        {
            Style = Attention;
            StyleExpr = StatusAttention_G;
        }

        addafter("Assignment Date")
        {
            field("BET FN Zone For Picking"; Rec."BET FN Zone For Picking")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Zone for Picking.';
            }
            field("BET FN Destination No"; Rec."BET FN Destination No")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Destination No.';
            }
        }

        addafter("Shipment Date")
        {
            field("BET FN Collective Delivery"; Rec."BET FN Collective Delivery")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies if Collective Delivery is used.';
            }
            field("BET FN Customer Name"; Rec."BET FN Customer Name")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Customer Name.';
            }
            field("BET FN Ship To Code"; Rec."BET FN Ship To Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Ship-to Code.';
            }
            field("BET FN Ship To Name"; Rec."BET FN Ship To Name")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Ship-to Name.';
            }
            field("BET FN Ship To Name 2"; Rec."BET FN Ship To Name 2")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Ship-to Name 2.';
                Visible = false;
            }
            field("BET FN Ship To Address"; Rec."BET FN Ship To Address")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Ship-to Address.';
            }
            field("BET FN Ship To Address 2"; Rec."BET FN Ship To Address 2")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Ship-to Address 2.';
                Visible = false;
            }
            field("BET FN Ship To City"; Rec."BET FN Ship To City")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Ship-to City.';
            }
            field("BET FN Ship To Contact"; Rec."BET FN Ship To Contact")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Ship-to Contact.';
                Visible = false;
            }
            field("BET FN Ship To Posting Code"; Rec."BET FN Ship To Posting Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Ship-to Post Code.';
            }
            field("BET FN Ship To County"; Rec."BET FN Ship To County")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Ship-to County.';
                Visible = false;
            }
            field("BET FN Ship To Cntry Rgn Code"; Rec."BET FN Ship To Cntry Rgn Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Ship-to Country/Region Code.';
            }
        }

        addafter("Shipping Agent Code")
        {
            field("BET FN Shipping Agent Name"; Rec."BET FN Shipping Agent Name")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Shipping Agent Name.';
                Editable = false;
                Enabled = false;
                ObsoleteState = Pending;
                ObsoleteReason = '#1144 Pending removal - field will be removed in future.';
                ObsoleteTag = '21.1';
            }
        }

        addafter("Shipment Method Code")
        {
            field("BET FN Shipment Method Desc"; Rec."BET FN Shipment Method Desc")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Shipment Method Description.';
                Editable = false;
                Enabled = false;
                ObsoleteState = Pending;
                ObsoleteReason = '#1144 Pending removal - field will be removed in future.';
                ObsoleteTag = '21.1';
            }
            field("BET FN Payment Terms Code"; Rec."BET FN Payment Terms Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Payment Terms Code.';
            }
            field("BET FN Payment Method Code"; Rec."BET FN Payment Method Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Payment Method Code.';
            }
            field("BET FN Currency Code"; Rec."BET FN Currency Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Currency Code.';
            }
            field("BET FN Picking List Printed"; Rec."BET FN Picking List Printed")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies if the Pickinglist was printed.';
            }
            field("BET FN First Print D Pickg Lt"; Rec."BET FN First Print D Pickg Lt")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the first printing date of the Pickinglist.';
            }
            field("BET FN Per Order One Whse Shpt"; Rec."BET FN Per Order One Whse Shpt")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies that a warehouse shipment contains only lines from a single sales order and not from multiple sales orders.';
            }
            field("BET FN Charge Forward"; Rec."BET FN Charge Forward")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies if the Charge is forwarded.';
            }
            field("BET FN No Printed"; Rec."BET FN No Printed")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the number of prints.';
                BlankZero = true;
            }
            field("BET FN Total Quantity Outstd"; Rec."BET FN Total Quantity Outstd")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Total Quantity Outstanding.';
                BlankZero = true;
                DecimalPlaces = 0 : 2;
            }
            field("BET FN Total Amount"; Rec."BET FN Total Amount")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Total Amount.';
                BlankZero = true;
            }
            field("BET FN Total Amount LCY"; Rec."BET FN Total Amount LCY")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Total Amount (LCY).';
                BlankZero = true;
            }
            field("BET FN Allocation Document No"; Rec."BET FN Allocation Document No")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Allocation Document No.';
                Visible = false;
            }
        }
    }

    actions
    {
        modify("Re&lease")
        {
            Visible = false;
        }

        modify("Re&open")
        {
            Visible = false;
        }

        addafter("Re&open")
        {
            action("BET FN Re&lease (Selection)")
            {
                ApplicationArea = All;
                Caption = 'Re&lease (Selection)';
                Tooltip = 'Re&lease (Selection)';
                Image = ReleaseDoc;
                ShortCutKey = 'Ctrl+F9';

                trigger OnAction()
                var
                    WarehouseShipmentHeader_LT: Record "Warehouse Shipment Header";
                    WhseShipmentReleFunctions_LC: Codeunit "BET FN Whse Shpt Rlse Funcs";
                begin
                    CurrPage.SetSelectionFilter(WarehouseShipmentHeader_LT);
                    WhseShipmentReleFunctions_LC.ReleaseWhsShipmInBatch_FN(WarehouseShipmentHeader_LT, true);
                    CurrPage.Update(true);
                end;
            }
            action("BET FN Re&open (Selection)")
            {
                ApplicationArea = All;
                Caption = 'Re&open (Selection)';
                Tooltip = 'Re&open (Selection)';
                Image = ReOpen;

                trigger OnAction()
                var
                    WarehouseShipmentHeader_LT: Record "Warehouse Shipment Header";
                    WhseShipmentReleFunctions_LC: Codeunit "BET FN Whse Shpt Rlse Funcs";
                begin
                    CurrPage.SetSelectionFilter(WarehouseShipmentHeader_LT);
                    WhseShipmentReleFunctions_LC.ReopenWhsShipmInBatch_FN(WarehouseShipmentHeader_LT, true);
                    CurrPage.Update(true);
                end;
            }
        }

        addafter("F&unctions")
        {
            group("BET FN Print")
            {
                Caption = 'Print';
                action("BET FN Picking Document")
                {
                    ApplicationArea = All;
                    Caption = 'Picking Document';
                    Tooltip = 'Picking Document';
                    Image = Print;

                    trigger OnAction()
                    var
                        WhsShipHeader_LT: Record "Warehouse Shipment Header";
                        PickingDocument_LR: Report "BET FN Picking Document FN";
                    begin
                        Clear(WhsShipHeader_LT);
                        Clear(PickingDocument_LR);
                        CurrPage.SetSelectionFilter(WhsShipHeader_LT);
                        PickingDocument_LR.SetTableView(WhsShipHeader_LT);
                        PickingDocument_LR.RunModal();
                    end;
                }
            }
        }
        addlast(Category_Process)
        {
            actionref("BET FN Re&lease (Selection)_Promoted"; "BET FN Re&lease (Selection)")
            {
            }
            actionref("BET FN Re&open (Selection)_Promoted"; "BET FN Re&open (Selection)")
            {
            }
        }
    }

    trigger OnAfterGetRecord()
    var
        WhseShpmtHeaderFunctions_LC: Codeunit "BET FN Whse Shpt Hdr Funcs";
        TotalOrderAmtLCY_L: Decimal;
        TotalOrderAmtWorkdateLCY_L: Decimal;
        OtherAllocatedAmtLCY_L: Decimal;
        NotAllocOrdersDueLCY_L: Decimal;
    begin
        DeliveryStatus_G := WhseShpmtHeaderFunctions_LC.CalcDeliveryStatus_FN(Rec, TotalOrderAmtLCY_L, TotalOrderAmtWorkdateLCY_L, OtherAllocatedAmtLCY_L,
                            NotAllocOrdersDueLCY_L) * 10000;
        StatusAttention_G := (Rec.Status = Rec.Status::Open);
    end;

    /// <summary>
    /// Check if BE-Fashion is licensed.
    /// </summary>
    local procedure CheckLicence(): Boolean;
    var
        BETFNLicenseCheckMgt: Codeunit "BET FN License Check Mgt";
    begin
        // [licensing]
        BETFNLicenseCheckMgt.CheckLicense();
    end;

    var
        DeliveryStatus_G: Decimal;
        [InDataSet]
        StatusAttention_G: Boolean;
}
