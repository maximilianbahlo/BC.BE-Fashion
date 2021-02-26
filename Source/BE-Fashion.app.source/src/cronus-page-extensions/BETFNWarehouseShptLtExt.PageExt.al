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
            field(Blocked; Rec."BET FN Blocked")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies if the warehouse shipment is blocked.';
            }
            #region [pmde]
            field("Picking Type"; Rec."BET FN Picking Type")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the picking type.';
            }
            #endregion [pmde]
            field("Prepayment Necessary"; Rec."BET FN Prepayment Necessary")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies if a prepayment is necessary.';
            }
            field("Advance Prepayments"; Rec."BET FN Advance Prepayments")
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
            field("Zone for Picking"; Rec."BET FN Zone For Picking")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Zone for Picking.';
            }
            field("Destination No."; Rec."BET FN Destination No")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Destination No.';
            }
        }

        addafter("Shipment Date")
        {
            field("Collective Delivery"; Rec."BET FN Collective Delivery")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies if Collective Delivery is used.';
            }
            field("Customer Name"; Rec."BET FN Customer Name")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Customer Name.';
            }
            field("Ship-to Code"; Rec."BET FN Ship To Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Ship-to Code.';
            }
            field("Ship-to Name"; Rec."BET FN Ship To Name")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Ship-to Name.';
            }
            field("Ship-to Name 2"; Rec."BET FN Ship To Name 2")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Ship-to Name 2.';
                Visible = false;
            }
            field("Ship-to Address"; Rec."BET FN Ship To Address")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Ship-to Address.';
            }
            field("Ship-to Address 2"; Rec."BET FN Ship To Address 2")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Ship-to Address 2.';
                Visible = false;
            }
            field("Ship-to City"; Rec."BET FN Ship To City")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Ship-to City.';
            }
            field("Ship-to Contact"; Rec."BET FN Ship To Contact")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Ship-to Contact.';
                Visible = false;
            }
            field("Ship-to Post Code"; Rec."BET FN Ship To Posting Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Ship-to Post Code.';
            }
            field("Ship-to County"; Rec."BET FN Ship To County")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Ship-to County.';
                Visible = false;
            }
            field("Ship-to Country/Region Code"; Rec."BET FN Ship To Cntry Rgn Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Ship-to Country/Region Code.';
            }
        }

        addafter("Shipping Agent Code")
        {
            field("Shipping Agent Name"; Rec."BET FN Shipping Agent Name")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Shipping Agent Name.';
            }
        }

        addafter("Shipment Method Code")
        {
            field("Shipment Method Description"; Rec."BET FN Shipment Method Desc")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Shipment Method Description.';
            }
            field("Payment Terms Code"; Rec."BET FN Payment Terms Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Payment Terms Code.';
            }
            field("Payment Method Code"; Rec."BET FN Payment Method Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Payment Method Code.';
            }
            field("Currency Code"; Rec."BET FN Currency Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Currency Code.';
            }
            field("Pickinglist Printed"; Rec."BET FN Picking List Printed")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies if the Pickinglist was printed.';
            }
            field("First Printdate Pickinglist"; Rec."BET FN First Print D Pickg Lt")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the first printing date of the Pickinglist.';
            }
            field("Per Order one Whs.Shipment"; Rec."BET FN Per Order One Whse Shpt")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies that a warehouse shipment contains only lines from a single sales order and not from multiple sales orders.';
            }
            field("Charge forward"; Rec."BET FN Charge Forward")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies if the Charge is forwarded.';
            }
            field("No. Printed"; Rec."BET FN No Printed")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the number of prints.';
                BlankZero = true;
            }
            field("Total Quantity Outstanding"; Rec."BET FN Total Quantity Outstd")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Total Quantity Outstanding.';
                BlankZero = true;
                DecimalPlaces = 0 : 2;
            }
            field("Total Amount"; Rec."BET FN Total Amount")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Total Amount.';
                BlankZero = true;
            }
            field("Total Amount (LCY)"; Rec."BET FN Total Amount LCY")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Total Amount (LCY).';
                BlankZero = true;
            }
            field("Allocation Document No."; Rec."BET FN Allocation Document No")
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
                Promoted = true;
                PromotedCategory = Process;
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
                Promoted = true;
                PromotedCategory = Process;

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
            group(Print)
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

    var
        DeliveryStatus_G: Decimal;
        [InDataSet]
        StatusAttention_G: Boolean;
}
