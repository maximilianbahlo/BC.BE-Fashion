pageextension 5079236 "Warehouse Shipment List Ext" extends "Warehouse Shipment List"
{
    layout
    {
        addafter("No.")
        {
            field(Blocked; Blocked)
            {
                ApplicationArea = All;
                Tooltip = 'Specifies if the warehouse shipment is blocked.';
            }
            field("Prepayment Necessary"; "Prepayment Necessary")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies if a prepayment is necessary.';
            }
            field("Advance Prepayments"; "Advance Prepayments")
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
            field("Zone for Picking"; "Zone for Picking")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Zone for Picking.';
            }
            field("Destination No."; "Destination No.")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Destination No.';
            }
        }

        addafter("Shipment Date")
        {
            field("Collective Delivery"; "Collective Delivery")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies if Collective Delivery is used.';
            }
            field("Ship. Consolidation No."; "Ship. Consolidation No.")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Shipping Consolidation No.';
                Editable = false;
            }
            field("Customer Name"; "Customer Name")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Customer Name.';
            }
            field("Ship-to Code"; "Ship-to Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Ship-to Code.';
            }
            field("Ship-to Name"; "Ship-to Name")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Ship-to Name.';
            }
            field("Ship-to Name 2"; "Ship-to Name 2")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Ship-to Name 2.';
                Visible = false;
            }
            field("Ship-to Address"; "Ship-to Address")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Ship-to Address.';
            }
            field("Ship-to Address 2"; "Ship-to Address 2")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Ship-to Address 2.';
                Visible = false;
            }
            field("Ship-to City"; "Ship-to City")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Ship-to City.';
            }
            field("Ship-to Contact"; "Ship-to Contact")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Ship-to Contact.';
                Visible = false;
            }
            field("Ship-to Post Code"; "Ship-to Post Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Ship-to Post Code.';
            }
            field("Ship-to County"; "Ship-to County")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Ship-to County.';
                Visible = false;
            }
            field("Ship-to Country/Region Code"; "Ship-to Country/Region Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Ship-to Country/Region Code.';
            }
        }

        addafter("Shipping Agent Code")
        {
            field("Shipping Agent Name"; "Shipping Agent Name")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Shipping Agent Name.';
            }
        }

        addafter("Shipment Method Code")
        {
            field("Shipment Method Description"; "Shipment Method Description")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Shipment Method Description.';
            }
            field("Payment Terms Code"; "Payment Terms Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Payment Terms Code.';
            }
            field("Payment Method Code"; "Payment Method Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Payment Method Code.';
            }
            field("Currency Code"; "Currency Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Currency Code.';
            }
            field("Pickinglist Printed"; "Pickinglist Printed")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies if the Pickinglist was printed.';
            }
            field("First Printdate Pickinglist"; "First Printdate Pickinglist")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the first printing date of the Pickinglist.';
            }
            field("Per Order one Whs.Shipment"; "Per Order one Whs.Shipment")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies that a warehouse shipment contains only lines from a single sales order and not from multiple sales orders.';
            }
            field("Charge forward"; "Charge forward")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies if the Charge is forwarded.';
            }
            field("No. Printed"; "No. Printed")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the number of prints.';
                BlankZero = true;
            }
            field("Total Quantity Outstanding"; "Total Quantity Outstanding")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Total Quantity Outstanding.';
                BlankZero = true;
                DecimalPlaces = 0 : 2;
            }
            field("Total Amount"; "Total Amount")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Total Amount.';
                BlankZero = true;
            }
            field("Total Amount (LCY)"; "Total Amount (LCY)")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Total Amount (LCY).';
                BlankZero = true;
            }
            field("Allocation Document No."; "Allocation Document No.")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Allocation Document No.';
                Visible = false;
            }
            field("Scan Started"; "Scan Started")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies if the scan is started.';
            }
            field("Scan Complete"; "Scan Complete")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies if the scan is finished.';
            }
            field("2 Step Multip. Whse. Act. Doc."; "2 Step Multip. Whse. Act. Doc.")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the "2 Step Multip. Whse. Act. Doc.".';
                Editable = false;
            }
            field("2 Step Multip. P. W. Act. Doc."; "2 Step Multip. P. W. Act. Doc.")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the "2 Step Multip. P. W. Act. Doc.".';
                Editable = false;
            }
            field("2 Step Multip. Pick From Bin"; "2 Step Multip. Pick From Bin")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the "2 Step Multip. Pick From Bin".';
                Editable = false;
            }
            field("1 Step Multip. Doc. No."; "1 Step Multip. Doc. No.")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the "1 Step Multip. Doc. No.".';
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
            action("Re&lease (Selection)")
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
                    WhseShipmentReleFunctions_LC: Codeunit "Whse.-Shipment Rele. Functions";
                begin
                    CurrPage.SetSelectionFilter(WarehouseShipmentHeader_LT);
                    WhseShipmentReleFunctions_LC.ReleaseWhsShipmInBatch_FN(WarehouseShipmentHeader_LT, true);
                    CurrPage.Update(true);
                end;
            }
            action("Re&open (Selection)")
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
                    WhseShipmentReleFunctions_LC: Codeunit "Whse.-Shipment Rele. Functions";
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
                action("Picking Document")
                {
                    ApplicationArea = All;
                    Caption = 'Picking Document';
                    Tooltip = 'Picking Document';
                    Image = Print;

                    trigger OnAction()
                    var
                        WhsShipHeader_LT: Record "Warehouse Shipment Header";
                        PickingDocument_LR: Report "Picking Document FN";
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
        WhseShpmtHeaderFunctions_LC: Codeunit "Whse. Shpmt. Header Functions";
        TotalOrderAmtLCY_L: Decimal;
        TotalOrderAmtWorkdateLCY_L: Decimal;
        OtherAllocatedAmtLCY_L: Decimal;
        NotAllocOrdersDueLCY_L: Decimal;
    begin
        DeliveryStatus_G := WhseShpmtHeaderFunctions_LC.CalcDeliveryStatus_FN(Rec, TotalOrderAmtLCY_L, TotalOrderAmtWorkdateLCY_L, OtherAllocatedAmtLCY_L,
                            NotAllocOrdersDueLCY_L) * 10000;
        StatusAttention_G := (Status = Status::Open);
    end;

    var
        DeliveryStatus_G: Decimal;
        [InDataSet]
        StatusAttention_G: Boolean;
}
