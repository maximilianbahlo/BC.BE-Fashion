/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407713 "BET FN Item List Ext" extends "Item List"
{

    layout
    {
        modify("Item Category Code")
        {
            Visible = ItemCategoryVisible;
        }
        modify("Vendor Item No.")
        {
            Visible = true;
        }
        addafter("No.")
        {
            field("BET FN No. 2"; Rec."No. 2")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the No. 2.';
            }
        }

        addafter("Vendor No.")
        {
            field("BET FN Vendor Name"; Rec."BET FN Vendor Name")
            {
                ApplicationArea = All;
            }
        }

        addafter("Item Category Code")
        {
            field("BET FN Item Category Desc"; Rec."BET FN Item Category Desc")
            {
                ApplicationArea = All;
                Visible = ItemCategoryVisible;
            }
            field("BET FN Country/Region of Origin Code"; Rec."Country/Region of Origin Code")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Country/Region of Origin Code.';
            }
            field("BET FN Country/Region Purchased Code"; Rec."Country/Region Purchased Code")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Country/Region Purchased Code.';
            }
            field("BET FN Gross Weight"; Rec."Gross Weight")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Gross Weight.';
            }
            field("BET FN Net Weight"; Rec."Net Weight")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Net Weight.';
            }
            field("BET FN No Check Unit Cost Nec"; Rec."BET FN No Check Unit Cost Nec")
            {
                ApplicationArea = All;
            }
        }

        addafter(InventoryField)
        {
            field("BET FN Outst. Purch. Order Qty."; Rec."Qty. on Purch. Order")
            {
                ApplicationArea = Basic, Suite;
            }
            field("BET FN Outst. Sales Order Qty."; Rec."Qty. on Sales Order")
            {
                ApplicationArea = Basic, Suite;
            }
            field("BET FN Qty. Sold"; Rec."Sales (Qty.)")
            {
                ApplicationArea = Basic, Suite;
                ToolTip = 'Specifies the quantity of items sold.';
            }
        }

        addlast(Control1)
        {
            field("BET FN Description 2"; Rec."Description 2")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Description 2.';
            }
            field("BET FN Model Status"; Rec."BET FN Model Status")
            {
                ApplicationArea = All;
            }
            field("BET FN Division"; Rec."BET FN Division")
            {
                ApplicationArea = All;
                Visible = DivisionVisible;
            }
            field("BET FN Division Description"; Rec."BET FN Division Description")
            {
                ApplicationArea = All;
                Visible = DivisionVisible;
            }
            field("BET FN Main Waregroup"; Rec."BET FN Main Waregroup")
            {
                ApplicationArea = All;
                Visible = MainWaregroupVisible;
            }
            field("BET FN Main Waregroup Desc"; Rec."BET FN Main Waregroup Desc")
            {
                ApplicationArea = All;
                Visible = MainWaregroupVisible;
            }
            field("BET FN Brand"; Rec."BET FN Brand")
            {
                ApplicationArea = All;
            }
            field("BET FN Brand Description"; Rec."BET FN Brand Description")
            {
                ApplicationArea = All;
            }
            field("BET FN Collection"; Rec."BET FN Collection")
            {
                ApplicationArea = All;
            }
            field("BET FN Collection Description"; Rec."BET FN Collection Description")
            {
                ApplicationArea = All;
            }
            field("BET FN Season"; Rec."BET FN Season")
            {
                ApplicationArea = All;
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

        addfirst(navigation)
        {
            action("BET FN Card2")
            {
                ApplicationArea = All;
                Caption = 'Card';
                ToolTip = 'Card';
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
                ToolTip = 'Advanced Texts';
                Image = Text;

                trigger OnAction()
                var
                    BETFNAdvancedTextMgt: Codeunit "BET FN Advanced Text Mgt";
                    RecordRef: RecordRef;
                begin
                    // TB
                    RecordRef.GetTable(Rec);
                    BETFNAdvancedTextMgt.EditAdvancedText(RecordRef, true);
                end;
            }
            action("BET FN &Picture")
            {
                ApplicationArea = All;
                Caption = 'Picture';
                ToolTip = 'Picture';
                Image = Picture;
                RunObject = page "BET FN Item Picture Part";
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
                ToolTip = 'Deducer Entries';
                Image = ValueLedger;
                RunObject = page "BET FN Price Mgt Entries";
                RunPageLink = "Item No." = field("No.");
                RunPageView = sorting("Entry No.");
            }
            action("BET FN Sales Bonus Entries")
            {
                ApplicationArea = All;
                Caption = 'Sales Bonus Entries';
                ToolTip = 'Sales Bonus Entries';
                Image = EntriesList;
                RunObject = page "BET FN Sales Bonus Entries";
                RunPageLink = "Item No." = field("No.");
            }
            action("BET FN Correction Entries")
            {
                ApplicationArea = All;
                Visible = LegacyItemCorrectionVisible;
                ObsoleteState = Pending;
                ObsoleteReason = '#47993. Pending removal - moved to separate app (will be removed in 30.2)';
                ObsoleteTag = '28.2';
                Caption = 'Correction Entries';
                ToolTip = 'Correction Entries';
                Image = EntriesList;
                RunObject = page "BET FN Correction Entry Item";
                RunPageLink = "Item No." = field("No.");
                RunPageView = sorting("Item No.", "Correction Done");
            }
            action("BET FN NOS Sales Entry To Replenish")
            {
                ApplicationArea = All;
                Caption = 'NOS Sales Entry to Replenish';
                ToolTip = 'NOS Sales Entry to Replenish';
                Image = EntriesList;
                RunObject = page "BET FN NOS Sales Ent To Rplnsh";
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
                ToolTip = 'Manual Restocking';
                Image = TransferToLines;

                trigger OnAction()
                var
                    BETFNInventoryMatrixRstkg: Page "BET FN Inventory Matrix Rstkg";
                begin
                    BETFNInventoryMatrixRstkg.SetRecord(Rec);
                    BETFNInventoryMatrixRstkg.Run();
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
                    Caption = 'Inventory Matrix';
                    ToolTip = 'Inventory Matrix';
                    Image = ItemTrackingLines;

                    trigger OnAction()
                    var
                        BETFNInventoryMatrix: Page "BET FN Inventory Matrix";
                    begin
                        Clear(BETFNInventoryMatrix);
                        BETFNInventoryMatrix.SetItemFilter(Rec."No.");
                        BETFNInventoryMatrix.RunModal();
                    end;
                }
                action("BET FN Advanced Inventory Information")
                {
                    ApplicationArea = All;
                    Caption = 'Advanced Inventory Information';
                    ToolTip = 'Advanced Inventory Information';
                    Image = ItemTracing;

                    trigger OnAction()
                    var
                        BETFNAdvancedInvtInfo: Page "BET FN Advanced Invt Info";
                    begin
                        Clear(BETFNAdvancedInvtInfo);
                        BETFNAdvancedInvtInfo.SetItemFilter(Rec."No.");
                        BETFNAdvancedInvtInfo.Run();
                    end;
                }
            }
        }

        addlast("&Item Availability by")
        {
            action("BET FN Calculated")
            {
                ApplicationArea = All;
                Caption = 'Calculated';
                ToolTip = 'Calculated';
                Image = ItemAvailability;
                RunObject = page "BET FN Whole Sale Availability";
                RunPageLink = "Item No." = field("No.");
                RunPageView = sorting("Item No.", "Colour Code");
            }
            action("BET FN Item Availibilitymatrix")
            {
                ApplicationArea = All;
                Caption = 'Item Availibility Matrix';
                ToolTip = 'View the availability for an item.';
                Image = Reconcile;

                trigger OnAction()
                var
                    BETFNItemAvailabilityMtx: Page "BET FN Item Availability Mtx";
                begin
                    Clear(BETFNItemAvailabilityMtx);
                    BETFNItemAvailabilityMtx.SetItemNoFilter(Rec."No.");
                    BETFNItemAvailabilityMtx.RunModal();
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
                RunObject = page "Reservation Entries";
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
                RunObject = page "Value Entries";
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
                RunObject = page "Warehouse Entries";
                RunPageLink = "Item No." = field("No.");
                RunPageView = sorting("Item No.", "Bin Code", "Location Code", "Variant Code", "Unit of Measure Code", "Lot No.", "Serial No.", "Entry Type", Dedicated);
            }
        }
        addlast(Category_Process)
        {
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
    analysisviews
    {
        addlast
        {
            analysisview("Items by Vendor")
            {
                DefinitionFile = '././Analysis/Items by Vendor.analysis.json';
                Caption = 'Items by Vendor';
                ToolTip = 'View items with open quantities by vendor.';
                Visible = true;
            }
            analysisview("Items by Season")
            {
                DefinitionFile = '././Analysis/Items by Season.analysis.json';
                Caption = 'Items by Season';
                ToolTip = 'View items with open quantities by season.';
                Visible = true;
            }
            analysisview("Items by Item Category")
            {
                DefinitionFile = '././Analysis/Items by Item Category.analysis.json';
                Caption = 'Items by Item Category';
                ToolTip = 'View items with open quantities by item category.';
                Visible = true;
            }
        }
    }

    trigger OnOpenPage()
    var
        BETFNFashionCheckMgt: Codeunit "BET FN Fashion Check Mgt";
        BETFNFeatureKeyMig: Codeunit "BET FN Feature Key Mig";
    begin
        ItemCategoryVisible := BETFNFashionCheckMgt.GetItemCategoryFieldVisibility(Page::"Item List");
        MainWaregroupVisible := BETFNFashionCheckMgt.GetMainWaregroupFieldVisibility(Page::"Item List");
        DivisionVisible := BETFNFashionCheckMgt.GetDivisionFieldVisibility(Page::"Item List");
        LegacyItemCorrectionVisible := not BETFNFeatureKeyMig.IsItemCorrectionEnabled();
    end;

    var
        DivisionVisible: Boolean;
        MainWaregroupVisible: Boolean;
        ItemCategoryVisible: Boolean;
        LegacyItemCorrectionVisible: Boolean;
}

