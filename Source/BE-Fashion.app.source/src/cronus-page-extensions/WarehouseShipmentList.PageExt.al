pageextension 5079236 "Warehouse Shipment List Ext" extends "Warehouse Shipment List"
{
    layout
    {
        addafter("No.")
        {
            field(Blocked; Blocked)
            {
            }
            field("Prepayment Necessary"; "Prepayment Necessary")
            {
            }
            field("Advance Prepayments"; "Advance Prepayments")
            {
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
            }
            field("Destination No."; "Destination No.")
            {
            }
        }

        addafter("Shipment Date")
        {
            field("Collective Delivery"; "Collective Delivery")
            {
            }
            field("Ship. Consolidation No."; "Ship. Consolidation No.")
            {
                Editable = false;
            }
            field("Customer Name"; "Customer Name")
            {
            }
            field("Ship-to Code"; "Ship-to Code")
            {
            }
            field("Ship-to Name"; "Ship-to Name")
            {
            }
            field("Ship-to Name 2"; "Ship-to Name 2")
            {
                Visible = false;
            }
            field("Ship-to Address"; "Ship-to Address")
            {
            }
            field("Ship-to Address 2"; "Ship-to Address 2")
            {
                Visible = false;
            }
            field("Ship-to City"; "Ship-to City")
            {
            }
            field("Ship-to Contact"; "Ship-to Contact")
            {
                Visible = false;
            }
            field("Ship-to Post Code"; "Ship-to Post Code")
            {
            }
            field("Ship-to County"; "Ship-to County")
            {
                Visible = false;
            }
            field("Ship-to Country/Region Code"; "Ship-to Country/Region Code")
            {
            }
        }

        addafter("Shipping Agent Code")
        {
            field("Shipping Agent Name"; "Shipping Agent Name")
            {
            }
        }

        addafter("Shipment Method Code")
        {
            field("Shipment Method Description"; "Shipment Method Description")
            {
            }
            field("Payment Terms Code"; "Payment Terms Code")
            {
            }
            field("Payment Method Code"; "Payment Method Code")
            {
            }
            field("Currency Code"; "Currency Code")
            {
            }
            field("Pickinglist Printed"; "Pickinglist Printed")
            {
            }
            field("First Printdate Pickinglist"; "First Printdate Pickinglist")
            {
            }
            field("Per Order one Whs.Shipment"; "Per Order one Whs.Shipment")
            {
            }
            field("Charge forward"; "Charge forward")
            {
            }
            field("No. Printed"; "No. Printed")
            {
                BlankZero = true;
            }
            field("Total Quantity Outstanding"; "Total Quantity Outstanding")
            {
                BlankZero = true;
                DecimalPlaces = 0 : 2;
            }
            field("Total Amount"; "Total Amount")
            {
                BlankZero = true;
            }
            field("Total Amount (LCY)"; "Total Amount (LCY)")
            {
                BlankZero = true;
            }
            field("Allocation Document No."; "Allocation Document No.")
            {
                Visible = false;
            }
            field("Scan Started"; "Scan Started")
            {
            }
            field("Scan Complete"; "Scan Complete")
            {
            }
            field("2 Step Multip. Whse. Act. Doc."; "2 Step Multip. Whse. Act. Doc.")
            {
                Editable = false;
            }
            field("2 Step Multip. P. W. Act. Doc."; "2 Step Multip. P. W. Act. Doc.")
            {
                Editable = false;
            }
            field("2 Step Multip. Pick From Bin"; "2 Step Multip. Pick From Bin")
            {
                Editable = false;
            }
            field("1 Step Multip. Doc. No."; "1 Step Multip. Doc. No.")
            {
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
                Caption = 'Re&lease (Selection)';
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
                Caption = 'Re&open (Selection)';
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
                    Caption = 'Picking Document';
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
