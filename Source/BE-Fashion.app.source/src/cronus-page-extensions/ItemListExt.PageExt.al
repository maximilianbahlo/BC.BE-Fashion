/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407713 "Item List Ext" extends "Item List"
{

    layout
    {
        addafter("No.")
        {
            field("No. 2"; "No. 2")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the No. 2.';
            }
        }

        addafter("Vendor No.")
        {
            field("Vendor Name"; "Vendor Name")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Vendor Name.';
            }
        }

        addafter("Item Category Code")
        {
            field("Item Category Description"; "Item Category Description")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Item Category Description.';
            }
            field("Country/Region of Origin Code"; "Country/Region of Origin Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Country/Region of Origin Code.';
            }
            field("Country/Region Purchased Code"; "Country/Region Purchased Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Country/Region Purchased Code.';
            }
            field("Gross Weight"; "Gross Weight")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Gross Weight.';
            }
            field("Net Weight"; "Net Weight")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Net Weight.';
            }
            field("No Check Unit Cost necessary"; "No Check Unit Cost necessary")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies if a check of the Unit Cost is not necessary.';
            }
        }

        addlast(Control1)
        {
            field("Description 2"; "Description 2")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Description 2.';
            }
            field("Model Status"; "Model Status")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Model Status.';
            }
            field(Division; Division)
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Division.';
            }
            field("Division Description"; "Division Description")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Division Description.';
            }
            field("Main Waregroup"; "Main Waregroup")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Main Waregroup.';
            }
            field("Main Waregroup Description"; "Main Waregroup Description")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Main Waregroup Description.';
            }
            field(Brand; Brand)
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Brand.';
            }
            field("Brand Description"; "Brand Description")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Brand Description.';
            }
            field(Collection; Collection)
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Collection.';
            }
            field("Collection Description"; "Collection Description")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Collection Description.';
            }
            field(Season; Season)
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Season.';
            }
        }

        addfirst(factboxes)
        {
            part(Control5079261; "Fashion Item Detail Part")
            {
                ApplicationArea = All;
                SubPageLink = "No." = FIELD("No."),
                              "Date Filter" = FIELD("Date Filter"),
                              "Global Dimension 1 Filter" = FIELD("Global Dimension 1 Filter"),
                              "Global Dimension 2 Filter" = FIELD("Global Dimension 1 Filter"),
                              "Location Filter" = FIELD("Location Filter"),
                              "Drop Shipment Filter" = FIELD("Drop Shipment Filter"),
                              "Bin Filter" = FIELD("Bin Filter"),
                              "Variant Filter" = FIELD("Variant Filter"),
                              "Lot No. Filter" = FIELD("Lot No. Filter"),
                              "Serial No. Filter" = FIELD("Serial No. Filter");
            }
            part(Control5079206; "Model Assigned Colours FactBox")
            {
                ApplicationArea = All;
                SubPageLink = "Item No." = FIELD("No.");
                Visible = true;
            }
        }
    }

    actions
    {
        addfirst(Item)
        {
            action(Card)
            {
                ApplicationArea = All;
                Caption = 'Card';
                Tooltip = 'Card';
                Image = ViewPage;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    case "Item Type" of
                        "Item Type"::Production:
                            Page.Run(Page::"Model Card", Rec);
                        else
                            Page.Run(Page::"Item Card", Rec);
                    end;
                end;
            }
        }

        addafter("Va&riants")
        {
            action(AdvancedTexts)
            {
                ApplicationArea = All;
                Caption = 'Advanced Texts';
                Tooltip = 'Advanced Texts';
                Image = Text;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    AdvancedTextMgt_LC: Codeunit "Advanced Text Mgt.";
                    RecordRef_LRR: RecordRef;
                begin
                    // TB
                    RecordRef_LRR.GetTable(Rec);
                    AdvancedTextMgt_LC.EditAdvancedText(RecordRef_LRR, true);
                end;
            }
            action("&Picture")
            {
                ApplicationArea = All;
                Caption = '&Picture';
                Tooltip = '&Picture';
                Image = Picture;
                RunObject = Page "Item Picture Part";
                RunPageLink = "No." = FIELD("No."),
                                  "Date Filter" = FIELD("Date Filter"),
                                  "Global Dimension 1 Filter" = FIELD("Global Dimension 1 Filter"),
                                  "Global Dimension 2 Filter" = FIELD("Global Dimension 2 Filter"),
                                  "Location Filter" = FIELD("Location Filter"),
                                  "Drop Shipment Filter" = FIELD("Drop Shipment Filter"),
                                  "Variant Filter" = FIELD("Variant Filter");
            }
        }

        addafter("&Phys. Inventory Ledger Entries")
        {
            action("Deducer Entries")
            {
                ApplicationArea = All;
                Caption = 'Deducer Entries';
                Tooltip = 'Deducer Entries';
                Image = ValueLedger;
                RunObject = Page "Price Management Entries";
                RunPageLink = "Item No." = FIELD("No.");
                RunPageView = SORTING("Entry No.");
            }
            action("Sales Bonus Entries")
            {
                ApplicationArea = All;
                Caption = 'Sales Bonus Entries';
                Tooltip = 'Sales Bonus Entries';
                Image = EntriesList;
                RunObject = Page "Sales Bonus Entries";
                RunPageLink = "Item No." = FIELD("No.");
            }
            action("Correction Entries")
            {
                ApplicationArea = All;
                Caption = 'Correction Entries';
                Tooltip = 'Correction Entries';
                Image = EntriesList;
                RunObject = Page "Correction Entry Item";
                RunPageLink = "Item No." = FIELD("No.");
                RunPageView = SORTING("Item No.", "Correction Done");
            }
            action("NOS Sales Entry to Replenish")
            {
                ApplicationArea = All;
                Caption = 'NOS Sales Entry to Replenish';
                Tooltip = 'NOS Sales Entry to Replenish';
                Image = EntriesList;
                RunObject = Page "NOS Sales Entry to Replenish";
                RunPageLink = "Item No." = FIELD("No.");
                RunPageView = SORTING("Item No.");
            }
        }

        addafter("Adjust Item Cost/Price")
        {
            action("Manual Restocking")
            {
                ApplicationArea = All;
                Caption = 'Manual Restocking';
                Tooltip = 'Manual Restocking';
                Image = TransferToLines;

                trigger OnAction()
                var
                    InventoryMatrixRestacking_LP: Page "Inventory Matrix Restacking";
                begin
                    InventoryMatrixRestacking_LP.SetRecord(Rec);
                    InventoryMatrixRestacking_LP.Run();
                end;
            }
        }

        addfirst(Availability)
        {
            group(Action5079301)
            {
                Caption = 'Inventory';
                Image = Inventory;
                action("Items b&y colours and sizes")
                {
                    ApplicationArea = All;
                    Caption = 'Items b&y colours and sizes';
                    Tooltip = 'Items b&y colours and sizes';
                    Image = ItemTrackingLines;
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        InventoryMatrix_LP: Page "Inventory Matrix";
                    begin
                        Clear(InventoryMatrix_LP);
                        InventoryMatrix_LP.SetItemNoFilter("No.");
                        InventoryMatrix_LP.RunModal();
                    end;
                }
                action("Advanced Inventory Information")
                {
                    ApplicationArea = All;
                    Caption = 'Advanced Inventory Information';
                    Tooltip = 'Advanced Inventory Information';
                    Image = ItemTracing;
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        AdvancedInventoryInformation_LP: Page "Advanced InventoryInformation";
                    begin
                        Clear(AdvancedInventoryInformation_LP);
                        AdvancedInventoryInformation_LP.SetItemFilter("No.");
                        AdvancedInventoryInformation_LP.Run();
                    end;
                }
            }
        }

        movefirst(Action5079301; "Items b&y Location")

        addlast("&Item Availability by")
        {
            action(Timeline)
            {
                ApplicationArea = Advanced;
                Caption = 'Timeline';
                Image = Timeline;
                ToolTip = 'Get a graphical view of an item''s projected inventory based on future supply and demand events, with or without planning suggestions. The result is a graphical representation of the inventory profile.';

                trigger OnAction()
                begin
                    ShowTimelineFromItem(Rec);
                end;
            }
            action(Calculated)
            {
                ApplicationArea = All;
                Caption = 'Calculated';
                Tooltip = 'Calculated';
                Image = ItemAvailability;
                RunObject = Page "Whole Sale Availability";
                RunPageLink = "Item No." = FIELD("No.");
                RunPageView = SORTING("Item No.", "Colour Code");
            }
            action("Item Availibilitymatrix")
            {
                ApplicationArea = All;
                Caption = 'Item Availibilitymatrix';
                Tooltip = 'Item Availibilitymatrix';
                Image = Reconcile;

                trigger OnAction()
                var
                    ItemAvailabilityMatrix_LP: Page "Item Availability Matrix";
                begin
                    Clear(ItemAvailabilityMatrix_LP);
                    ItemAvailabilityMatrix_LP.SetItemNoFilter("No.");
                    ItemAvailabilityMatrix_LP.RunModal();
                end;
            }
        }

        addlast(Production)
        {
            action(Action5079235)
            {
                ApplicationArea = All;
                Caption = '&Reservation Entries';
                Tooltip = '&Reservation Entries';
                Image = ReservationLedger;
                RunObject = Page "Reservation Entries";
                RunPageLink = "Reservation Status" = CONST(Reservation),
                                      "Item No." = FIELD("No.");
                RunPageView = SORTING("Item No.", "Variant Code", "Location Code", "Reservation Status");
            }
            action(Action5079234)
            {
                ApplicationArea = All;
                Caption = '&Value Entries';
                Tooltip = '&Value Entries';
                Image = ValueLedger;
                RunObject = Page "Value Entries";
                RunPageLink = "Item No." = FIELD("No.");
                RunPageView = SORTING("Item No.");
            }
            action(Action5079232)
            {
                ApplicationArea = All;
                Caption = 'Item &Tracking Entries';
                Tooltip = 'Item &Tracking Entries';
                Image = ItemTrackingLedger;

                trigger OnAction()
                var
                    ItemTrackingDocMgt: Codeunit "Item Tracking Doc. Management";
                begin
                    ItemTrackingDocMgt.ShowItemTrackingForEntity(3, "No.", '', '', '');
                end;
            }
            action(Action5079230)
            {
                ApplicationArea = All;
                Caption = '&Warehouse Entries';
                Tooltip = '&Warehouse Entries';
                Image = BinLedger;
                RunObject = Page "Warehouse Entries";
                RunPageLink = "Item No." = FIELD("No.");
                RunPageView = SORTING("Item No.", "Bin Code", "Location Code", "Variant Code", "Unit of Measure Code", "Lot No.", "Serial No.", "Entry Type", Dedicated);
            }
        }
    }

}
