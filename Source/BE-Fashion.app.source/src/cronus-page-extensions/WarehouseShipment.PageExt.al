pageextension 5079235 "Warehouse Shipment Ext" extends "Warehouse Shipment"
{
    layout
    {
        addafter(Status)
        {
            field("Destination No."; "Destination No.")
            {
            }
            field("Customer Name"; "Customer Name")
            {
            }
        }

        addafter("Sorting Method")
        {
            field("Per Order one Whs.Shipment"; "Per Order one Whs.Shipment")
            {
                Editable = false;
            }
            field("Charge forward"; "Charge forward")
            {
                Editable = false;
            }
            field("Customer Block Reason Code"; "Customer Block Reason Code")
            {
                Editable = false;
                Importance = Additional;
            }
            field("Customer Block Reason Descript"; "Customer Block Reason Descript")
            {
            }
        }

        addafter(WhseShptLines)
        {
            group(Shipmentaddress)
            {
                Caption = 'Shipmentaddress';
                field("Ship-to Name"; "Ship-to Name")
                {
                    Editable = false;
                }
                field("Ship-to Name 2"; "Ship-to Name 2")
                {
                    Editable = false;
                }
                field("Ship-to Address"; "Ship-to Address")
                {
                    Editable = false;
                }
                field("Ship-to Address 2"; "Ship-to Address 2")
                {
                    Editable = false;
                }
                field("Ship-to Contact"; "Ship-to Contact")
                {
                    Editable = false;
                }
                field("Ship-to Post Code"; "Ship-to Post Code")
                {
                    Editable = false;
                }
                field("Ship-to City"; "Ship-to City")
                {
                    Editable = false;
                }
                field("Ship-to County"; "Ship-to County")
                {
                    Editable = false;
                }
                field("Ship-to Country/Region Code"; "Ship-to Country/Region Code")
                {
                    Editable = false;
                }
            }
        }

        addfirst(Shipping)
        {
            field("Ship. Consolidation No."; "Ship. Consolidation No.")
            {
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
            }
            field("Payment Method Code"; "Payment Method Code")
            {
            }
            field("Currency Code"; "Currency Code")
            {
                Editable = false;
            }
            field("Collective Delivery"; "Collective Delivery")
            {
                Editable = false;
            }
            group("1 Step Multipicking")
            {
                Caption = '1 Step Multipicking';
                field("1 Step Multip. Doc. No."; "1 Step Multip. Doc. No.")
                {
                }
            }
            group("2 Step Multipicking")
            {
                Caption = '2 Step Multipicking';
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
            }
        }

        addafter(Shipping)
        {
            group(Prepayment)
            {
                Caption = 'Prepayment';
                field("Prepayment Necessary"; "Prepayment Necessary")
                {
                    Editable = false;
                }
                field("Prepayment Invoice Posted"; "Prepayment Invoice Posted")
                {
                    Editable = false;
                }
                field("Prepayment Invoice No."; "Prepayment Invoice No.")
                {
                }
                field("Prepayment Cr. Memo Posted"; "Prepayment Cr. Memo Posted")
                {
                    Editable = false;
                }
                field("Prepayment Cr. Memo No."; "Prepayment Cr. Memo No.")
                {
                }
                field("Advance Prepayments"; "Advance Prepayments")
                {
                }
                field("Advance Prepayments from"; "Advance Prepayments from")
                {
                    Editable = false;
                }
                field("Advance Prepayments at"; "Advance Prepayments at")
                {
                    Editable = false;
                }
            }
            group(Information)
            {
                Caption = 'Information';
                field("Total Quantity"; "Total Quantity")
                {
                }
                field("Total Qty. To Ship"; "Total Qty. To Ship")
                {
                }
                field("Total Qty. Shipped"; "Total Qty. Shipped")
                {
                }
                field("Pickinglist Printed"; "Pickinglist Printed")
                {
                    Editable = false;
                }
                field("First Printdate Pickinglist"; "First Printdate Pickinglist")
                {
                    Editable = false;
                }
                field("No. Printed"; "No. Printed")
                {
                    Editable = false;
                }
            }
            group("Credit Limit")
            {
                Caption = 'Credit Limit';
                field("Credit Limit Exceeding %"; "Credit Limit Exceeding %")
                {
                }
                field("Due Balance"; "Due Balance")
                {
                }
                field(Blocked; Blocked)
                {
                }
            }
            group(MDE)
            {
                Caption = 'MDE';
                field("Shipping No. Series"; "Shipping No. Series")
                {
                    Importance = Additional;
                }
                field("Shipping No."; "Shipping No.")
                {
                    Editable = false;
                }
                field("Zone for Picking"; "Zone for Picking")
                {
                }
                field("Scan Started"; "Scan Started")
                {
                }
                field("Scan Complete"; "Scan Complete")
                {
                }
            }
        }

        addfirst(factboxes)
        {
            part(Control5079227; "Item Picture Part")
            {
                Provider = WhseShptLines;
                SubPageLink = "No." = FIELD("Item No.");
                Visible = true;
            }
            part(Control5079228; "Item Replenishment FactBox")
            {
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
                Caption = 'Statistics';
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
                Caption = 'Packages';
                Image = ShowList;
                RunObject = Page "Package List";
                RunPageLink = "Shipment No." = FIELD("No.");
                RunPageView = SORTING("Shipment No.");
            }
            action(Printjob)
            {
                Caption = 'Printjob';
                Image = ShowList;
                RunObject = Page "Printjob List";
                RunPageLink = "Document Type" = CONST("Whs. Shipment"),
                                  "Source Document No." = FIELD("No.");
                RunPageView = SORTING("No.");
            }
            action("Whse. Additional Costs")
            {
                Caption = 'Whse. Additional Costs';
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
                Caption = 'Propose quantities for manual package';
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
                Caption = 'Create manual Package';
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
            action("Create printjob")
            {
                Caption = 'Create printjob';
                Image = CreateDocument;
                Promoted = true;
                PromotedCategory = Category6;

                trigger OnAction()
                var
                    PrintJobHeader_LT: Record Printjob;
                    CreatePrintJob_LC: Codeunit "Create Printjob";
                    CreateLabelsQst: Label 'Would you like to create labels for whs. shipment %1?', Comment = '%1';
                    PrintjobCreatedMsg: Label 'Printjob %1 created.', Comment = '%1';
                begin
                    if not Confirm(StrSubstNo(CreateLabelsQst, "No.")) then
                        exit;

                    Clear(CreatePrintJob_LC);
                    CreatePrintJob_LC.PrintjobFromWhsShipment(PrintJobHeader_LT, Rec);
                    PrintJobHeader_LT.Reset();
                    PrintJobHeader_LT.SetRange("Document Type", PrintJobHeader_LT."Document Type"::"Whs. Shipment");
                    PrintJobHeader_LT.SetRange("Source Document No.", "No.");
                    if not PrintJobHeader_LT.IsEmpty() then
                        Message(PrintjobCreatedMsg, PrintJobHeader_LT."No.");
                end;
            }
            action("%Calculate Credit Limit")
            {
                Caption = '%Calculate Credit Limit';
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
                Caption = 'Create/Post Prepayment Invoice';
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
                Caption = 'Create/Post Prepayment Cr.Memo';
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
                Caption = 'Create Shipping Label';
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
                Caption = 'Set/modify customer block reason';
                Image = VoidCheck;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    CustomerBlockReasonMgt_LC: Codeunit "Customer Block Reason Mgt.";
                begin
                    CustomerBlockReasonMgt_LC.OnWhseShptChangeBlockReason_FN(Rec);
                end;
            }
        }

        addafter("&Print")
        {
            action("Picking Document")
            {
                Caption = 'Picking Document';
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
                Caption = 'Delivery Information';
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
