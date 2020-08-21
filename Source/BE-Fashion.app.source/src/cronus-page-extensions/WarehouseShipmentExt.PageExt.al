pageextension 5079235 "Warehouse Shipment Ext" extends "Warehouse Shipment"
{
    layout
    {
        addafter(Status)
        {
            field("Destination No."; "Destination No.")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Destination No.';
            }
            field("Customer Name"; "Customer Name")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Customer Name.';
            }
        }

        addafter("Sorting Method")
        {
            field("Per Order one Whs.Shipment"; "Per Order one Whs.Shipment")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies that a warehouse shipment contains only lines from a single sales order and not from multiple sales orders.';
                Editable = false;
            }
            field("Charge forward"; "Charge forward")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies if the Charge is forwarded.';
                Editable = false;
            }
            field("Customer Block Reason Code"; "Customer Block Reason Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Customer Block Reason Code.';
                Editable = false;
                Importance = Additional;
            }
            field("Customer Block Reason Descript"; "Customer Block Reason Descript")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Customer Block Reason Description.';
            }
        }

        addafter(WhseShptLines)
        {
            group(Shipmentaddress)
            {
                Caption = 'Shipmentaddress';
                field("Ship-to Name"; "Ship-to Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to Name.';
                    Editable = false;
                }
                field("Ship-to Name 2"; "Ship-to Name 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to Name 2.';
                    Editable = false;
                }
                field("Ship-to Address"; "Ship-to Address")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to Address.';
                    Editable = false;
                }
                field("Ship-to Address 2"; "Ship-to Address 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to Address 2.';
                    Editable = false;
                }
                field("Ship-to Contact"; "Ship-to Contact")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to Contact.';
                    Editable = false;
                }
                field("Ship-to Post Code"; "Ship-to Post Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to Post Code.';
                    Editable = false;
                }
                field("Ship-to City"; "Ship-to City")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to City.';
                    Editable = false;
                }
                field("Ship-to County"; "Ship-to County")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to County.';
                    Editable = false;
                }
                field("Ship-to Country/Region Code"; "Ship-to Country/Region Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to Country/Region Code.';
                    Editable = false;
                }
            }
        }

        addfirst(Shipping)
        {
            field("Ship. Consolidation No."; "Ship. Consolidation No.")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Shipping Consolidation No.';
                Editable = false;
            }
        }

        modify("Shipping Agent Code")
        {
            ShowMandatory = true;
        }

        addafter("Shipment Method Code")
        {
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
                Editable = false;
            }
            field("Collective Delivery"; "Collective Delivery")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies if Collective Delivery is used.';
                Editable = false;
            }
            group("1 Step Multipicking")
            {
                Caption = '1 Step Multipicking';
                field("1 Step Multip. Doc. No."; "1 Step Multip. Doc. No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the "1 Step Multip. Doc. No.".';
                }
            }
            group("2 Step Multipicking")
            {
                Caption = '2 Step Multipicking';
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
            }
        }

        addafter(Shipping)
        {
            group(Prepayment)
            {
                Caption = 'Prepayment';
                field("Prepayment Necessary"; "Prepayment Necessary")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if a prepayment is necessary.';
                    Editable = false;
                }
                field("Prepayment Invoice Posted"; "Prepayment Invoice Posted")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the prepayment invoice was posted.';
                    Editable = false;
                }
                field("Prepayment Invoice No."; "Prepayment Invoice No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Prepayment Invoice No.';
                }
                field("Prepayment Cr. Memo Posted"; "Prepayment Cr. Memo Posted")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the the prepayment Credit Memo was posted.';
                    Editable = false;
                }
                field("Prepayment Cr. Memo No."; "Prepayment Cr. Memo No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Prepayment Cr. Memo No.';
                }
                field("Advance Prepayments"; "Advance Prepayments")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies whether the prepayment has been made.';
                }
                field("Advance Prepayments from"; "Advance Prepayments from")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies who made the prepayment.';
                    Editable = false;
                }
                field("Advance Prepayments at"; "Advance Prepayments at")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies when the prepayment has been made.';
                    Editable = false;
                }
            }
            group(Information)
            {
                Caption = 'Information';
                field("Total Quantity"; "Total Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Total Quantity.';
                }
                field("Total Qty. To Ship"; "Total Qty. To Ship")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the total quantity that will be shipped.';
                }
                field("Total Qty. Shipped"; "Total Qty. Shipped")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the total quantity that is shipped.';
                }
                field("Pickinglist Printed"; "Pickinglist Printed")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the Pickinglist was printed.';
                    Editable = false;
                }
                field("First Printdate Pickinglist"; "First Printdate Pickinglist")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the first printing date of the Pickinglist.';
                    Editable = false;
                }
                field("No. Printed"; "No. Printed")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of prints.';
                    Editable = false;
                }
            }
            group("Credit Limit")
            {
                Caption = 'Credit Limit';
                field("Credit Limit Exceeding %"; "Credit Limit Exceeding %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Credit Limit Exceeding %.';
                }
                field("Due Balance"; "Due Balance")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies "Due Balance".';
                }
                field(Blocked; Blocked)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the warehouse shipment is blocked.';
                }
            }
            group(MDE)
            {
                Caption = 'MDE';
                field("Shipping No. Series"; "Shipping No. Series")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipping No. Series.';
                    Importance = Additional;
                }
                field("Shipping No."; "Shipping No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipping No.';
                    Editable = false;
                }
                field("Zone for Picking"; "Zone for Picking")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Zone for Picking.';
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
            }
        }

        addfirst(factboxes)
        {
            part(Control5079227; "Item Picture Part")
            {
                ApplicationArea = All;
                Provider = WhseShptLines;
                SubPageLink = "No." = FIELD("Item No.");
                Visible = true;
            }
            part(Control5079228; "Item Replenishment FactBox")
            {
                ApplicationArea = All;
                Provider = WhseShptLines;
                SubPageLink = "No." = FIELD("Item No.");
                Visible = true;
            }
        }
    }

    actions
    {
        modify(List)
        {
            ShortcutKey = 'Shift+Ctrl+L';
        }

        addafter(List)
        {
            action(Statistics)
            {
                ApplicationArea = All;
                Caption = 'Statistics';
                Tooltip = 'Statistics';
                Image = Statistics;
                Promoted = true;
                PromotedCategory = Process;
                ShortCutKey = 'F7';

                trigger OnAction()
                var
                    WhseDocStatistics_LP: Page "Whse. Doc. Statistics";
                begin
                    WhseDocStatistics_LP.CallCalculateValues("No.", Database::"Warehouse Shipment Header");
                    WhseDocStatistics_LP.RunModal();
                end;
            }
        }

        addafter("Posted &Whse. Shipments")
        {
            action(Packages)
            {
                ApplicationArea = All;
                Caption = 'Packages';
                Tooltip = 'Packages';
                Image = ShowList;
                RunObject = Page "Package List";
                RunPageLink = "Shipment No." = FIELD("No.");
                RunPageView = SORTING("Shipment No.");
            }
            action("Label Print Jobs")
            {
                ApplicationArea = All;
                Caption = 'Label Print Jobs';
                Description = 'FN,LPJ';
                Image = PrintChecklistReport;
                RunObject = Page "Label Print Jobs";
                RunPageLink = "Source Type" = CONST(7320),
                                  "Source No." = FIELD("No.");
                ToolTip = 'Shows all label print jobs that were created from this warehouse shipment.';
            }
            action("Whse. Additional Costs")
            {
                ApplicationArea = All;
                Caption = 'Whse. Additional Costs';
                Tooltip = 'Whse. Additional Costs';
                Image = ViewPage;
                RunObject = Page "Whse. Additional Costs";
                RunPageLink = "Warehouse Shipment No." = FIELD("No.");
            }
        }

        addafter("&Shipment")
        {
            group(Customer)
            {
                Caption = 'Customer';
                action(Comment)
                {
                    ApplicationArea = All;
                    Caption = 'Comment';
                    Image = ViewComments;
                    RunObject = Page "Comment Sheet";
                    RunPageLink = "Table Name" = CONST(Customer),
                                  "No." = FIELD("Destination No.");
                    ToolTip = 'Comment';
                }
            }
        }

        addafter(Action17)
        {
            action("Propose quantities for manual package")
            {
                ApplicationArea = All;
                Caption = 'Propose quantities for manual package';
                Tooltip = 'Propose quantities for manual package';
                Ellipsis = true;
                Image = NewItem;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    ScanMgt_LC: Codeunit "General Scan Mgt.";
                begin
                    Clear(ScanMgt_LC);
                    ScanMgt_LC.PropposalQtyManualPackage(Rec, true);
                end;
            }
            action("Create manual Package")
            {
                ApplicationArea = All;
                Caption = 'Create manual Package';
                Tooltip = 'Create manual Package';
                Ellipsis = true;
                Image = NewItem;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    ScanMgt_LC: Codeunit "General Scan Mgt.";
                begin
                    Clear(ScanMgt_LC);
                    ScanMgt_LC.CreateManualPackage(Rec, true, true);
                end;
            }
        }

        addafter("Create Pick")
        {
            action("Create Label Print Jobs")
            {
                ApplicationArea = All;
                Caption = 'Create Label Print Jobs';
                Description = 'FN,LPJ';
                Image = PrintForm;
                ToolTip = 'One label print job per label type of the used items in the warehouse shipment will be created.';

                trigger OnAction()
                var
                    LabelPrintJobMgt_LC: Codeunit "Label Print Job Mgt.";
                begin
                    // beterna THK 20.04.20
                    LabelPrintJobMgt_LC.CreateLabelPrintJobFromWarehouseShipment(Rec, false, false, false, true);
                end;
            }
            action("%Calculate Credit Limit")
            {
                ApplicationArea = All;
                Caption = '%Calculate Credit Limit';
                Tooltip = '%Calculate Credit Limit';
                Image = CalculateCost;

                trigger OnAction()
                var
                    WhseShipmentReleFunctions_LC: Codeunit "Whse.-Shipment Rele. Functions";
                begin
                    WhseShipmentReleFunctions_LC.CheckCreditLimit_FN(Rec);
                end;
            }
            action("Create/Post Prepayment Invoice")
            {
                ApplicationArea = All;
                Caption = 'Create/Post Prepayment Invoice';
                Tooltip = 'Create/Post Prepayment Invoice';
                Image = PrepaymentPost;
                Promoted = true;

                trigger OnAction()
                var
                    PrepaymentFNMgt_LC: Codeunit "Prepayment FN Mgt.";
                begin
                    Clear(PrepaymentFNMgt_LC);
                    PrepaymentFNMgt_LC.CalculateandPostPrepaymentsSO(Rec, true);
                    CurrPage.Update(false);
                end;
            }
            action("Create/Post Prepayment Cr.Memo")
            {
                ApplicationArea = All;
                Caption = 'Create/Post Prepayment Cr.Memo';
                Tooltip = 'Create/Post Prepayment Cr.Memo';
                Image = PrepaymentPost;
                Promoted = true;

                trigger OnAction()
                var
                    PrepaymentFNMgt_LC: Codeunit "Prepayment FN Mgt.";
                begin
                    Clear(PrepaymentFNMgt_LC);
                    PrepaymentFNMgt_LC.CalculatePostPrepaymentsCRMemo(Rec, true);
                    CurrPage.Update(false);
                end;
            }
            action("Create Shipping Label")
            {
                ApplicationArea = All;
                Caption = 'Create Shipping Label';
                Tooltip = 'Create Shipping Label';
                Image = BarCode;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    SalMgt_LC: Codeunit "Ship. Ag. Label Mgt.";
                begin
                    SalMgt_LC.CreateShipment_WhseShipment(Rec, '', true);
                end;
            }
            action(SetCustomerBlockReason)
            {
                ApplicationArea = All;
                Caption = 'Set/modify customer block reason';
                Tooltip = 'Set/modify customer block reason';
                Image = VoidCheck;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    CustomerBlockReasonMgt_LC: Codeunit "Customer Block Reason Mgt.";
                begin
                    CustomerBlockReasonMgt_LC.CallChangeCustomerBlockOnWhseShpt(Rec);
                end;
            }
        }

        addafter("&Print")
        {
            action("Picking Document")
            {
                ApplicationArea = All;
                Caption = 'Picking Document';
                Tooltip = 'Picking Document';
                Image = PrintForm;
                Promoted = true;
                PromotedCategory = Category7;

                trigger OnAction()
                var
                    WhsShipHeader_LT: Record "Warehouse Shipment Header";
                    PickingDocument_LR: Report "Picking Document FN";
                begin
                    Clear(WhsShipHeader_LT);
                    Clear(PickingDocument_LR);
                    WhsShipHeader_LT.SetRange("No.", "No.");
                    PickingDocument_LR.SetTableView(WhsShipHeader_LT);
                    PickingDocument_LR.RunModal();
                end;
            }
            action("Delivery Information")
            {
                ApplicationArea = All;
                Caption = 'Delivery Information';
                Tooltip = 'Delivery Information';
                Image = PrintForm;
                Promoted = true;
                PromotedCategory = Category7;

                trigger OnAction()
                var
                    WhsShipHeader_LT: Record "Warehouse Shipment Header";
                    DeliveryInformation_LR: Report "Whs.Ship. Delivery Inf. FN";
                begin
                    WhsShipHeader_LT.Reset();
                    WhsShipHeader_LT.SetRange("No.", "No.");
                    DeliveryInformation_LR.SetTableView(WhsShipHeader_LT);
                    DeliveryInformation_LR.RunModal();
                end;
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
                            NotAllocOrdersDueLCY_L) * 100;
        StatusAttention_G := Status = Status::Open;
    end;

    var
        DeliveryStatus_G: Decimal;
        [InDataSet]
        StatusAttention_G: Boolean;
}
