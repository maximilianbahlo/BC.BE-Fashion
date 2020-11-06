/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5079400 "Sales Order Ext" extends "Sales Order"
{
    // beterna SKe 27.02.2020 AttachmentPreviewPart mit ItemPicturePart ersetzt. Client crashed sonst in BC15.
    layout
    {
        modify("No.")
        {
            Importance = Promoted;
        }

        modify(Status)
        {
            Importance = Standard;
        }

        addafter("No.")
        {
            field("Order Type (variable)"; "Order Type (variable)")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Order Type (variable).';
                Importance = Promoted;
            }
        }

        modify("Sell-to Customer No.")
        {
            ShowMandatory = true;

            trigger OnAssistEdit()
            var
                CustomerSearch_LP: Page "Customer Search";
            begin
                // BEDAV USC 24.07.14..
                CustomerSearch_LP.LookupMode(true);
                if CustomerSearch_LP.RunModal() = Action::LookupOK then
                    Validate("Sell-to Customer No.", CustomerSearch_LP.GetSelectedCustomerNo());
                CurrPage.Update(true);
                // ..BEDAV USC 24.07.14
            end;
        }

        modify("Sell-to Customer Name")
        {
            Importance = Promoted;
            QuickEntry = false;
        }

        addafter("Sell-to Customer Name")
        {
            field("Sell-to Customer Name 2"; "Sell-to Customer Name 2")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Sell-to Customer Name 2.';
                Importance = Additional;
            }
        }

        modify("Document Date")
        {
            QuickEntry = false;
        }

        addafter("Document Date")
        {
            field(Priority; Priority)
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Priority.';
            }
            field("Order Season"; "Order Season")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Order Season.';
            }
            field("Block Order"; "Block Order")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies if the sales order is a Block Order.';
            }
            field("Per Order one Whs.Shipment"; "Per Order one Whs.Shipment")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies that a warehouse shipment contains only lines from a single sales order and not from multiple sales orders.';
            }
        }

        modify("Posting Date")
        {
            QuickEntry = false;
        }

        addafter("Payment Terms Code")
        {
            field("Payment Terms Description"; "Payment Terms Description")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Payment Terms Description.';
            }
        }

        addafter("Payment Method Code")
        {
            field("Payment Method Description"; "Payment Method Description")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Payment Method Description.';
            }
        }

        addafter("Work Description")
        {
            group("Fast Entry")
            {
                Caption = 'Fast Entry';
                field(FastEntry; ItemNo2_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';
                    Caption = 'Item No.  (alt. Nr.2)  Fast entry';

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        Item_LT: Record Item;
                    begin
                        if Page.RunModal(0, Item_LT) = Action::LookupOK then
                            ItemNo2_G := Item_LT."No. 2";
                        DoFastEntry();
                    end;

                    trigger OnValidate()
                    begin
                        DoFastEntry();
                    end;
                }
            }
        }

        addlast("Invoice Details")
        {
            field("Customer Price Group"; "Customer Price Group")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Customer Price Group.';
            }
        }

        addafter("Shipment Method Code")
        {
            field("Shipment Method Description"; "Shipment Method Description")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Shipment Method Description.';
            }
        }

        addfirst(Control82)
        {
            field("Bill-to Customer No."; "Bill-to Customer No.")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Bill-to Customer No.';
                Importance = Promoted;

                trigger OnValidate()
                begin
                    CurrPage.Update();
                end;
            }
        }

        addafter("Bill-to Name")
        {
            field("Bill-to Name 2"; "Bill-to Name 2")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Bill-to Name 2.';
                Importance = Additional;
            }
        }

        modify("Shipping Advice")
        {
            Importance = Promoted;
        }

        addlast("Shipping and Billing")
        {
            field("Collective Delivery"; "Collective Delivery")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies if Collective Delivery is used.';
            }
            group(Transfer)
            {
                Caption = 'Transfer';
                field("Transfer Customer"; "Transfer Customer")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the customer is a transfer customer.';
                }
                field("Transfer Cust. Location Code"; "Transfer Cust. Location Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Code of the Transfer Customer.';
                }
            }
        }

        addlast("Foreign Trade")
        {
            field("Language Code"; "Language Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Language Code.';
            }
        }

        addlast(content)
        {
            group("Miscal.")
            {
                Caption = 'Miscal.';
                field("Customer Type"; "Customer Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Customer Type.';
                }
                field("Business Type"; "Business Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Business Type.';
                }
                field("Agent No."; "Agent No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Agent No.';
                }
                field("Option Order"; "Option Order")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the document is an Option Order.';
                }
                field("Option Order End Date"; "Option Order End Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the ending date of the Option Order.';
                }
                field("Only One Shipment allowed"; "Only One Shipment allowed")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if only a single sales shipment is allowed for this sales order.';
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
                field("Supplier Condition"; "Supplier Condition")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Supplier Condition.';
                }
                field("Discount Type"; "Discount Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Discount Type.';
                }
                field("1. Discount %"; "1. Discount %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 1. Discount %.';
                }
                field("2. Discount %"; "2. Discount %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 2. Discount %.';
                }
                field("3. Discount %"; "3. Discount %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 3. Discount %.';
                }
                field("4. Discount %"; "4. Discount %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 4. Discount %.';
                }
                field("5. Discount %"; "5. Discount %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 5. Discount %.';
                }
                field("Whole Discount %"; "Whole Discount %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Whole Discount %.';
                }
            }
            group("Item Scan")
            {
                Caption = 'Item Scan';
                field(OpenMatrix_G; OpenMatrix_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the matrix will be opened.';
                    Caption = 'Open Matrix';

                    trigger OnValidate()
                    begin
                        if OpenMatrix_G then
                            Cancel_G := false;
                    end;
                }
                field(ScannFieldFocusHandler; Barcode_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Scannfeld.';
                    Caption = 'Scannfeld';

                    trigger OnValidate()
                    var
                        BarcodeScanMgt_LC: Codeunit "Barcode Scan Mgt.";
                        SalesHeaderFunctions_LC: Codeunit "Sales Header Functions";
                        Barcode_L: Code[20];
                    begin
                        if OpenMatrix_G then
                            Cancel_G := false;

                        Modify(true);
                        Barcode_L := Barcode_G;

                        BarcodeScanMgt_LC.SetOpenMatrix(OpenMatrix_G);
                        BarcodeScanMgt_LC.InsertSalesLineFromScanfield(Barcode_G, Rec, Cancel_G, '');

                        SalesHeaderFunctions_LC.GetLastScanInformation_FN(Rec, Barcode_L,
                                                  LastScanItemNo_G,
                                                  LastScanItemDescription_G,
                                                  LastScanSize_G,
                                                  LastScanColour_G,
                                                  LastScanColourText_G,
                                                  LastEAN_G,
                                                  QtyScannedLastSKU_G,
                                                  QtyTotalScanned_G);

                        Clear(Barcode_G);
                        Cancel_G := false;
                        CurrPage.Update(false);
                    end;
                }
                field(Cancel_G; Cancel_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the scanned item will be cancelled.';
                    Caption = 'Cancel';
                }
                group(Information)
                {
                    Caption = 'Information';
                    Editable = false;
                    field(LastScanItemNo_G; LastScanItemNo_G)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Item No.';
                        Caption = 'Itemno.';
                        Editable = false;
                    }
                    field(LastScanItemDescription_G; LastScanItemDescription_G)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the item description of the scanned item.';
                        Caption = 'Itemdescription';
                        Editable = false;
                    }
                    field("LastScanColour_G + '  ' + LastScanColourText_G"; LastScanColour_G + '  ' + LastScanColourText_G)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the colour of the scanned item.';
                        Caption = 'Colour';
                        Editable = false;
                    }
                    field(LastScanSize_G; LastScanSize_G)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the size of the scanned item.';
                        Caption = 'Size';
                        Editable = false;
                    }
                    field(LastEAN_G; LastEAN_G)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the EAN of the scanned item.';
                        Caption = 'Barcode';
                        Editable = false;
                    }
                    field(QtyScannedLastSKU_G; QtyScannedLastSKU_G)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the quantity of the scanned item.';
                        BlankZero = true;
                        Caption = 'Qty. last SKU scanned from User';
                        DecimalPlaces = 0 : 2;
                        Editable = false;
                    }
                    field(QtyTotalScanned_G; QtyTotalScanned_G)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the total scanned quantity.';
                        BlankZero = true;
                        Caption = 'Total Qty. scanned';
                        DecimalPlaces = 0 : 2;
                        Editable = false;
                    }
                }
            }
        }

        addfirst(factboxes)
        {
            // part(AttachmentPreviewPart; "Attachment Preview Part")
            // {
            //    ApplicationArea = All;
            //     Provider = SalesLines;
            //     SubPageLink = "Item Filter" = FIELD("No."),
            //                   "Colour Filter" = FIELD(Colour);
            // }
            part(ItemPicturePart; "Item Picture Part")
            {
                ApplicationArea = All;
                Provider = SalesLines;
                SubPageLink = "No." = FIELD("No.");
                SubPageView = SORTING("No.");
            }
        }
    }

    actions
    {
        addlast("O&rder")
        {
            action("Label Print Jobs")
            {
                ApplicationArea = All;
                Caption = 'Label Print Jobs';
                Description = 'FN,LPJ';
                Image = PrintChecklistReport;
                RunObject = Page "Label Print Jobs";
                RunPageLink = "Source Type" = CONST(36),
                                  "Source Subtype" = CONST(1),
                                  "Source No." = FIELD("No.");
                ToolTip = 'Shows all label print jobs that were created from this sales order.';
            }
            action("&External Procedures")
            {
                ApplicationArea = All;
                Caption = '&External Procedures';
                Tooltip = '&External Procedures';
                Image = ExternalDocument;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    FashionDocumentMgt_LC: Codeunit "Fashion Document Mgt.";
                    RecordRef_LRR: RecordRef;
                begin
                    // Fashion FDOC ...
                    RecordRef_LRR.GetTable(Rec);
                    FashionDocumentMgt_LC.EditFashionDocuments(RecordRef_LRR);
                    // ...Fashion FDOC
                end;
            }
        }

        modify(Invoices)
        {
            trigger OnBeforeAction()
            var
                AvailabilityCalcMgt_LC: Codeunit "Availability Calc. Mgt.";
            begin
                AvailabilityCalcMgt_LC.ShowSalesInvoicesFromOrder("No.");
            end;
        }

        modify("Warehouse Shipment Lines")
        {
            Promoted = true;
            PromotedCategory = Process;
        }

        addlast(Warehouse)
        {
            action("Posted Whs. Shipments")
            {
                ApplicationArea = All;
                Caption = 'Posted Whs. Shipments';
                Tooltip = 'Posted Whs. Shipments';
                Image = PostedShipment;

                trigger OnAction()
                var
                    AvailabilityCalcMgt_LC: Codeunit "Availability Calc. Mgt.";
                begin
                    AvailabilityCalcMgt_LC.ShowPostWhsShipFromOrder("No.");
                end;
            }
        }

        addafter(History)
        {
            group(Distribution)
            {
                Caption = 'Distribution';
                action("Distribution for this Order")
                {
                    ApplicationArea = All;
                    Caption = 'Distribution for this Order';
                    Tooltip = 'Distribution for this Order';
                    Image = Track;
                    Promoted = true;
                    PromotedCategory = Category4;
                    RunObject = Page "Distribution Order List";
                    RunPageLink = "Document Type" = CONST(Order),
                                  "Document No." = FIELD("No."),
                                  "Sell-to Customer No." = FIELD("Sell-to Customer No.");
                }
                action("Distribution &Shipment Dates")
                {
                    ApplicationArea = All;
                    Caption = 'Distribution &Shipment Dates';
                    Tooltip = 'Distribution &Shipment Dates';
                    Image = Calendar;

                    trigger OnAction()
                    var
                        DistributionHeader_LT: Record "Distribution Header Sale";
                        DistribForm_LP: Page "Distribution Shipment Date";
                    begin
                        Clear(DistribForm_LP);
                        Clear(DistributionHeader_LT);
                        DistributionHeader_LT.SetRange("Document Type", "Document Type");
                        DistributionHeader_LT.SetRange("Document No.", "No.");
                        DistributionHeader_LT.SetRange("Allocation Type", DistributionHeader_LT."Allocation Type"::Receivable);
                        DistribForm_LP.SetTableView(DistributionHeader_LT);
                        DistribForm_LP.Editable(false);
                        DistribForm_LP.Run();
                    end;
                }
                action("Distribution &Assigned Orders")
                {
                    ApplicationArea = All;
                    Caption = 'Distribution &Assigned Orders';
                    Tooltip = 'Distribution &Assigned Orders';
                    Image = View;
                    Promoted = true;
                    PromotedCategory = Category4;

                    trigger OnAction()
                    var
                        SalesHeader_LT: Record "Sales Header";
                        AssignedOrders_LP: Page "Distrib. Assigned Sales Orders";
                    begin
                        Clear(AssignedOrders_LP);
                        SalesHeader_LT := Rec;
                        SalesHeader_LT.SetRecFilter();
                        AssignedOrders_LP.SetTableView(SalesHeader_LT);
                        AssignedOrders_LP.LookupMode(true);
                        AssignedOrders_LP.Run();
                    end;
                }
                action(Action50000)
                {
                    ApplicationArea = All;
                    Caption = 'Distribution &Assigned Orders';
                    Tooltip = 'Distribution &Assigned Orders';
                    Image = View;
                    Promoted = true;
                    PromotedCategory = Category4;
                    RunObject = Page "Sales List";
                    RunPageLink = "Document Type" = FIELD("Document Type"),
                                  "Attached to Block Order No." = FIELD("No.");
                    RunPageMode = View;
                }
            }
            group(EDI)
            {
                Caption = 'EDI';
                action("OUT ORDRSP")
                {
                    ApplicationArea = All;
                    Caption = 'OUT ORDRSP';
                    Tooltip = 'OUT ORDRSP';
                    Image = View;
                    RunObject = Page "EDI Export Handler List";
                    RunPageLink = "Source Type" = CONST(36),
                                  "Source Subtype" = FIELD("Document Type"),
                                  "Source No." = FIELD("No."),
                                  "EDI Document Type" = CONST("OUT ORDRSP");
                }
            }
        }

        addlast(Approval)
        {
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
                    CustomerBlockReasonMgt_LC.CallChangeCustomerBlockOnSalesHeader(Rec);
                end;
            }
        }

        addlast("Create Purchase Document")
        {
            action("Create Purchase Orders (Special)")
            {
                ApplicationArea = All;
                Caption = 'Create Purchase Orders (Special)';
                Tooltip = 'Create Purchase Orders (Special)';
                Image = MakeOrder;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    CreatePurchOrderFromSalesOr_LC: Codeunit CreatePurchOrderFromSalesOrder;
                    CreatePurchaseOrderQst: Label 'Should for sales order %1 create purchase orders?', Comment = '%1';
                begin
                    if not Confirm(CreatePurchaseOrderQst, false, "No.") then
                        exit;
                    CreatePurchOrderFromSalesOr_LC.Run(Rec);
                end;
            }
        }

        addafter("Archive Document")
        {
            action("Create Label Print Job")
            {
                ApplicationArea = All;
                Caption = 'Create Label Print Job';
                Description = 'FN,LPJ';
                Image = PrintForm;
                ToolTip = 'One label print job per label type of the used items in the sales order will be created.';

                trigger OnAction()
                var
                    LabelPrintJobMgt_LC: Codeunit "Label Print Job Mgt.";
                begin
                    // beterna THK 20.04.20
                    LabelPrintJobMgt_LC.CreateLabelPrintJobFromSalesOrder(Rec, false, false, false, true);
                end;
            }
            action("Create Whs.Ship. (Pick.Prop.)")
            {
                ApplicationArea = All;
                Caption = 'Create Whs.Ship. (Pick.Prop.)';
                Tooltip = 'Create Whs.Ship. (Pick.Prop.)';
                Image = PickLines;

                trigger OnAction()
                var
                    PickingProposalMgt_LC: Codeunit "Picking Proposal Mgt.";
                begin
                    Clear(PickingProposalMgt_LC);
                    PickingProposalMgt_LC.CreatePickingPropFromSalesOrder(Rec, true, false, true);  // ShowWhseShipment,ReleaseWhsShipment,AskConfirm
                end;
            }
        }

        addafter(IncomingDocument)
        {
            action("Create &Keep in Stock Qties.")
            {
                ApplicationArea = All;
                Caption = 'Create &Keep in Stock Qties.';
                Tooltip = 'Create &Keep in Stock Qties.';
                Image = CreateForm;

                trigger OnAction()
                var
                    KeepInStockMgt_LC: Codeunit "Keep In Stock Mgt.";
                    CreateKeepInStockQtyQst: Label 'Would you like to create the keep in stock quantities?';
                begin
                    // Fashion BEDAV YB 29.11.2016 ...
                    if not Confirm(CreateKeepInStockQtyQst) then
                        exit;

                    KeepInStockMgt_LC.CreateKeepInStockQtyFromSalesOrder(Rec, true);
                    // ... Fashion BEDAV YB 29.11.2016
                end;
            }
            group("Put Quantity")
            {
                Caption = 'Put Quantity';
                Image = AutofillQtyToHandle;
                action("&Qty. to receive to Outstanding Qty.")
                {
                    ApplicationArea = All;
                    Caption = 'Put "&Qty. to receive" to "Outstanding Qty."';
                    Tooltip = 'Put "&Qty. to receive" to "Outstanding Qty."';
                    Image = Calculate;

                    trigger OnAction()
                    var
                        SalesLine_LT: Record "Sales Line";
                    begin
                        SalesLine_LT.Reset();
                        SalesLine_LT.SetRange("Document Type", "Document Type");
                        SalesLine_LT.SetRange("Document No.", "No.");
                        if SalesLine_LT.FindSet(true) then
                            repeat
                                SalesLine_LT.Validate("Qty. to Ship", SalesLine_LT."Outstanding Quantity");
                                SalesLine_LT.Modify();
                            until SalesLine_LT.Next() = 0;
                        CurrPage.Update();
                    end;
                }
                action("Put Qty. to &receive to Zero")
                {
                    ApplicationArea = All;
                    Caption = 'Put "Qty. to &receive" to Zero';
                    Tooltip = 'Put "Qty. to &receive" to Zero';
                    Image = Calculate;

                    trigger OnAction()
                    var
                        SalesLine_LT: Record "Sales Line";
                    begin
                        SalesLine_LT.Reset();
                        SalesLine_LT.SetRange("Document Type", "Document Type");
                        SalesLine_LT.SetRange("Document No.", "No.");
                        if SalesLine_LT.FindSet(true) then
                            repeat
                                SalesLine_LT.Validate("Qty. to Ship", 0);
                                SalesLine_LT.Modify();
                            until SalesLine_LT.Next() = 0;
                        CurrPage.Update();
                    end;
                }
                action("Put Qty. to &invoice= Qty. received not invoiced")
                {
                    ApplicationArea = All;
                    Caption = 'Put "Qty. to &invoice" = "Qty. received not invoiced"';
                    Tooltip = 'Put "Qty. to &invoice" = "Qty. received not invoiced"';
                    Image = Calculate;

                    trigger OnAction()
                    var
                        SalesLine_LT: Record "Sales Line";
                    begin
                        SalesLine_LT.Reset();
                        SalesLine_LT.SetRange("Document Type", "Document Type");
                        SalesLine_LT.SetRange("Document No.", "No.");
                        if SalesLine_LT.FindSet(true) then
                            repeat
                                SalesLine_LT.Validate("Qty. to Invoice", SalesLine_LT."Qty. Shipped Not Invoiced");
                                SalesLine_LT.Modify();
                            until SalesLine_LT.Next() = 0;
                    end;
                }
                action("Put Qty. to i&nvoice = 0")
                {
                    ApplicationArea = All;
                    Caption = 'Put "Qty. to i&nvoice" = 0';
                    Tooltip = 'Put "Qty. to i&nvoice" = 0';
                    Image = Calculate;

                    trigger OnAction()
                    var
                        SalesLine_LT: Record "Sales Line";
                    begin
                        SalesLine_LT.Reset();
                        SalesLine_LT.SetRange("Document Type", "Document Type");
                        SalesLine_LT.SetRange("Document No.", "No.");
                        if SalesLine_LT.FindSet(true) then
                            repeat
                                SalesLine_LT.Validate("Qty. to Invoice", 0);
                                SalesLine_LT.Modify();
                            until SalesLine_LT.Next() = 0;
                    end;
                }
                action("Put Qty. to in&voice = Qty. to receive")
                {
                    ApplicationArea = All;
                    Caption = 'Put "Qty. to in&voice" = "Qty. to receive"';
                    Tooltip = 'Put "Qty. to in&voice" = "Qty. to receive"';
                    Image = Calculate;

                    trigger OnAction()
                    var
                        SalesLine_LT: Record "Sales Line";
                    begin
                        SalesLine_LT.Reset();
                        SalesLine_LT.SetRange("Document Type", "Document Type");
                        SalesLine_LT.SetRange("Document No.", "No.");
                        if SalesLine_LT.FindSet(true) then
                            repeat
                                SalesLine_LT.Validate("Qty. to Invoice", SalesLine_LT."Qty. to Ship");
                                SalesLine_LT.Modify();
                            until SalesLine_LT.Next() = 0;
                        CurrPage.Update();
                    end;
                }
            }
        }

        // addafter("Request Approval")
        // {
        //     group("Credit Card")
        //     {
        //         Caption = 'Credit Card';
        //         Image = AuthorizeCreditCard;
        //         action(Authorize)
        //         {
        //    ApplicationArea = All;
        //             Caption = 'Authorize';
        //Tooltip = 'Authorize';
        //             Image = AuthorizeCreditCard;

        //             trigger OnAction()
        //             begin
        //                 //BEDAV HW 06.09.16 statt Authorize;
        //             end;
        //         }
        //         action("Void A&uthorize")
        //         {
        //    ApplicationArea = All;
        //             Caption = 'Void A&uthorize';
        //Tooltip = 'Void A&uthorize';
        //             Image = VoidCreditCard;

        //             trigger OnAction()
        //             begin
        //                 //BEDAV HW 06.09.16 statt Void;
        //             end;
        //         }
        //     }
        // }

        modify("Create &Warehouse Shipment")
        {
            Promoted = true;
            PromotedCategory = Process;
        }

        addafter("Test Report")
        {
            action("Post &Batch")
            {
                ApplicationArea = All;
                Caption = 'Post &Batch';
                Tooltip = 'Post &Batch';
                Ellipsis = true;
                Image = PostBatch;

                trigger OnAction()
                begin
                    Report.RunModal(Report::"Batch Post Sales Orders", true, true, Rec);
                    CurrPage.Update(false);
                end;
            }
        }

        addlast("&Order Confirmation")
        {
            group(Action1119402072)
            {
                Caption = 'EDI';
                action("Create OUT ORDRSP")
                {
                    ApplicationArea = All;
                    Caption = 'Create OUT ORDRSP';
                    Tooltip = 'Create OUT ORDRSP';
                    Image = CreateDocument;

                    trigger OnAction()
                    var
                        EDIExportHandler_LT: Record "EDI Export Handler";
                        EDIExportMgt_LC: Codeunit "EDI Export Mgt.";
                    begin
                        // BEDAV CZ 11.04.16
                        EDIExportMgt_LC.CreateEdiExportHandlerEntry(Database::"Sales Header", "Document Type".AsInteger(), "No.", EDIExportHandler_LT."EDI Document Type"::"OUT ORDRSP", EDIExportHandler_LT, 1, true, 3);
                    end;
                }
            }
        }
    }

    var
        LastScanItemNo_G: Code[20];
        LastScanItemDescription_G: Text[50];
        LastScanSize_G: Code[10];
        LastScanColour_G: Code[35];
        LastScanColourText_G: Text[50];
        Barcode_G: Code[20];
        ItemNo2_G: Code[20];
        LastEAN_G: Code[20];
        QtyScannedLastSKU_G: Decimal;
        QtyTotalScanned_G: Decimal;
        Cancel_G: Boolean;
        OpenMatrix_G: Boolean;

    procedure DoFastEntry()
    var
        SalesHeaderFunctions_LC: Codeunit "Sales Header Functions";
    begin
        // BEDAV SF 17.04.15...
        Modify(true);
        SalesHeaderFunctions_LC.InsertSalesLineFromItemNo2_FN(ItemNo2_G, Rec, true);
        Clear(ItemNo2_G);
        CurrPage.Update(false);
        // ... BEDAV bg 17.04.15
    end;
}
