/// <summary>
/// [cronus-page-extensions]
/// Modules: [value-added-services]
/// </summary>
pageextension 5079400 "BET FN Sales Order Ext" extends "Sales Order"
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
            field("BET FN Order Type Variable"; Rec."BET FN Order Type Variable")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Order Type (variable).';
                Importance = Promoted;
            }
        }

        modify("Sell-to Customer No.")
        {
            ShowMandatory = true;

            trigger OnAssistEdit()
            var
                CustomerSearch_LP: Page "BET FN Customer Search";
            begin
                // BEDAV USC 24.07.14..
                CustomerSearch_LP.LookupMode(true);
                if CustomerSearch_LP.RunModal() = Action::LookupOK then
                    Rec.Validate("Sell-to Customer No.", CustomerSearch_LP.GetSelectedCustomerNo());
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
            field("BET FN Sell-to Customer Name 2"; Rec."Sell-to Customer Name 2")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Sell-to Customer Name 2.';
                Importance = Additional;
            }
        }

        modify("Document Date")
        {
            QuickEntry = false;
        }

        addafter("Document Date")
        {
            field("BET FN Priority"; Rec."BET FN Priority")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Priority.';
            }
            field("BET FN Location Code"; Rec."Location Code")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Location Code';
                ShowMandatory = true;
            }
            field("BET FN Order Season"; Rec."BET FN Order Season")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Order Season.';
            }
            #region [distribution]
            field("BET FN Block Order"; Rec."BET FN Block Order")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies if the sales order is a Block Order.';
            }
            #endregion [distribution]
            field("BET FN Per Order One Whse Shpt"; Rec."BET FN Per Order One Whse Shpt")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies that a warehouse shipment contains only lines from a single sales order and not from multiple sales orders.';
            }
        }

        modify("Posting Date")
        {
            QuickEntry = false;
            Visible = false;
        }

        movebefore("Order Date"; "Shipment Date")

        addafter("Payment Terms Code")
        {
            field("BET FN Payment Terms Desc"; Rec."BET FN Payment Terms Desc")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Payment Terms Description.';
            }
        }

        addafter("Payment Method Code")
        {
            field("BET FN Payment Method Desc"; Rec."BET FN Payment Method Desc")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Payment Method Description.';
            }
        }

        addafter("Work Description")
        {
            group("BET FN Fast Entry")
            {
                Caption = 'Fast Entry';
                field("BET FN FastEntry"; ItemNo2_G)
                {
                    ApplicationArea = All;
                    ToolTip = 'Enter an Item No. or an Item No. 2 to open the input matrix.';
                    Caption = 'Input Matrix (Item No./No. 2)';

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        Item_LT: Record Item;
                    begin
                        if Page.RunModal(0, Item_LT) = Action::LookupOK then
                            FastEntry(Item_LT."No. 2", Item_LT."No.");
                    end;

                    trigger OnValidate()
                    begin
                        FastEntry(ItemNo2_G, '');
                    end;
                }
            }
        }

        addlast("Invoice Details")
        {
            field("BET FN Customer Price Group"; Rec."Customer Price Group")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Customer Price Group.';
            }
        }

        addafter("Shipment Method Code")
        {
            field("BET FN Shipment Method Desc"; Rec."BET FN Shipment Method Desc")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Shipment Method Description.';
            }
        }

        addfirst(Control82)
        {
            field("BET FN Bill-to Customer No."; Rec."Bill-to Customer No.")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Bill-to Customer No.';
                Importance = Promoted;

                trigger OnValidate()
                begin
                    CurrPage.Update();
                end;
            }
        }

        addafter("Bill-to Name")
        {
            field("BET FN Bill-to Name 2"; Rec."Bill-to Name 2")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Bill-to Name 2.';
                Importance = Additional;
            }
        }

        modify("Shipping Advice")
        {
            Importance = Promoted;
        }

        addlast("Shipping and Billing")
        {
            field("BET FN Collective Delivery"; Rec."BET FN Collective Delivery")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies if Collective Delivery is used.';
            }
            group("BET FN Transfer")
            {
                Caption = 'Transfer';
                field("BET FN Transfer Customer"; Rec."BET FN Transfer Customer")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if the customer is a transfer customer.';
                }
                field("BET FN Transfer Cust Loc Code"; Rec."BET FN Transfer Cust Loc Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Location Code of the Transfer Customer.';
                }
            }
            group("BET FN Receiver Address")
            {
                Caption = 'Receiving';

                field("BET FN Receiving Location Code"; Rec."BET FN Receiving Location Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Receiving Location Code.';
                }
                field("BET FN Receiving Name"; Rec."BET FN Receiving Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Receiving Name.';
                    Importance = Additional;
                }
                field("BET FN Receiving Name 2"; Rec."BET FN Receiving Name 2")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Receiving Name 2.';
                    Importance = Additional;
                }
                field("BET FN Receiving Address"; Rec."BET FN Receiving Address")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Receiving Address.';
                    Importance = Additional;
                }
                field("BET FN Receiving Address 2"; Rec."BET FN Receiving Address 2")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Receiving Address 2.';
                    Importance = Additional;
                }
                field("BET FN Receiving City"; Rec."BET FN Receiving City")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Receiving City.';
                    Importance = Additional;
                }
                field("BET FN Receiving County"; Rec."BET FN Receiving County")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Receiving County.';
                    Importance = Additional;
                }
                field("BET FN Receiving Post Code"; Rec."BET FN Receiving Post Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Receiving Post Code.';
                    Importance = Additional;
                }
                field("BET FN Receiving Country/Region Code"; Rec."BET FN Rec. Country/Region")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Receiving Country/Region.';
                    Importance = Additional;
                }
                field("BET FN Receiving Contact"; Rec."BET FN Receiving Contact")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Receiving Contact.';
                    Importance = Additional;
                }
            }
            #region [shadow-stock]
            group("BET FN Shadow Stock")
            {
                Caption = 'Shadow Stock';
                field("BET FN Shadow Loc Customer"; Rec."BET FN Shadow Loc Customer")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Shadow Location Customer.';
                    Importance = Additional;
                    Editable = false;
                }
                field("BET FN Shadow Location Code"; Rec."BET FN Shadow Location Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Shadow Location Code.';
                    Importance = Additional;
                    Editable = false;
                }
            }
            #endregion [shadow-stock]
        }

        // addlast("Foreign Trade")
        // {
        //     field("BET FN Language Code"; Rec."Language Code")
        //     {
        //         ApplicationArea = All;
        //         Tooltip = 'Specifies the Language Code.';
        //     }
        // }

        addlast(content)
        {
            group("BET FN Miscal.")
            {
                Caption = 'Miscal.';
                field("BET FN Customer Type"; Rec."BET FN Customer Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Customer Type.';
                }
                field("BET FN Business Type"; Rec."BET FN Business Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Business Type.';
                }
                field("BET FN Agent No"; Rec."BET FN Agent No")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Agent No.';
                }
                field("BET FN Option Order"; Rec."BET FN Option Order")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if the document is an Option Order.';
                }
                field("BET FN Option Order End Date"; Rec."BET FN Option Order End Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the ending date of the Option Order.';
                }
                field("BET FN Only One Shpt Allowd"; Rec."BET FN Only One Shpt Allowd")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if only a single sales shipment is allowed for this sales order.';
                }
                field("BET FN Customer Block Rsn Code"; Rec."BET FN Customer Block Rsn Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Customer Block Reason Code.';
                    Editable = false;
                    Importance = Additional;
                }
                field("BET FN Customer Block Rsn Desc"; Rec."BET FN Customer Block Rsn Desc")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Customer Block Reason Description.';
                }
                field("BET FN Supplier Condition"; Rec."BET FN Supplier Condition")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Supplier Condition.';
                }
                field("BET FN Discount Type"; Rec."BET FN Discount Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Discount Type.';
                }
                field("BET FN Discount 1 Pctg"; Rec."BET FN Discount 1 Pctg")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the 1. Discount %.';
                }
                field("BET FN Discount 2 Pctg"; Rec."BET FN Discount 2 Pctg")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the 2. Discount %.';
                }
                field("BET FN Discount 3 Pctg"; Rec."BET FN Discount 3 Pctg")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the 3. Discount %.';
                }
                field("BET FN Discount 4 Pctg"; Rec."BET FN Discount 4 Pctg")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the 4. Discount %.';
                }
                field("BET FN Discount 5 Pctg"; Rec."BET FN Discount 5 Pctg")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the 5. Discount %.';
                }
                field("BET FN Whole Discount Pctg"; Rec."BET FN Whole Discount Pctg")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Whole Discount %.';
                }
            }
            group("BET FN Item Scan")
            {
                Caption = 'Item Scan';
                field("BET FN OpenMatrix"; OpenMatrix_G)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if the matrix will be opened.';
                    Caption = 'Open Matrix';

                    trigger OnValidate()
                    begin
                        if OpenMatrix_G then
                            Cancel_G := false;
                    end;
                }
                usercontrol("BET FN ScanField"; "BET ADD ScanField")
                {
                    ApplicationArea = All;

                    trigger OnReady()
                    var
                        CaptionLbl: Label 'Scanfield';
                    begin
                        CurrPage."BET FN ScanField".Caption(CaptionLbl);
                        CurrPage."BET FN ScanField".Create();
                    end;

                    trigger OnValidate(Value: Text)
                    var
                        BarcodeScanMgt_LC: Codeunit "BET FN Barcode Scan Mgt";
                        SalesHeaderFunctions_LC: Codeunit "BET FN Sales Header Functions";
                        Barcode_L: Code[20];
                    begin
                        if OpenMatrix_G then
                            Cancel_G := false;

                        Rec.Modify(true);
                        Barcode_L := CopyStr(Value, 1, MaxStrLen(Barcode_L));

                        BarcodeScanMgt_LC.SetOpenMatrix(OpenMatrix_G);
                        BarcodeScanMgt_LC.InsertSalesLineFromScanfield(Barcode_L, Rec, Cancel_G, '');

                        // InsertSalesLinesFromScanfield clears Barcode at the end -> Reassign Value for now
                        Barcode_L := CopyStr(Value, 1, MaxStrLen(Barcode_L));

                        SalesHeaderFunctions_LC.GetLastScanInformation_FN(Rec, Barcode_L,
                                                  LastScanItemNo_G,
                                                  LastScanItemDescription_G,
                                                  LastScanSize_G,
                                                  LastScanColour_G,
                                                  LastScanColourText_G,
                                                  LastEAN_G,
                                                  QtyScannedLastSKU_G,
                                                  QtyTotalScanned_G);

                        Cancel_G := false;
                        CurrPage.Update(false);
                    end;
                }
                field("BET FN Cancel"; Cancel_G)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if the scanned item will be cancelled.';
                    Caption = 'Cancel';
                }
                group("BET FN Information")
                {
                    Caption = 'Information';
                    Editable = false;
                    field("BET FN LastScanItemNo"; LastScanItemNo_G)
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the Item No.';
                        Caption = 'Item No.';
                        Editable = false;
                    }
                    field("BET FN LastScanItemDescription"; LastScanItemDescription_G)
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the item description of the scanned item.';
                        Caption = 'Item Description';
                        Editable = false;
                    }
                    field("BET FN LastScanColour"; LastScanColour_G + '  ' + LastScanColourText_G)
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the colour of the scanned item.';
                        Caption = 'Colour';
                        Editable = false;
                    }
                    field("BET FN LastScanSize"; LastScanSize_G)
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the size of the scanned item.';
                        Caption = 'Size';
                        Editable = false;
                    }
                    field("BET FNLastEAN"; LastEAN_G)
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the EAN of the scanned item.';
                        Caption = 'Barcode';
                        Editable = false;
                    }
                    field("BET FN QtyScannedLastSKU"; QtyScannedLastSKU_G)
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the quantity of the scanned item.';
                        BlankZero = true;
                        Caption = 'Qty. last SKU scanned from User';
                        DecimalPlaces = 0 : 2;
                        Editable = false;
                    }
                    field("BET FN QtyTotalScanned"; QtyTotalScanned_G)
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the total scanned quantity.';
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
            part("BET FN Item Picture Part"; "BET FN Item Picture Part")
            {
                ApplicationArea = All;
                Provider = SalesLines;
                SubPageLink = "No." = field("No.");
                SubPageView = sorting("No.");
                Visible = not UseAssignedColours;
            }
            part("BET FN Col Assi Picture Part"; "BET FN Col Assi Picture Part")
            {
                ApplicationArea = All;
                Provider = SalesLines;
                Visible = UseAssignedColours;
                SubPageLink = "Item No." = field("No."),
                              "Colour Code" = field("BET FN Colour");
            }
            part("BET FN ICDS Factbox"; "BET FN ICDS Factbox")
            {
                ApplicationArea = All;
                Visible = Rec."BET FN IC Drop Shipping";
            }
        }

        addafter(Status)
        {
            field("BET FN Sales Channel Code"; Rec."BET FN Sales Channel Code")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Sales Channel Code.';
            }
        }
    }

    actions
    {
        addlast("O&rder")
        {
            action("BET FN Label Print Jobs")
            {
                ApplicationArea = All;
                Caption = 'Label Print Jobs';
                Description = 'FN,LPJ';
                Image = PrintChecklistReport;
                RunObject = page "BET FN Label Print Jobs";
                RunPageLink = "Source Type" = const(36),
                                  "Source Subtype" = const(1),
                                  "Source No." = field("No.");
                ToolTip = 'Shows all label print jobs that were created from this sales order.';
            }
            action("BET FN &External Procedures")
            {
                ApplicationArea = All;
                Caption = 'External Procedures';
                ToolTip = 'External Procedures';
                Image = ExternalDocument;

                trigger OnAction()
                var
                    FashionDocumentMgt_LC: Codeunit "BET FN Fashion Document Mgt";
                    RecordRef_LRR: RecordRef;
                begin
                    // [fashion-documents] ...
                    RecordRef_LRR.GetTable(Rec);
                    FashionDocumentMgt_LC.EditDocuments(RecordRef_LRR);
                    // ...[fashion-documents]
                end;
            }
            action("BET FN Value Added Services")
            {
                ApplicationArea = All;
                Caption = 'Value Added Services';
                ToolTip = 'Value Added Services';
                Image = ServiceAccessories;

                trigger OnAction()
                var
                    ValueAddedServicesMgt_LC: Codeunit "BET FN Value Added Serv. Mgt.";
                    RecRef_LRR: RecordRef;
                begin
                    // [value-added-services]
                    RecRef_LRR.GetTable(Rec);
                    ValueAddedServicesMgt_LC.EditValueAddedServices(RecRef_LRR, true, false);
                end;
            }
            action("BET FN Item Request")
            {
                ApplicationArea = All;
                Caption = 'Item Requests';
                ToolTip = 'Item Requests';
                Image = CheckList;
                RunObject = page "BET FN Item Requests";
                RunPageLink = "Source Type" = const(37),
                              "Source Subtype" = const(1),
                              "Source No." = field("No.");
            }
        }

        modify(Invoices)
        {
            trigger OnBeforeAction()
            var
                AvailabilityCalcMgt_LC: Codeunit "BET FN Availability Calc Mgt";
            begin
                AvailabilityCalcMgt_LC.ShowSalesInvoicesFromOrder(Rec."No.");
            end;
        }

        addlast(Warehouse)
        {
            action("BET FN Posted Warehouse Shipments")
            {
                ApplicationArea = All;
                Caption = 'Posted Whs. Shipments';
                ToolTip = 'Posted Whs. Shipments';
                Image = PostedShipment;

                trigger OnAction()
                var
                    AvailabilityCalcMgt_LC: Codeunit "BET FN Availability Calc Mgt";
                begin
                    AvailabilityCalcMgt_LC.ShowPostWhsShipFromOrder(Rec."No.");
                end;
            }
        }

        addlast("O&rder")
        {
            group("BET FN Distribution")
            {
                Caption = 'Distribution';
                action("BET FN Distribution For This Order")
                {
                    ApplicationArea = All;
                    Caption = 'Distribution for this Order';
                    ToolTip = 'Distribution for this Order';
                    Image = Track;
                    RunObject = page "BET FN Distribution Order List";
                    RunPageLink = "Document Type" = const(Order),
                                  "Document No." = field("No."),
                                  "Sell-to Customer No." = field("Sell-to Customer No.");
                }
                action("BET FN Distribution &Shipment Dates")
                {
                    ApplicationArea = All;
                    Caption = 'Distribution Shipment Dates';
                    ToolTip = 'Distribution Shipment Dates';
                    Image = Calendar;

                    trigger OnAction()
                    var
                        DistributionHeader_LT: Record "BET FN Distribution Hdr Sale";
                        DistribForm_LP: Page "BET FN Distribution Shipment D";
                    begin
                        Clear(DistribForm_LP);
                        Clear(DistributionHeader_LT);
                        DistributionHeader_LT.SetRange("Document Type", Rec."Document Type");
                        DistributionHeader_LT.SetRange("Document No.", Rec."No.");
                        DistributionHeader_LT.SetRange("Allocation Type", DistributionHeader_LT."Allocation Type"::Receivable);
                        DistribForm_LP.SetTableView(DistributionHeader_LT);
                        DistribForm_LP.Editable(false);
                        DistribForm_LP.Run();
                    end;
                }
                action("BET FN Distribution &Assigned Orders2")
                {
                    ApplicationArea = All;
                    Caption = 'Distribution Assigned Orders';
                    ToolTip = 'Distribution Assigned Orders';
                    Image = View;

                    trigger OnAction()
                    var
                        SalesHeader_LT: Record "Sales Header";
                        AssignedOrders_LP: Page "BET FN Distrn Assgd Sales Ords";
                    begin
                        Clear(AssignedOrders_LP);
                        SalesHeader_LT := Rec;
                        SalesHeader_LT.SetRecFilter();
                        AssignedOrders_LP.SetTableView(SalesHeader_LT);
                        AssignedOrders_LP.LookupMode(true);
                        AssignedOrders_LP.Run();
                    end;
                }
                action("BET FN Distribution &Assigned Orders")
                {
                    ApplicationArea = All;
                    Caption = 'Distribution Assigned Orders';
                    ToolTip = 'Distribution Assigned Orders';
                    Image = View;
                    RunObject = page "Sales List";
                    RunPageLink = "Document Type" = field("Document Type"),
                                  "BET FN Attached To Blk Ord No" = field("No.");
                    RunPageMode = View;
                }
            }
            group("BET FN EDI2")
            {
                Caption = 'EDI';
                action("BET FN OUT ORDRSP")
                {
                    ApplicationArea = All;
                    Caption = 'OUT ORDRSP';
                    ToolTip = 'OUT ORDRSP';
                    Image = View;
                    RunObject = page "BET FN EDI Export Handler List";
                    RunPageLink = "Source Type" = const(36),
                                  "Source Subtype" = field("Document Type"),
                                  "Source No." = field("No."),
                                  "EDI Document Type" = const("OUT ORDRSP");
                }
            }
            action("BET FN InsertAdvancedTexts")
            {
                ApplicationArea = All;
                Caption = 'Insert Advanced Texts (Fashion)';
                ToolTip = 'Insert Advanced Texts';
                Image = Text;

                trigger OnAction()
                var
                    AdvancedTextMgt_LC: Codeunit "BET FN Advanced Text Mgt";
                    RecRef_LRR: RecordRef;
                begin
                    // [licensing]
                    CheckLicence();

                    CurrPage.SaveRecord();
                    RecRef_LRR.GetTable(Rec);
                    AdvancedTextMgt_LC.InsertAdvancedTexts(RecRef_LRR, false, Rec.FieldNo("Sell-to Customer No."), true);
                end;
            }
            group("BET FN Advanced Texts")
            {
                Caption = 'Advanced Texts';
                action("BET FN EditAdvancedTexts")
                {
                    ApplicationArea = All;
                    Caption = 'Edit Advanced Texts';
                    ToolTip = 'Edit Advanced Texts';
                    Image = LotInfo;

                    trigger OnAction()
                    var
                        AdvancedTextMgt_LC: Codeunit "BET FN Advanced Text Mgt";
                        RecRef_LRR: RecordRef;
                    begin
                        // [licensing]
                        CheckLicence();

                        RecRef_LRR.GetTable(Rec);
                        AdvancedTextMgt_LC.EditAdvancedText(RecRef_LRR, false);
                    end;
                }
            }
        }
        addlast(Approval)
        {
            action("BET FN SetCustomerBlockReason")
            {
                ApplicationArea = All;
                Caption = 'Set/modify customer block reason';
                ToolTip = 'Set/modify customer block reason';
                Image = VoidCheck;

                trigger OnAction()
                var
                    CustomerBlockReasonMgt_LC: Codeunit "BET FN Customer Block Rsn Mgt";
                begin
                    // [licensing]
                    CheckLicence();

                    CustomerBlockReasonMgt_LC.CallChangeCustomerBlockOnSalesHeader(Rec);
                end;
            }
        }

        addlast("Create Purchase Document")
        {
            action("BET FN Create Purchase Orders (Special)")
            {
                ApplicationArea = All;
                Caption = 'Create Purchase Orders (Special)';
                ToolTip = 'Create Purchase Orders (Special)';
                Image = MakeOrder;

                trigger OnAction()
                var
                    CreatePurchOrderFromSalesOr_LC: Codeunit "BET FN Crt Purch Ord Frm Sales";
                    ConfirmManagement: Codeunit "Confirm Management";
                    CreatePurchaseOrderQst: Label 'Should for sales order %1 create purchase orders?', Comment = '%1';
                begin
                    // [licensing]
                    CheckLicence();

                    if not ConfirmManagement.GetResponse(StrSubstNo(CreatePurchaseOrderQst, Rec."No."), false) then
                        exit;
                    CreatePurchOrderFromSalesOr_LC.Run(Rec);
                end;
            }
        }

        addafter("Archive Document")
        {
            action("BET FN Create Label Print Job")
            {
                ApplicationArea = All;
                Caption = 'Create Label Print Job';
                Description = 'FN,LPJ';
                Image = PrintForm;
                ToolTip = 'One label print job per label type of the used items in the sales order will be created.';

                trigger OnAction()
                var
                    LabelPrintJobMgt_LC: Codeunit "BET FN Label Print Job Mgt";
                begin
                    // [licensing]
                    CheckLicence();

                    // beterna THK 20.04.20
                    LabelPrintJobMgt_LC.CreateLabelPrintJobFromSalesOrder(Rec, false, false, false, true);
                end;
            }
            action("BET FN Create  (Pick.Prop.)")
            {
                ApplicationArea = All;
                Caption = 'Create Whs.Ship. (Pick.Prop.)';
                ToolTip = 'Create Whs.Ship. (Pick.Prop.)';
                Image = PickLines;

                trigger OnAction()
                var
                    PickingProposalMgt_LC: Codeunit "BET FN Picking Proposal Mgt";
                begin
                    // [licensing]
                    CheckLicence();

                    Clear(PickingProposalMgt_LC);
                    PickingProposalMgt_LC.CreatePickingPropFromSalesOrder(Rec, true, false, true);  // ShowWhseShipment,ReleaseWhsShipment,AskConfirm
                end;
            }
        }

        addafter(IncomingDocument)
        {
            action("BET FN Create &Keep In Stock Qties.")
            {
                ApplicationArea = All;
                Caption = 'Create Keep in Stock Qties.';
                ToolTip = 'Create Keep in Stock Qties.';
                Image = CreateForm;

                trigger OnAction()
                var
                    KeepInStockMgt_LC: Codeunit "BET FN Keep In Stock Mgt";
                    ConfirmManagement: Codeunit "Confirm Management";
                    CreateKeepInStockQtyQst: Label 'Would you like to create the keep in stock quantities?';
                begin
                    // [licensing]
                    CheckLicence();

                    // Fashion BEDAV YB 29.11.2016 ...
                    if not ConfirmManagement.GetResponse(CreateKeepInStockQtyQst, false) then
                        exit;

                    KeepInStockMgt_LC.CreateKeepInStockQtyFromSalesOrder(Rec, true);
                    // ... Fashion BEDAV YB 29.11.2016
                end;
            }
            group("BET FN Put Quantity")
            {
                Caption = 'Put Quantity';
                Image = AutofillQtyToHandle;
                action("BET FN &Qty. To Receive To Outstanding Quantity")
                {
                    ApplicationArea = All;
                    Caption = 'Put "Qty. to receive" to "Outstanding Qty."';
                    ToolTip = 'Put "Qty. to receive" to "Outstanding Qty."';
                    Image = Calculate;

                    trigger OnAction()
                    var
                        SalesLine_LT: Record "Sales Line";
                    begin
                        // [licensing]
                        CheckLicence();

                        SalesLine_LT.Reset();
                        SalesLine_LT.SetRange("Document Type", Rec."Document Type");
                        SalesLine_LT.SetRange("Document No.", Rec."No.");
                        if SalesLine_LT.FindSet(true) then
                            repeat
                                SalesLine_LT.Validate("Qty. to Ship", SalesLine_LT."Outstanding Quantity");
                                SalesLine_LT.Modify();
                            until SalesLine_LT.Next() = 0;
                        CurrPage.Update();
                    end;
                }
                action("BET FN Quantity To &receive To Zero")
                {
                    ApplicationArea = All;
                    Caption = 'Put "Qty. to receive" to Zero';
                    ToolTip = 'Put "Qty. to receive" to Zero';
                    Image = Calculate;

                    trigger OnAction()
                    var
                        SalesLine_LT: Record "Sales Line";
                    begin
                        // [licensing]
                        CheckLicence();

                        SalesLine_LT.Reset();
                        SalesLine_LT.SetRange("Document Type", Rec."Document Type");
                        SalesLine_LT.SetRange("Document No.", Rec."No.");
                        if SalesLine_LT.FindSet(true) then
                            repeat
                                SalesLine_LT.Validate("Qty. to Ship", 0);
                                SalesLine_LT.Modify();
                            until SalesLine_LT.Next() = 0;
                        CurrPage.Update();
                    end;
                }
                action("BET FN Quantity To &invoice= Quantity Received Not Invoiced")
                {
                    ApplicationArea = All;
                    Caption = 'Put "Qty. to invoice" = "Qty. received not invoiced"';
                    ToolTip = 'Put "Qty. to invoice" = "Qty. received not invoiced"';
                    Image = Calculate;

                    trigger OnAction()
                    var
                        SalesLine_LT: Record "Sales Line";
                    begin
                        // [licensing]
                        CheckLicence();

                        SalesLine_LT.Reset();
                        SalesLine_LT.SetRange("Document Type", Rec."Document Type");
                        SalesLine_LT.SetRange("Document No.", Rec."No.");
                        if SalesLine_LT.FindSet(true) then
                            repeat
                                SalesLine_LT.Validate("Qty. to Invoice", SalesLine_LT."Qty. Shipped Not Invoiced");
                                SalesLine_LT.Modify();
                            until SalesLine_LT.Next() = 0;
                    end;
                }
                action("BET FN Quantity To i&nvoice = 0")
                {
                    ApplicationArea = All;
                    Caption = 'Put "Qty. to invoice" = 0';
                    ToolTip = 'Put "Qty. to invoice" = 0';
                    Image = Calculate;

                    trigger OnAction()
                    var
                        SalesLine_LT: Record "Sales Line";
                    begin
                        // [licensing]
                        CheckLicence();

                        SalesLine_LT.Reset();
                        SalesLine_LT.SetRange("Document Type", Rec."Document Type");
                        SalesLine_LT.SetRange("Document No.", Rec."No.");
                        if SalesLine_LT.FindSet(true) then
                            repeat
                                SalesLine_LT.Validate("Qty. to Invoice", 0);
                                SalesLine_LT.Modify();
                            until SalesLine_LT.Next() = 0;
                    end;
                }
                action("BET FN Quantity To in&voice = Quantity To Receive")
                {
                    ApplicationArea = All;
                    Caption = 'Put "Qty. to invoice" = "Qty. to receive"';
                    ToolTip = 'Put "Qty. to invoice" = "Qty. to receive"';
                    Image = Calculate;

                    trigger OnAction()
                    var
                        SalesLine_LT: Record "Sales Line";
                    begin
                        // [licensing]
                        CheckLicence();

                        SalesLine_LT.Reset();
                        SalesLine_LT.SetRange("Document Type", Rec."Document Type");
                        SalesLine_LT.SetRange("Document No.", Rec."No.");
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

        addafter("Test Report")
        {
            action("BET FN Posting &Batch")
            {
                ApplicationArea = All;
                Caption = 'Post Batch';
                ToolTip = 'Post Batch';
                Ellipsis = true;
                Image = PostBatch;

                trigger OnAction()
                begin
                    // [licensing]
                    CheckLicence();

                    Report.RunModal(Report::"Batch Post Sales Orders", true, true, Rec);
                    CurrPage.Update(false);
                end;
            }
        }

        addlast("&Order Confirmation")
        {
            #region [edi]
            group("BET FN EDI")
            {
                Caption = 'EDI';
                action("BET FN Create OUT ORDRSP")
                {
                    ApplicationArea = All;
                    Caption = 'Create OUT ORDRSP';
                    ToolTip = 'Create OUT ORDRSP';
                    Image = CreateDocument;

                    trigger OnAction()
                    var
                        BETFNEDIExportHandler: Record "BET FN EDI Export Handler";
                        BETFNEDIExportMgt: Codeunit "BET FN EDI Export Mgt";
                        CalledBy: Option " ","Sales Release","Whse. Shipment Creation","Whse. Shipment Post";
                    begin
                        // BEDAV CZ 11.04.16

                        // [licensing]
                        CheckLicence();

                        BETFNEDIExportMgt.CreateEdiExportHandlerEntry(Database::"Sales Header", Rec."Document Type".AsInteger(), Rec."No.", BETFNEDIExportHandler."EDI Document Type"::"OUT ORDRSP", BETFNEDIExportHandler, BETFNEDIExportHandler.Status::Create, true, CalledBy::" ");
                    end;
                }
            }
            #endregion [edi]
        }

        addlast("F&unctions")
        {
            group("BET FN Print")
            {
                Caption = 'Print/Send';
                action("BET FN Send item request mail")
                {
                    ApplicationArea = All;
                    Caption = 'Send item request info mail';
                    ToolTip = 'Send an e-mail to the customer to inform them about existing item requests.';
                    Image = SendMail;
                    Visible = Rec."BET FN In-house Collection";

                    trigger OnAction()
                    var
                        BETFNMultiChannelMgt: Codeunit "BET FN Multi-Channel Mgt.";
                    begin
                        BETFNMultiChannelMgt.SendMailItemRequest(Rec, false, true);
                    end;
                }
            }
        }

        addafter(Statistics)
        {
            action("BET FN Extended Statistics")
            {
                Caption = 'Extended Statistics';
                Image = Statistics;
                ApplicationArea = All;
                ToolTip = 'Extended Statistics.';

                trigger OnAction()
                var
                    ExtendedDocumentStatistic_LP: Page "BET FN Ext. Doc. Statistic";
                begin
                    // [licensing]
                    CheckLicence();

                    ExtendedDocumentStatistic_LP.SetSourceDoc(Rec);
                    ExtendedDocumentStatistic_LP.Run();
                end;
            }
        }
        addlast(Category_Process)
        {
            actionref("BET FN &External Procedures_Promoted"; "BET FN &External Procedures")
            {
            }
            actionref("BET FN SetCustomerBlockReason_Promoted"; "BET FN SetCustomerBlockReason")
            {
            }
            actionref("BET FN Create Purchase Orders (Special)_Promoted"; "BET FN Create Purchase Orders (Special)")
            {
            }
            actionref("BET FN Extended Statistics_Promoted"; "BET FN Extended Statistics")
            {
            }
            actionref("BET FN InsertAdvancedTexts_Promoted"; "BET FN InsertAdvancedTexts")
            {
            }
            actionref("BET FN EditAdvancedTexts_Promoted"; "BET FN EditAdvancedTexts")
            {
            }
        }
        addlast(Category_Process)
        {
            actionref("BET FN Warehouse Shipment Lines_Promoted"; "Warehouse Shipment Lines")
            {
            }
        }
        addlast(Category_Category4)
        {
            actionref("BET FN Distribution For This Order_Promoted"; "BET FN Distribution For This Order")
            {
                ObsoleteState = Pending;
                ObsoleteReason = '#27826 - Pending removal - action will be removed in the future';
                ObsoleteTag = '23.0';
                Visible = false;
            }
            actionref("BET FN Distribution &Assigned Orders2_Promoted"; "BET FN Distribution &Assigned Orders2")
            {
                ObsoleteState = Pending;
                ObsoleteReason = '#27826 - Pending removal - action will be removed in the future';
                ObsoleteTag = '23.0';
                Visible = false;
            }
            actionref("BET FN Distribution &Assigned Orders_Promoted"; "BET FN Distribution &Assigned Orders")
            {
                ObsoleteState = Pending;
                ObsoleteReason = '#27826 - Pending removal - action will be removed in the future';
                ObsoleteTag = '23.0';
                Visible = false;
            }
        }
    }

    trigger OnOpenPage()
    var
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        BETFNHelpersSetup.GetFashionSetup(BETFNFashionSetup);
        if BETFNFashionSetup."Item Picture Level" = BETFNFashionSetup."Item Picture Level"::"Assigned Colours" then
            UseAssignedColours := true
        else
            UseAssignedColours := false;
    end;

    trigger OnAfterGetCurrRecord()
    begin
        CurrPage."BET FN ICDS Factbox".Page.SetSourceRecord(Rec);
    end;

    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        Cancel_G: Boolean;
        OpenMatrix_G: Boolean;
        UseAssignedColours: Boolean;
        LastScanSize_G: Code[10];
        ItemNo2_G: Code[20];
        LastEAN_G: Code[20];
        LastScanItemNo_G: Code[20];
        LastScanColour_G: Code[35];
        QtyScannedLastSKU_G: Decimal;
        QtyTotalScanned_G: Decimal;
        LastScanColourText_G: Text[50];
        LastScanItemDescription_G: Text[50];

    local procedure FastEntry(ItemNo2: Code[20]; ItemNo: Code[20])
    var
        BETFNSalesHeaderFunctions: Codeunit "BET FN Sales Header Functions";
    begin
        Rec.Modify(true);
        BETFNSalesHeaderFunctions.InsertSalesLineFromItemNo2_FN(ItemNo2, Rec, true, ItemNo);
        Clear(ItemNo2_G);
        CurrPage.Update(false);
    end;

    /// <summary>
    /// Check if BE-terna Fashion is licensed.
    /// </summary>
    local procedure CheckLicence(): Boolean;
    var
        BETFNLicenseCheckMgt: Codeunit "BET FN License Check Mgt";
    begin
        // [licensing]
        BETFNLicenseCheckMgt.CheckLicense();
    end;

}
