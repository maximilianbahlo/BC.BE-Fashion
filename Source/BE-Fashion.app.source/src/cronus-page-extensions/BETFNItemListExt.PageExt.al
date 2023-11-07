/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407713 "BET FN Item List Ext" extends "Item List"
{

    layout
    {
        addafter("No.")
        {
            field("BET FN No. 2"; Rec."No. 2")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the No. 2.';
            }
        }

        addafter("Vendor No.")
        {
            field("BET FN Vendor Name"; Rec."BET FN Vendor Name")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Vendor Name.';
            }
        }

        addafter("Item Category Code")
        {
            field("BET FN Item Category Desc"; Rec."BET FN Item Category Desc")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Item Category Description.';
            }
            field("BET FN Country/Region of Origin Code"; Rec."Country/Region of Origin Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Country/Region of Origin Code.';
            }
            field("BET FN Country/Region Purchased Code"; Rec."Country/Region Purchased Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Country/Region Purchased Code.';
            }
            field("BET FN Gross Weight"; Rec."Gross Weight")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Gross Weight.';
            }
            field("BET FN Net Weight"; Rec."Net Weight")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Net Weight.';
            }
            field("BET FN No Check Unit Cost Nec"; Rec."BET FN No Check Unit Cost Nec")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies if a check of the Unit Cost is not necessary.';
            }
        }

        addlast(Control1)
        {
            field("BET FN Description 2"; Rec."Description 2")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Description 2.';
            }
            field("BET FN Model Status"; Rec."BET FN Model Status")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Model Status.';
            }
            field("BET FN Division"; Rec."BET FN Division")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Division.';
            }
            field("BET FN Division Description"; Rec."BET FN Division Description")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Division Description.';
                Visible = DivisionVisible;
            }
            field("BET FN Main Waregroup"; Rec."BET FN Main Waregroup")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Main Waregroup.';
                Visible = MainWaregroupVisible;
            }
            field("BET FN Main Waregroup Desc"; Rec."BET FN Main Waregroup Desc")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Main Waregroup Description.';
            }
            field("BET FN Brand"; Rec."BET FN Brand")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Brand.';
            }
            field("BET FN Brand Description"; Rec."BET FN Brand Description")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Brand Description.';
            }
            field("BET FN Collection"; Rec."BET FN Collection")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Collection.';
            }
            field("BET FN Collection Description"; Rec."BET FN Collection Description")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Collection Description.';
            }
            field("BET FN Season"; Rec."BET FN Season")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Season.';
            }
        }

        addfirst(factboxes)
        {
            part("BET FN Fashion Item Dtl Part"; "BET FN Fashion Item Dtl Part")
            {
                ApplicationArea = All;
                SubPageLink = "No." = field("No."),
                              "Date Filter" = field("Date Filter"),
                              "Global Dimension 1 Filter" = field("Global Dimension 1 Filter"),
                              "Global Dimension 2 Filter" = field("Global Dimension 1 Filter"),
                              "Location Filter" = field("Location Filter"),
                              "Drop Shipment Filter" = field("Drop Shipment Filter"),
                              "Bin Filter" = field("Bin Filter"),
                              "Variant Filter" = field("Variant Filter"),
                              "Lot No. Filter" = field("Lot No. Filter"),
                              "Serial No. Filter" = field("Serial No. Filter");
            }
            part("BET FN Model Assgd Colrs FactB"; "BET FN Model Assgd Colrs FactB")
            {
                ApplicationArea = All;
                SubPageLink = "Item No." = field("No.");
                Visible = true;
            }
        }
    }

    actions
    {
        addfirst(Item)
        {
            action("BET FN Card")
            {
                ApplicationArea = All;
                Caption = 'Card';
                Tooltip = 'Card';
                Image = ViewPage;
                ObsoleteState = Pending;
                ObsoleteReason = '#28321 - Pending removal- This action will be removed in the future and moved to the Navigation->Item and Processing (root).';
                ObsoleteTag = '23.0';
                Visible = false;

                trigger OnAction()
                begin
                    if Rec."BET FN Ingredient" then
                        Page.Run(Page::"BET FN Ingredient Card", Rec)
                    else
                        case Rec."BET FN Item Type" of
                            Rec."BET FN Item Type"::Production:
                                Page.Run(Page::"BET FN Model Card", Rec);
                            else
                                Page.Run(Page::"Item Card", Rec);
                        end;
                end;
            }
        }
        addfirst(navigation)
        {
            action("BET FN Card2")
            {
                ApplicationArea = All;
                Caption = 'Card';
                Tooltip = 'Card';
                Image = ViewPage;

                trigger OnAction()
                begin
                    if Rec."BET FN Ingredient" then
                        Page.Run(Page::"BET FN Ingredient Card", Rec)
                    else
                        case Rec."BET FN Item Type" of
                            Rec."BET FN Item Type"::Production:
                                Page.Run(Page::"BET FN Model Card", Rec);
                            else
                                Page.Run(Page::"Item Card", Rec);
                        end;
                end;
            }
        }

        addafter("Va&riants")
        {
            action("BET FN AdvancedTexts")
            {
                ApplicationArea = All;
                Caption = 'Advanced Texts';
                Tooltip = 'Advanced Texts';
                Image = Text;

                trigger OnAction()
                var
                    AdvancedTextMgt_LC: Codeunit "BET FN Advanced Text Mgt";
                    RecordRef_LRR: RecordRef;
                begin
                    // TB
                    RecordRef_LRR.GetTable(Rec);
                    AdvancedTextMgt_LC.EditAdvancedText(RecordRef_LRR, true);
                end;
            }
            action("BET FN &Picture")
            {
                ApplicationArea = All;
                Caption = 'Picture';
                ToolTip = 'Picture';
                Image = Picture;
                RunObject = Page "BET FN Item Picture Part";
                RunPageLink = "No." = field("No."),
                                  "Date Filter" = field("Date Filter"),
                                  "Global Dimension 1 Filter" = field("Global Dimension 1 Filter"),
                                  "Global Dimension 2 Filter" = field("Global Dimension 2 Filter"),
                                  "Location Filter" = field("Location Filter"),
                                  "Drop Shipment Filter" = field("Drop Shipment Filter"),
                                  "Variant Filter" = field("Variant Filter");
            }
        }

        addafter("&Phys. Inventory Ledger Entries")
        {
            action("BET FN Deducer Entries")
            {
                ApplicationArea = All;
                Caption = 'Deducer Entries';
                Tooltip = 'Deducer Entries';
                Image = ValueLedger;
                RunObject = Page "BET FN Price Mgt Entries";
                RunPageLink = "Item No." = field("No.");
                RunPageView = SORTING("Entry No.");
            }
            action("BET FN Sales Bonus Entries")
            {
                ApplicationArea = All;
                Caption = 'Sales Bonus Entries';
                Tooltip = 'Sales Bonus Entries';
                Image = EntriesList;
                RunObject = Page "BET FN Sales Bonus Entries";
                RunPageLink = "Item No." = FIELD("No.");
            }
            action("BET FN Correction Entries")
            {
                ApplicationArea = All;
                Caption = 'Correction Entries';
                Tooltip = 'Correction Entries';
                Image = EntriesList;
                RunObject = Page "BET FN Correction Entry Item";
                RunPageLink = "Item No." = FIELD("No.");
                RunPageView = sorting("Item No.", "Correction Done");
            }
            action("BET FN NOS Sales Entry To Replenish")
            {
                ApplicationArea = All;
                Caption = 'NOS Sales Entry to Replenish';
                Tooltip = 'NOS Sales Entry to Replenish';
                Image = EntriesList;
                RunObject = Page "BET FN NOS Sales Ent To Rplnsh";
                RunPageLink = "Item No." = field("No.");
                RunPageView = sorting("Item No.");
            }
        }

        addafter("Adjust Item Cost/Price")
        {
            action("BET FN Manual Restocking")
            {
                ApplicationArea = All;
                Caption = 'Manual Restocking';
                Tooltip = 'Manual Restocking';
                Image = TransferToLines;

                trigger OnAction()
                var
                    InventoryMatrixRestacking_LP: Page "BET FN Inventory Matrix Rstkg";
                begin
                    InventoryMatrixRestacking_LP.SetRecord(Rec);
                    InventoryMatrixRestacking_LP.Run();
                end;
            }
        }

        addfirst(Availability)
        {
            group("BET FN Inventory")
            {
                Caption = 'Inventory';
                Image = Inventory;
                action("BET FN Items b&y Colours And Sizes")
                {
                    ApplicationArea = All;
                    Caption = 'Items by colours and sizes';
                    ToolTip = 'Items by colours and sizes';
                    Image = ItemTrackingLines;

                    trigger OnAction()
                    var
                        InventoryMatrix_LP: Page "BET FN Inventory Matrix";
                    begin
                        Clear(InventoryMatrix_LP);
                        InventoryMatrix_LP.SetItemFilter(Rec."No.");
                        InventoryMatrix_LP.RunModal();
                    end;
                }
                action("BET FN Advanced Inventory Information")
                {
                    ApplicationArea = All;
                    Caption = 'Advanced Inventory Information';
                    Tooltip = 'Advanced Inventory Information';
                    Image = ItemTracing;

                    trigger OnAction()
                    var
                        AdvancedInventoryInformation_LP: Page "BET FN Advanced Inventory Info";
                    begin
                        Clear(AdvancedInventoryInformation_LP);
                        AdvancedInventoryInformation_LP.SetItemFilter(Rec."No.");
                        AdvancedInventoryInformation_LP.Run();
                    end;
                }
            }
        }

        addlast("&Item Availability by")
        {
            action("BET FN Timeline")
            {
                ApplicationArea = Advanced;
                Caption = 'Timeline';
                Image = Timeline;
                ToolTip = 'Get a graphical view of an item''s projected inventory based on future supply and demand events, with or without planning suggestions. The result is a graphical representation of the inventory profile.';
                ObsoleteState = Pending;
                ObsoleteReason = '#28322 - Pending removal - action will be removed in the future';
                ObsoleteTag = '23.0';
                Visible = false;

                trigger OnAction()
                begin
                    Rec.ShowTimelineFromItem(Rec);
                end;
            }
            action("BET FN Calculated")
            {
                ApplicationArea = All;
                Caption = 'Calculated';
                Tooltip = 'Calculated';
                Image = ItemAvailability;
                RunObject = Page "BET FN Whole Sale Availability";
                RunPageLink = "Item No." = field("No.");
                RunPageView = sorting("Item No.", "Colour Code");
            }
            action("BET FN Item Availibilitymatrix")
            {
                ApplicationArea = All;
                Caption = 'Item Availibility Matrix';
                Tooltip = 'View the availability for an item.';
                Image = Reconcile;

                trigger OnAction()
                var
                    ItemAvailabilityMatrix_LP: Page "BET FN Item Availability Mtx";
                begin
                    Clear(ItemAvailabilityMatrix_LP);
                    ItemAvailabilityMatrix_LP.SetItemNoFilter(Rec."No.");
                    ItemAvailabilityMatrix_LP.RunModal();
                end;
            }
        }

        addlast(Production)
        {
            action("BET FN &Reservation Entries")
            {
                ApplicationArea = All;
                Caption = 'Reservation Entries';
                ToolTip = 'Reservation Entries';
                Image = ReservationLedger;
                RunObject = Page "Reservation Entries";
                RunPageLink = "Reservation Status" = const(Reservation),
                                      "Item No." = field("No.");
                RunPageView = sorting("Item No.", "Variant Code", "Location Code", "Reservation Status");
            }
            action("BET FN &Value Entries")
            {
                ApplicationArea = All;
                Caption = 'Value Entries';
                ToolTip = 'Value Entries';
                Image = ValueLedger;
                RunObject = Page "Value Entries";
                RunPageLink = "Item No." = field("No.");
                RunPageView = sorting("Item No.");
            }
            action("BET FN Item &Tracking Entries")
            {
                ApplicationArea = All;
                Caption = 'Item Tracking Entries';
                ToolTip = 'Item Tracking Entries';
                Image = ItemTrackingLedger;

                trigger OnAction()
                var
                    ItemTrackingDocMgt: Codeunit "Item Tracking Doc. Management";
                begin
                    ItemTrackingDocMgt.ShowItemTrackingForEntity(3, Rec."No.", '', '', '');
                end;
            }
            action("BET FN &Warehouse Entries")
            {
                ApplicationArea = All;
                Caption = 'Warehouse Entries';
                ToolTip = 'Warehouse Entries';
                Image = BinLedger;
                RunObject = Page "Warehouse Entries";
                RunPageLink = "Item No." = field("No.");
                RunPageView = sorting("Item No.", "Bin Code", "Location Code", "Variant Code", "Unit of Measure Code", "Lot No.", "Serial No.", "Entry Type", Dedicated);
            }
        }
        addlast(Category_Process)
        {
            actionref("BET FN Card_Promoted"; "BET FN Card")
            {
            }
            actionref("BET FN AdvancedTexts_Promoted"; "BET FN AdvancedTexts")
            {
            }
            actionref("BET FN Items b&y Colours And Sizes_Promoted"; "BET FN Items b&y Colours And Sizes")
            {
            }
            actionref("BET FN Advanced Inventory Information_Promoted"; "BET FN Advanced Inventory Information")
            {
            }
        }
    }

    trigger OnOpenPage()
    var
        BETFNFashionCheckMgt: Codeunit "BET FN Fashion Check Mgt";
    begin
        MainWaregroupVisible := BETFNFashionCheckMgt.GetMainWaregroupFieldVisibility(Page::"Item List");
        DivisionVisible := BETFNFashionCheckMgt.GetDivisionFieldVisibility(Page::"Item List");
    end;

    var
        DivisionVisible: Boolean;
        MainWaregroupVisible: Boolean;
}
