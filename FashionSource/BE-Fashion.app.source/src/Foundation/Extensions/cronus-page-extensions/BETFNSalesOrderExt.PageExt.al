/// <summary>
/// [cronus-page-extensions]
/// Modules: [value-added-services]
/// </summary>
pageextension 5079400 "BET FN Sales Order Ext" extends "Sales Order"
{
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
                BETFNCustomerSearch: Page "BET FN Cust Search";
            begin
                BETFNCustomerSearch.LookupMode(true);
                if BETFNCustomerSearch.RunModal() = Action::LookupOK then
                    Rec.Validate("Sell-to Customer No.", BETFNCustomerSearch.GetSelectedCustomerNo());
                CurrPage.Update(true);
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
            }
            #region [distribution]
            field("BET FN Block Order"; Rec."BET FN Block Order")
            {
                ApplicationArea = All;
            }
            #endregion [distribution]
            field("BET FN Per Order One Whse Shpt"; Rec."BET FN Per Order One Whse Shpt")
            {
                ApplicationArea = All;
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
            }
        }

        addafter("Payment Method Code")
        {
            field("BET FN Payment Method Desc"; Rec."BET FN Payment Method Desc")
            {
                ApplicationArea = All;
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
                        Item: Record Item;
                    begin
                        if Page.RunModal(0, Item) = Action::LookupOK then
                            FastEntry(Item."No. 2", Item."No.");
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
            }
        }

        addfirst(Control82)
        {
            field("BET FN Bill-to Customer No."; Rec."Bill-to Customer No.")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Bill-to Customer No.';
                Importance = Promoted;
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
            }
            group("BET FN Transfer")
            {
                Caption = 'Transfer';
                field("BET FN Transfer Customer"; Rec."BET FN Transfer Customer")
                {
                    ApplicationArea = All;
                }
                field("BET FN Transfer Cust Loc Code"; Rec."BET FN Transfer Cust Loc Code")
                {
                    ApplicationArea = All;
                }
            }
            group("BET FN Receiver Address")
            {
                Caption = 'Receiving';
                Editable = ReceivingAddressFieldsEditable;

                field("BET FN Receiving Location Code"; Rec."BET FN Receiving Location Code")
                {
                    AccessByPermission = tabledata "BET FN Sales Channel" = r;
                    ApplicationArea = All;
                }
                field("BET FN Receiving Name"; Rec."BET FN Receiving Name")
                {
                    AccessByPermission = tabledata "BET FN Sales Channel" = r;
                    ApplicationArea = All;
                    Importance = Additional;
                }
                field("BET FN Receiving Name 2"; Rec."BET FN Receiving Name 2")
                {
                    AccessByPermission = tabledata "BET FN Sales Channel" = r;
                    ApplicationArea = All;
                    Importance = Additional;
                }
                field("BET FN Receiving Address"; Rec."BET FN Receiving Address")
                {
                    AccessByPermission = tabledata "BET FN Sales Channel" = r;
                    ApplicationArea = All;
                    Importance = Additional;
                }
                field("BET FN Receiving Address 2"; Rec."BET FN Receiving Address 2")
                {
                    AccessByPermission = tabledata "BET FN Sales Channel" = r;
                    ApplicationArea = All;
                    Importance = Additional;
                }
                field("BET FN Receiving City"; Rec."BET FN Receiving City")
                {
                    AccessByPermission = tabledata "BET FN Sales Channel" = r;
                    ApplicationArea = All;
                    Importance = Additional;
                }
                field("BET FN Receiving County"; Rec."BET FN Receiving County")
                {
                    AccessByPermission = tabledata "BET FN Sales Channel" = r;
                    ApplicationArea = All;
                    Importance = Additional;
                }
                field("BET FN Receiving Post Code"; Rec."BET FN Receiving Post Code")
                {
                    AccessByPermission = tabledata "BET FN Sales Channel" = r;
                    ApplicationArea = All;
                    Importance = Additional;
                }
                field("BET FN Receiving Country/Region Code"; Rec."BET FN Rec. Country/Region")
                {
                    AccessByPermission = tabledata "BET FN Sales Channel" = r;
                    ApplicationArea = All;
                    Importance = Additional;
                }
                field("BET FN Receiving Contact"; Rec."BET FN Receiving Contact")
                {
                    AccessByPermission = tabledata "BET FN Sales Channel" = r;
                    ApplicationArea = All;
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
                    Importance = Additional;
                    Editable = false;
                }
                field("BET FN Shadow Location Code"; Rec."BET FN Shadow Location Code")
                {
                    ApplicationArea = All;
                    Importance = Additional;
                    Editable = false;
                }
            }
            #endregion [shadow-stock]
        }

        addlast(content)
        {
            group("BET FN Miscal.")
            {
                Caption = 'Miscellaneous';
                field("BET FN Customer Type"; Rec."BET FN Customer Type")
                {
                    ApplicationArea = All;
                }
                field("BET FN Business Type"; Rec."BET FN Business Type")
                {
                    ApplicationArea = All;
                }
                field("BET FN Agent No"; Rec."BET FN Agent No")
                {
                    ApplicationArea = All;
                }
                field("BET FN Option Order"; Rec."BET FN Option Order")
                {
                    ApplicationArea = All;
                }
                field("BET FN Option Order End Date"; Rec."BET FN Option Order End Date")
                {
                    ApplicationArea = All;
                }
                field("BET FN Only One Shpt Allowd"; Rec."BET FN Only One Shpt Allowd")
                {
                    ApplicationArea = All;
                }
                field("BET FN Customer Block Rsn Code"; Rec."BET FN Customer Block Rsn Code")
                {
                    ApplicationArea = All;
                    Editable = false;
                    Importance = Additional;
                }
                field("BET FN Customer Block Rsn Desc"; Rec."BET FN Customer Block Rsn Desc")
                {
                    ApplicationArea = All;
                }
                field("BET FN Supplier Condition"; Rec."BET FN Supplier Condition")
                {
                    ApplicationArea = All;
                }
                field("BET FN Discount Type"; Rec."BET FN Discount Type")
                {
                    ApplicationArea = All;
                }
                field("BET FN Discount 1 Pctg"; Rec."BET FN Discount 1 Pctg")
                {
                    ApplicationArea = All;
                }
                field("BET FN Discount 2 Pctg"; Rec."BET FN Discount 2 Pctg")
                {
                    ApplicationArea = All;
                }
                field("BET FN Discount 3 Pctg"; Rec."BET FN Discount 3 Pctg")
                {
                    ApplicationArea = All;
                }
                field("BET FN Discount 4 Pctg"; Rec."BET FN Discount 4 Pctg")
                {
                    ApplicationArea = All;
                }
                field("BET FN Discount 5 Pctg"; Rec."BET FN Discount 5 Pctg")
                {
                    ApplicationArea = All;
                }
                field("BET FN Whole Discount Pctg"; Rec."BET FN Whole Discount Pctg")
                {
                    ApplicationArea = All;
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
                usercontrol("BET FN SoundHandler"; "BET ADD SoundHandler")
                {
                    ApplicationArea = All;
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
                    begin
                        ValidateScanField(Value);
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
            part("BET FN Value Added Services FB"; "BET FN Value Add Serv Ass FB")
            {
                AccessByPermission = tabledata "BET FN Value Added Serv. Ass." = r;
                ApplicationArea = All;
                Caption = 'VAS';
                SubPageLink = "Source Table" = const(Database::"Sales Header"), "Source SystemId" = field("SystemId");
                Visible = VASFactboxVisibleDocument;
            }
            part("BET FN VAS Item Lines FB"; "BET FN Value Add Serv Ass FB")
            {
                AccessByPermission = tabledata "BET FN Value Added Serv. Ass." = r;
                ApplicationArea = All;
                Caption = 'VAS Item';
                UpdatePropagation = Both;
                Provider = SalesLines;
                SubPageLink = "Source Table" = const(Database::"Sales Line"), "Source SystemId" = field("SystemId");
                Visible = VASFactboxVisibleItem;
            }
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
                AccessByPermission = tabledata "BET FN Intercompany Setup" = r;
                ApplicationArea = All;
                Visible = Rec."BET FN IC Drop Shipping";
            }
        }

        addafter(Status)
        {
            field("BET FN Sales Channel Code"; Rec."BET FN Sales Channel Code")
            {
                ApplicationArea = All;
                AccessByPermission = tabledata "BET FN Sales Channel" = r;

                trigger OnValidate()
                var
                    BETFNSalesHeaderFunctions: Codeunit "BET FN Sales Header Functions";
                begin
                    BETFNSalesHeaderFunctions.SetReceivingAddressFieldsEditable(Rec, ReceivingAddressFieldsEditable);
                end;
            }
        }
    }

    actions
    {
        modify("Create &Warehouse Shipment")
        {
            Visible = ShowMicrosoftWhseShipmentCreationAction;
        }

        addlast("O&rder")
        {
            action("BET FN Label Print Jobs")
            {
                AccessByPermission = tabledata "BET FN Label Print Job Header" = r;
                ApplicationArea = All;
                Caption = 'Label Print Jobs';
                Image = PrintChecklistReport;
                RunObject = page "BET FN Label Print Jobs";
                RunPageLink = "Source Type" = const(36),
                                  "Source Subtype" = const(1),
                                  "Source No." = field("No.");
                ToolTip = 'Shows all label print jobs that were created from this sales order.';
            }
            action("BET FN &External Procedures")
            {
                AccessByPermission = tabledata "BET FN Fashion Document" = r;
                ApplicationArea = All;
                Caption = 'External Procedures';
                ToolTip = 'External Procedures';
                Image = ExternalDocument;

                trigger OnAction()
                var
                    BETFNFashionDocumentMgt: Codeunit "BET FN Fashion Document Mgt";
                    RecordRef: RecordRef;
                begin
                    // [fashion-documents]
                    RecordRef.GetTable(Rec);
                    BETFNFashionDocumentMgt.EditDocuments(RecordRef);
                end;
            }
            action("BET FN Value Added Services")
            {
                AccessByPermission = tabledata "BET FN Value Added Serv. Ass." = r;
                ApplicationArea = All;
                Caption = 'Value Added Services';
                ToolTip = 'Value Added Services';
                Image = ServiceAccessories;

                trigger OnAction()
                var
                    BETFNValueAddedServicesMgt: Codeunit "BET FN Value Added Serv. Mgt.";
                    RecRef: RecordRef;
                begin
                    // [value-added-services]
                    RecRef.GetTable(Rec);
                    BETFNValueAddedServicesMgt.EditValueAddedServices(RecRef, true, false);
                end;
            }
            action("BET FN Item Request")
            {
                AccessByPermission = tabledata "BET FN Item Request Header" = r;
                ApplicationArea = All;
                Caption = 'Item Requests';
                ToolTip = 'Item Requests';
                Image = CheckList;
                RunObject = page "BET FN Item Requests";
                RunPageLink = "Source Type" = const(37),
                              "Source Subtype" = const(1),
                              "Source No." = field("No.");
            }
            action("BET FN Order Block Changelog Entries")
            {
                AccessByPermission = tabledata "BET FN Customer Block Reason" = r;
                ApplicationArea = All;
                Caption = 'Order Block Changelog Entries';
                ToolTip = 'View the history of block changes for this sales order.';
                Image = ChangeLog;
                RunObject = page "BET FN Cust Blk Chglog Entrs";
                RunPageLink = "Source Type" = const(Database::"Sales Header"), "Source No." = field("No.");
            }
        }

        addafter("Create &Warehouse Shipment")
        {
            action("BET FN Create  (Pick.Prop.)")
            {
                AccessByPermission = tabledata "BET FN Picking Proposal Header" = rim;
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
                    BETFNPickingProposalMgt.CreatePickingPropFromSalesOrderFromSalesOrderPage(Rec, true, false, true);  // ShowWhseShipment,ReleaseWhsShipment,AskConfirm
                end;
            }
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
                    BETFNAvailabilityCalcMgt: Codeunit "BET FN Availability Calc Mgt";
                begin
                    BETFNAvailabilityCalcMgt.ShowPostWhsShipFromOrder(Rec."No.");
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
                    AccessByPermission = tabledata "BET FN Distribution Hdr Sale" = r;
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
                    AccessByPermission = tabledata "BET FN Distribution Hdr Sale" = r;
                    ApplicationArea = All;
                    Caption = 'Distribution Shipment Dates';
                    ToolTip = 'Distribution Shipment Dates';
                    Image = Calendar;

                    trigger OnAction()
                    var
                        BETFNDistributionHeader: Record "BET FN Distribution Hdr Sale";
                        BETFNDistributionForm: Page "BET FN Distribution Shipment D";
                    begin
                        Clear(BETFNDistributionForm);
                        Clear(BETFNDistributionHeader);
                        BETFNDistributionHeader.SetRange("Document Type", Rec."Document Type");
                        BETFNDistributionHeader.SetRange("Document No.", Rec."No.");
                        BETFNDistributionHeader.SetRange("Allocation Type", BETFNDistributionHeader."Allocation Type"::Receivable);
                        BETFNDistributionForm.SetTableView(BETFNDistributionHeader);
                        BETFNDistributionForm.Editable(false);
                        BETFNDistributionForm.Run();
                    end;
                }
                action("BET FN Distribution &Assigned Orders2")
                {
                    ApplicationArea = All;
                    Caption = 'Distribution Assigned Orders';
                    ToolTip = 'Distribution Assigned Orders';
                    Image = View;
                    Visible = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#37729 Pending - no longer needed';
                    ObsoleteTag = '26.0';
                    trigger OnAction()
                    var
                        SalesHeader: Record "Sales Header";
                        BETFNDistributionAssignedSalesOrders: Page "BET FN Distrn Assgd Sales Ords";
                    begin
                        Clear(BETFNDistributionAssignedSalesOrders);
                        SalesHeader := Rec;
                        SalesHeader.SetRecFilter();
                        BETFNDistributionAssignedSalesOrders.SetTableView(SalesHeader);
                        BETFNDistributionAssignedSalesOrders.LookupMode(true);
                        BETFNDistributionAssignedSalesOrders.Run();
                    end;
                }
                action("BET FN Distribution &Assigned Orders")
                {
                    AccessByPermission = tabledata "BET FN Distribution Hdr Sale" = r;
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
            action("BET FN InsertAdvancedTexts")
            {
                AccessByPermission = tabledata "BET FN Advanced Text Mgt Hdr" = rim;
                ApplicationArea = All;
                Caption = 'Insert Advanced Texts (Fashion)';
                ToolTip = 'Insert Advanced Texts';
                Image = Text;

                trigger OnAction()
                var
                    BETFNAdvancedTextMgt: Codeunit "BET FN Advanced Text Mgt";
                    RecRef: RecordRef;

                begin
                    // [licensing]
                    BETFNLicenseCheckMgt.CheckLicense();

                    CurrPage.SaveRecord();
                    RecRef.GetTable(Rec);
                    BETFNAdvancedTextMgt.InsertAdvancedTexts(RecRef, false, Rec.FieldNo("Sell-to Customer No."), true);
                end;
            }
            group("BET FN Advanced Texts")
            {
                Caption = 'Advanced Texts';
                action("BET FN EditAdvancedTexts")
                {
                    AccessByPermission = tabledata "BET FN Advanced Text Mgt Hdr" = rim;
                    ApplicationArea = All;
                    Caption = 'Edit Advanced Texts';
                    ToolTip = 'Edit Advanced Texts';
                    Image = LotInfo;

                    trigger OnAction()
                    var
                        BETFNAdvancedTextMgt: Codeunit "BET FN Advanced Text Mgt";
                        RecRef: RecordRef;
                    begin
                        // [licensing]
                        BETFNLicenseCheckMgt.CheckLicense();

                        RecRef.GetTable(Rec);
                        BETFNAdvancedTextMgt.EditAdvancedText(RecRef, false);
                    end;
                }
            }
        }
        addlast(Approval)
        {
            action("BET FN SetCustomerBlockReason")
            {
                AccessByPermission = tabledata "BET FN Customer Block Reason" = r;
                ApplicationArea = All;
                Caption = 'Set/modify customer block reason';
                ToolTip = 'Set/modify customer block reason';
                Image = VoidCheck;

                trigger OnAction()
                var
                    BETFNCustomerBlockReasonMgt: Codeunit "BET FN Customer Block Rsn Mgt";
                begin
                    // [licensing]
                    BETFNLicenseCheckMgt.CheckLicense();

                    BETFNCustomerBlockReasonMgt.CallChangeCustomerBlockOnSalesHeader(Rec);
                end;
            }
        }

        addlast("Create Purchase Document")
        {
            action("BET FN Create Purchase Orders (Special)")
            {
                AccessByPermission = tabledata "Purchase Header" = rim;
                ApplicationArea = All;
                Caption = 'Create Purchase Orders (Special)';
                ToolTip = 'Create Purchase Orders (Special)';
                Image = MakeOrder;

                trigger OnAction()
                var
                    BETFNCreatePurchOrderFromSalesOr: Codeunit "BET FN Crt Purch Ord Frm Sales";
                    ConfirmManagement: Codeunit "Confirm Management";
                    CreatePurchaseOrderQst: Label 'Should for sales order %1 create purchase orders?', Comment = '%1';
                begin
                    // [licensing]
                    BETFNLicenseCheckMgt.CheckLicense();

                    if not ConfirmManagement.GetResponse(StrSubstNo(CreatePurchaseOrderQst, Rec."No."), false) then
                        exit;
                    BETFNCreatePurchOrderFromSalesOr.Run(Rec);
                end;
            }
        }

        addafter("Archive Document")
        {
            action("BET FN Create Label Print Job")
            {
                AccessByPermission = tabledata "BET FN Label Print Job Header" = rim;
                ApplicationArea = All;
                Caption = 'Create Label Print Job';
                Image = PrintForm;
                ToolTip = 'One label print job per label type of the used items in the sales order will be created.';

                trigger OnAction()
                var
                    BETFNLabelPrintJobMgt: Codeunit "BET FN Label Print Job Mgt";
                begin
                    // [licensing]
                    BETFNLicenseCheckMgt.CheckLicense();
                    BETFNLabelPrintJobMgt.CreateLabelPrintJobFromSalesOrder(Rec, false, false, false, true);
                end;
            }
        }

        addafter(IncomingDocument)
        {
            action("BET FN Fill Original Quantity")
            {
                ApplicationArea = All;
                Caption = 'Fill Original Quantity';
                ToolTip = 'Updates Original Quantity with Quantity for item lines and overwrites previous values.';
                Image = UpdateDescription;

                trigger OnAction()
                var
                    BETFNSalesLineFunctions: Codeunit "BET FN Sales Line Functions";
                    UpdatedLines: Integer;
                    OriginalQtyFilledMsg: Label '%1 sales lines updated.', Comment = '%1 is the number of lines that have been updated.';
                begin

                    UpdatedLines := BETFNSalesLineFunctions.FillOriginalQuantityFromHeader(Rec);
                    Message(OriginalQtyFilledMsg, UpdatedLines);
                end;
            }
            action("BET FN Create &Keep In Stock Qties.")
            {
                AccessByPermission = tabledata "BET FN Keep In Stock Qties" = rim;
                ApplicationArea = All;
                Caption = 'Create Keep in Stock Qties.';
                ToolTip = 'Create Keep in Stock Qties.';
                Image = CreateForm;

                trigger OnAction()
                var
                    BETFNKeepInStockMgt: Codeunit "BET FN Keep In Stock Mgt";
                    ConfirmManagement: Codeunit "Confirm Management";
                    CreateKeepInStockQtyQst: Label 'Would you like to create the keep in stock quantities?';
                begin
                    // [licensing]
                    BETFNLicenseCheckMgt.CheckLicense();
                    if not ConfirmManagement.GetResponse(CreateKeepInStockQtyQst, false) then
                        exit;

                    BETFNKeepInStockMgt.CreateKeepInStockQtyFromSalesOrder(Rec, true);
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
                        SalesLineFunctions: Codeunit "BET FN Sales Line Functions";
                    begin
                        // [licensing]
                        BETFNLicenseCheckMgt.CheckLicense();
                        SalesLineFunctions.SetQtyToShipToOutstanding(Rec);
                        CurrPage.Update(false);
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
                        SalesLineFunctions: Codeunit "BET FN Sales Line Functions";
                    begin
                        // [licensing]
                        BETFNLicenseCheckMgt.CheckLicense();
                        SalesLineFunctions.SetQtyToReceiveToZero(Rec);
                        CurrPage.Update(false);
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
                        SalesLineFunctions: Codeunit "BET FN Sales Line Functions";
                    begin
                        // [licensing]
                        BETFNLicenseCheckMgt.CheckLicense();
                        SalesLineFunctions.SetQtyToInvoiceFromShippedNotInvoiced(Rec);
                        CurrPage.Update(false);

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
                        SalesLineFunctions: Codeunit "BET FN Sales Line Functions";
                    begin
                        // [licensing]
                        BETFNLicenseCheckMgt.CheckLicense();
                        SalesLineFunctions.SetQtyToInvoiceZero(Rec);
                        CurrPage.Update(false);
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
                        SalesLineFunctions: Codeunit "BET FN Sales Line Functions";
                    begin
                        // [licensing]
                        BETFNLicenseCheckMgt.CheckLicense();
                        SalesLineFunctions.SetQtyToInvoiceFromQtyToShip(Rec);
                        CurrPage.Update(false);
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
                    BETFNLicenseCheckMgt.CheckLicense();

                    Report.RunModal(Report::"Batch Post Sales Orders", true, true, Rec);
                    CurrPage.Update(false);
                end;
            }
        }

        addlast("F&unctions")
        {
            group("BET FN Print")
            {
                Caption = 'Print/Send';
                action("BET FN Send item request mail")
                {
                    AccessByPermission = tabledata "BET FN Item Request Header" = r;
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

        addfirst("O&rder")
        {
            action("BET FN Extended Statistics")
            {
                Caption = 'Extended Statistics';
                Image = Statistics;
                ApplicationArea = All;
                ToolTip = 'Extended Statistics.';

                trigger OnAction()
                var
                    BETFNExtendedDocumentStatistic: Page "BET FN Ext. Doc. Statistic";
                begin
                    // [licensing]
                    BETFNLicenseCheckMgt.CheckLicense();

                    BETFNExtendedDocumentStatistic.SetSourceDoc(Rec);
                    BETFNExtendedDocumentStatistic.Run();
                end;
            }

            action("BET FN Visual Overview")
            {
                Caption = 'Visual Overview';
                Image = View;
                ApplicationArea = All;
                ToolTip = 'Opens a visual overview of the items ordered in the sales lines.';

                trigger OnAction()
                var
                    VisualDocMgt: Codeunit "Visual Doc. Mgt.";
                    VisualDocSortingBy: Enum "Visual Doc. Sorting By";
                begin
                    // [licensing]
                    BETFNLicenseCheckMgt.CheckLicense();

                    VisualDocMgt.ShowVisualDocOverview(Database::"Sales Line", Rec."Document Type".AsInteger(), Rec."No.", VisualDocSortingBy::" ");
                end;
            }
        }
        addlast("F&unctions")
        {
            action("BET FN Set Drop Shipment for All Lines")
            {
                ApplicationArea = All;
                Caption = 'Set Drop Shipment for All Lines';
                ToolTip = 'Marks all item lines in the sales order as drop shipment.';
                Image = Shipment;

                trigger OnAction()
                var
                    BETFNSalesLineFunctions: Codeunit "BET FN Sales Line Functions";
                    ConfirmManagement: Codeunit "Confirm Management";
                begin
                    // [licensing]
                    BETFNLicenseCheckMgt.CheckLicense();

                    if not ConfirmManagement.GetResponse(StrSubstNo(SetDropShipmentForAllLinesQst, Rec."No."), false) then
                        exit;

                    BETFNSalesLineFunctions.SetDropShipmentForAllLines(Rec, true);
                    CurrPage.Update(false);
                end;
            }
            action("BET FN UpdateCommission")
            {
                AccessByPermission = tabledata "BET FN Commission Line 2" = rim;
                Caption = 'Update Commission';
                ToolTip = 'Create new Commission lines. Existing Lines would be deleted.';
                Image = RefreshLines;
                ApplicationArea = All;
                trigger OnAction()
                var
                    BETFNSalesHeaderFunctions: Codeunit "BET FN Sales Header Functions";
                begin
                    BETFNSalesHeaderFunctions.UpdateCommissionFromSalesOrder(Rec, true);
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
            actionref("BET FN Visual Overview_Promoted"; "BET FN Visual Overview")
            {
            }
            actionref("BET FN Set Drop Shipment for All Lines_Promoted"; "BET FN Set Drop Shipment for All Lines")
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
        addafter("Create &Warehouse Shipment_Promoted")
        {
            actionref("BET FN Create  (Pick.Prop.)_Promoted"; "BET FN Create  (Pick.Prop.)")
            {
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

        UpdateWhseShipmentCreationActionVisibility();
    end;

    trigger OnAfterGetCurrRecord()
    var
        BETFNSalesHeaderFunctions: Codeunit "BET FN Sales Header Functions";
    begin
        CurrPage."BET FN ICDS Factbox".Page.SetSourceRecord(Rec);
        BETFNSalesHeaderFunctions.SetVASVisibility(Rec, VASFactboxVisibleDocument, VASFactboxVisibleItem);
        BETFNSalesHeaderFunctions.SetReceivingAddressFieldsEditable(Rec, ReceivingAddressFieldsEditable);
    end;

    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        BETFNLicenseCheckMgt: Codeunit "BET FN License Check Mgt";
        BETFNMDEGeneralMgt: Codeunit "BET FN MDE General Mgt";
        SetDropShipmentForAllLinesQst: Label 'Set drop shipment for all item lines in sales order %1?', Comment = '%1 is the sales order number.';
        Cancel_G: Boolean;
        OpenMatrix_G: Boolean;
        UseAssignedColours: Boolean;
        VASFactboxVisibleDocument: Boolean;
        VASFactboxVisibleItem: Boolean;
        ShowMicrosoftWhseShipmentCreationAction: Boolean;
        ShowFashionWhseShipmentCreationAction: Boolean;

        ReceivingAddressFieldsEditable: Boolean;
        LastScanSize_G: Code[10];
        ItemNo2_G: Code[20];
        LastEAN_G: Code[50];
        LastScanItemNo_G: Code[20];
        LastScanColour_G: Code[35];
        QtyScannedLastSKU_G: Decimal;
        QtyTotalScanned_G: Decimal;
        LastScanColourText_G: Text[50];
        LastScanItemDescription_G: Text[50];


    local procedure UpdateWhseShipmentCreationActionVisibility()
    begin
        ShowMicrosoftWhseShipmentCreationAction := BETFNFashionSetup."Show Whse. Shpt. Crt. in SO" in [BETFNFashionSetup."Show Whse. Shpt. Crt. in SO"::All, BETFNFashionSetup."Show Whse. Shpt. Crt. in SO"::Microsoft];
        ShowFashionWhseShipmentCreationAction := BETFNFashionSetup."Show Whse. Shpt. Crt. in SO" in [BETFNFashionSetup."Show Whse. Shpt. Crt. in SO"::All, BETFNFashionSetup."Show Whse. Shpt. Crt. in SO"::Fashion];
    end;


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
    [Obsolete('#39910 Pending removal - Remove. Use CheckLicense() in CU "BET FN License Check Mgt"', '27.0')]
    local procedure CheckLicence(): Boolean;
    var
        BETFNLicenseCheckMgt1: Codeunit "BET FN License Check Mgt";
    begin
        // [licensing]
        BETFNLicenseCheckMgt1.CheckLicense();
    end;

    /// <summary>
    /// Validates the ScanField controladdin.
    /// </summary>
    /// <param name="Value">The new value of the ScanField.</param>
    local procedure ValidateScanField(Value: Text)
    var
        BETFNSalesHeaderFunctions: Codeunit "BET FN Sales Header Functions";
        Barcode: Code[20];
        ErrorText: Text;
    begin
        if OpenMatrix_G then
            Cancel_G := false;

        Barcode := CopyStr(Value, 1, MaxStrLen(Barcode));

        if not BETFNSalesHeaderFunctions.HandleScanFieldValidate(Barcode, Rec, Cancel_G, OpenMatrix_G, ErrorText) then
            PlaySound(Enum::"BET ADD AudioType"::ErrorScan, GetLastErrorText())
        else
            PlaySound(Enum::"BET ADD AudioType"::Success, '');

        // InsertSalesLinesFromScanfield clears Barcode at the end -> Reassign Value for now
        Barcode := CopyStr(Value, 1, MaxStrLen(Barcode));

        BETFNSalesHeaderFunctions.GetLastScanInformation(Rec, Barcode,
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

    /// <summary>
    /// Play sound and show user message on Sales Order Page
    /// </summary>
    /// <param name="BETADDAudioType">Audio Type</param>
    /// <param name="Message">Message Text</param>
    local procedure PlaySound(BETADDAudioType: Enum "BET ADD AudioType"; Message: Text)
    begin
        if BETFNMDEGeneralMgt.PlaySound() then begin
            CurrPage."BET FN SoundHandler".Play(BETADDAudioType);
            Sleep(50); // Sound vollständig abspielen
        end;

        if Message <> '' then
            BETFNMDEGeneralMgt.ShowErrorText(Message);
    end;
}
