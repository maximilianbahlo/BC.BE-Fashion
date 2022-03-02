/// <summary>
/// [cronus-page-extensions]
/// Modules: [value-added-services] [inventory-valuation]
/// </summary>
pageextension 5079203 "BET FN Item Card Ext" extends "Item Card"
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
        addafter("Item Category Code")
        {
            field("BET FN Division"; Rec."BET FN Division")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Division.';
                Visible = DivisionVisible;
            }
            field("BET FN Main Waregroup"; Rec."BET FN Main Waregroup")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Main Waregroup.';
                Visible = MainWaregroupVisible;
            }
        }
        addlast(Item)
        {
            field("BET FN Season"; Rec."BET FN Season")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Season.';
            }
            field("BET FN Brand"; Rec."BET FN Brand")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Brand.';
            }
            field("BET FN Retail Consignment Type"; Rec."BET FN Retail Consignment Type")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Retail Consigment Type.';
            }
            field("BET FN To Correct"; Rec."BET FN To Correct")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies if the item is marked for correction.';
            }
            field("BET FN Identification Nos Type"; Rec."BET FN Identification Nos Type")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Ident Numbers Type.';
            }
            field("BET FN Label Type"; Rec."BET FN Label Type")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Label Type.';
            }
        }
        addafter("Unit Cost")
        {
            field("BET FN No Check Unit Cost Nec"; Rec."BET FN No Check Unit Cost Nec")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies if a check of the Unit Cost is not necessary.';
            }
        }
        addafter("Price Includes VAT")
        {
            field("BET FN Label Price LCY"; Rec."BET FN Label Price LCY")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Label Price (LCY).';
            }
        }
        addafter("Lead Time Calculation")
        {
            field("BET FN NOS"; Rec."BET FN NOS")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies if the Item is a "Never Out of Stock"-Item.';
            }
            field("BET FN Replenishment By"; Rec."BET FN Replenishment By")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies how the item is Replenished.';
            }
            field("BET FN NOS Starting Date"; Rec."BET FN NOS Starting Date")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the "NOS Starting Date".';
            }
            field("BET FN NOS Ending Date"; Rec."BET FN NOS Ending Date")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the "NOS Ending Date".';
            }
            field("BET FN NOS Order Limit Qty"; Rec."BET FN NOS Order Limit Qty")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the "NOS Order Limit Quantity".';
            }
            field("BET FN NOS Pick Quantity"; Rec."BET FN NOS Pick Quantity")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the "NOS Pick Quantity".';
            }
            field("BET FN Depository Item"; Rec."BET FN Depository Item")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies if the item is a Depository Item.';
            }
        }
        addlast(Purchase)
        {
            field("BET FN Purchase Type"; Rec."BET FN Purchase Type")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Purchase Type.';
            }
            field("BET FN Sales Zone"; Rec."BET FN Sales Zone")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Sales Zone.';
            }
        }
        addlast(Replenishment_Production)
        {
            field("BET FN Providing Unit Of Meas"; Rec."BET FN Providing Unit Of Meas")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Providing Unit of Measure.';
                Editable = Rec."BET FN Ingredient";
            }
        }
        addlast(content)
        {
            group("BET FN In-Season Controlling")
            {
                Caption = 'In-Season Controlling';
                field("BET FN In Seas Item Trkg Activ"; Rec."BET FN In Seas Item Trkg Activ")
                {
                    ApplicationArea = All;
                    Caption = 'Item Tracking Active';
                    Tooltip = 'Specifies if the In-Season Item Tracking is active.';
                }
                field("BET FN In Seas Show Item Trkg"; Rec."BET FN In Seas Show Item Trkg")
                {
                    ApplicationArea = All;
                    Caption = 'Show Item Tracking';
                    Tooltip = 'Specifies if the In-Season Item Tracking is shown.';
                }
            }
            group("BET FN Dimensions")
            {
                Caption = 'Dimensions';
                field("BET FN Global Dimension 1 Code"; Rec."Global Dimension 1 Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Global Dimension 1 Code.';
                }
                field("BET FN Global Dimension 2 Code"; Rec."Global Dimension 2 Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Global Dimension 2 Code.';
                }
                field("BET FN Set Item"; Rec."BET FN Set Item")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the item is a "Set Item".';
                }
                field("BET FN FDim1"; Rec."BET FN FDim1")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Fashion Dimension 1.';
                    Editable = FDim1Editable_G;
                }
                field("BET FN FDim1 Description"; Rec."BET FN FDim1 Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Fashion Dimension 1 Description.';
                }
                field("BET FN FDim2"; Rec."BET FN FDim2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Fashion Dimension 2.';
                    Editable = FDim2Editable_G;
                }
                field("BET FN FDim2 Description"; Rec."BET FN FDim2 Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Fashion Dimension 2 Description.';
                }
                field("BET FN FDim3"; Rec."BET FN FDim3")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Fashion Dimension 3.';
                    Editable = FDim3Editable_G;
                }
                field("BET FN FDim3 Description"; Rec."BET FN FDim3 Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Fashion Dimension 3 Description.';
                }
                field("BET FN FDim4"; Rec."BET FN FDim4")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Fashion Dimension 4.';
                    Editable = FDim4Editable_G;
                }
                field("BET FN FDim4 Description"; Rec."BET FN FDim4 Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Fashion Dimension 4 Description.';
                }
                field("BET FN FDim5"; Rec."BET FN FDim5")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Fashion Dimension 5.';
                    Editable = FDim5Editable_G;
                }
                field("BET FN FDim5 Description"; Rec."BET FN FDim5 Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Fashion Dimension 5 Description.';
                }
                field("BET FN FDim6"; Rec."BET FN FDim6")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Fashion Dimension 6.';
                    Editable = FDim6Editable_G;
                }
                field("BET FN FDim6 Description"; Rec."BET FN FDim6 Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Fashion Dimension 6 Description.';
                }
                field("BET FN FDim7"; Rec."BET FN FDim7")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Fashion Dimension 7.';
                    Editable = FDim7Editable_G;
                }
                field("BET FN FDim7 Description"; Rec."BET FN FDim7 Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Fashion Dimension 7 Description.';
                }
                field("BET FN FDim8"; Rec."BET FN FDim8")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Fashion Dimension 8.';
                    Editable = FDim8Editable_G;
                }
                field("BET FN FDim8 Description"; Rec."BET FN FDim8 Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Fashion Dimension 8 Description.';
                }
                field("BET FN FDim9"; Rec."BET FN FDim9")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Fashion Dimension 9.';
                    Editable = FDim9Editable_G;
                }
                field("BET FN FDim9 Description"; Rec."BET FN FDim9 Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Fashion Dimension 9 Description.';
                }
                field("BET FN FDim10"; Rec."BET FN FDim10")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Fashion Dimension 10.';
                    Editable = FDim10Editable_G;
                }
                field("BET FN FDim10 Description"; Rec."BET FN FDim10 Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Fashion Dimension 10 Description.';
                }
            }
            group("BET FN PDM")
            {
                Caption = 'PDM';
                field("BET FN Ingredient"; Rec."BET FN Ingredient")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the item is an ingredient.';
                }
                field("BET FN Model Status"; Rec."BET FN Model Status")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Model Status.';
                }
                field("BET FN Item Type"; Rec."BET FN Item Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Type.';
                }
            }
        }
        // factboxes
        modify(ItemPicture)
        {
            Visible = false; // disable Cronus picture factbox
        }
        addafter(ItemPicture)
        {
            part("BET FN Item Picture Part"; "BET FN Item Picture Part")
            {
                ApplicationArea = All;
                SubPageLink = "No." = FIELD("No.");
            }
            part("BET FN Fashion Doc Prevw Part"; "BET FN Fashion Doc Prevw Part")
            {
                ApplicationArea = All;
                Visible = false;
                SubPageLink = "Source Table" = const(27),
                              "Source SystemId" = field(SystemId),
                              "Default Picture" = const(true);
            }
        }
        modify(ItemAttributesFactbox)
        {
            visible = false;
        }
        addlast(factboxes)
        {
            part("BET FN Fashion Item Dtl Part"; "BET FN Fashion Item Dtl Part")
            {
                ApplicationArea = All;
                SubPageLink = "No." = FIELD("No.");
                Visible = true;
            }
            part("BET FN Model Assgd Colrs FactB"; "BET FN Model Assgd Colrs FactB")
            {
                ApplicationArea = All;
                SubPageLink = "Item No." = FIELD("No.");
            }
            part("BET FN Item Invoicing FactBox"; "Item Invoicing FactBox")
            {
                ApplicationArea = All;
                SubPageLink = "No." = FIELD("No.");
                Visible = true;
            }
            part("BET FN Item Replenishment FactBox"; "Item Replenishment FactBox")
            {
                ApplicationArea = All;
                SubPageLink = "No." = FIELD("No.");
                Visible = false;
            }
            part("BET FN Item Planning FactBox"; "Item Planning FactBox")
            {
                ApplicationArea = All;
                SubPageLink = "No." = FIELD("No.");
                Visible = true;
            }
            part("BET FN Item Warehouse FactBox"; "Item Warehouse FactBox")
            {
                ApplicationArea = All;
                SubPageLink = "No." = FIELD("No.");
                Visible = false;
            }
            part("BET FN Quality Checks"; "BET FN Quality Check Ovv FactB")
            {
                ApplicationArea = All;
                Caption = 'Quality Checks';
                SubPageLink = "Item No." = FIELD("No.");
            }
        }
    }

    actions
    {
        addlast(Functions)
        {
            action("BET FN Create &Variants")
            {
                ApplicationArea = All;
                Caption = 'Create &Variants';
                Tooltip = 'Create &Variants';
                Image = ItemVariant;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    ItemVar_LT: Record "Item Variant";
                    CreateVariantsView_LP: Page "BET FN Create Variants View";
                begin
                    if Rec."BET FN Identification Nos Type" = Rec."BET FN Identification Nos Type"::Default then begin
                        ItemVar_LT.Reset();
                        ItemVar_LT.SetRange(ItemVar_LT."Item No.", Rec."No.");
                        ItemVar_LT.FilterGroup(2);
                        Page.RunModal(Page::"Item Variants", ItemVar_LT);
                    end else begin
                        Clear(CreateVariantsView_LP);
                        CreateVariantsView_LP.DefItem(Rec."No.");
                        CreateVariantsView_LP.RunModal();
                    end;
                end;
            }
            action("BET FN Create &EAN Numbers")
            {
                ApplicationArea = All;
                Caption = 'Create EAN Codes';
                Tooltip = 'Create &EAN Numbers';
                Image = BarCode;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    ItemFunctions_LC: Codeunit "BET FN Item Functions";
                    CreateEANCardQst: Label 'Create EAN Codes now?';
                begin
                    if not Confirm(CreateEANCardQst, false) then
                        exit;
                    ItemFunctions_LC.CreateEANCards_FN(Rec);
                end;
            }
            action("BET FN Create &Lot's")
            {
                ApplicationArea = All;
                Caption = 'Create &Lot''s';
                Tooltip = 'Create &Lot''s';
                Image = NewLotProperties;

                trigger OnAction()
                var
                    LotMgt_LC: Codeunit "BET FN Lot Mgt";
                begin
                    LotMgt_LC.CreateLot(Rec);
                end;
            }
            action("BET FN Start Item Correction")
            {
                ApplicationArea = All;
                Caption = 'Start Item Correction';
                Tooltip = 'Start Item Correction';
                Image = Start;

                trigger OnAction()
                var
                    CorrectionMgtItem_LC: Codeunit "BET FN Correction Mgt Item";
                begin
                    CorrectionMgtItem_LC.StartItemCorrection(Rec."No.", true);
                end;
            }
            action("BET FN CreatePriceManagement")
            {
                ApplicationArea = All;
                Caption = 'Create Price Management';
                Tooltip = 'Create Price Management';
                Image = PriceWorksheet;

                trigger OnAction()
                var
                    PriceManagementMgt_LC: Codeunit "BET FN Price Mgt";
                begin
                    // Create price management for current item
                    PriceManagementMgt_LC.CreatePriceMgtFromItem(Rec);
                end;
            }
        }
        addlast(ItemActionGroup)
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
        addlast(Entries)
        {
            action("BET FN Stock Value Entry")
            {
                ApplicationArea = All;
                Caption = 'Stock Value Entry';
                Tooltip = 'Stock Value Entry';
                Image = CostLedger;
                RunObject = Page "BET FN Stock Value Entries";
                RunPageLink = "Item No." = FIELD("No.");
                RunPageView = SORTING("Item No.");
            }
            action("BET FN Deducer Entries")
            {
                ApplicationArea = All;
                Caption = 'Deducer Entries';
                Tooltip = 'Deducer Entries';
                Image = ValueLedger;
                RunObject = Page "BET FN Price Mgt Entries";
                RunPageLink = "Item No." = FIELD("No.");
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
                RunPageView = SORTING("Item No.", "Correction Done");
            }
            action("BET FN NOS Sales Entry To Replenish")
            {
                ApplicationArea = All;
                Caption = 'NOS Sales Entry to Replenish';
                Tooltip = 'NOS Sales Entry to Replenish';
                Image = EntriesList;
                RunObject = Page "BET FN NOS Sales Ent To Rplnsh";
                RunPageLink = "Item No." = FIELD("No.");
                RunPageView = SORTING("Item No.");
            }
        }
        addlast(Availability)
        {

            action("BET FN Items b&y Colours And Sizes")
            {
                ApplicationArea = All;
                Caption = 'Items b&y colours and sizes';
                Tooltip = 'Items b&y colours and sizes';
                Image = ItemTrackingLines;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    InventoryMatrix_LP: Page "BET FN Inventory Matrix";
                begin
                    Clear(InventoryMatrix_LP);
                    InventoryMatrix_LP.SetItemNoFilter(Rec."No.");
                    InventoryMatrix_LP.RunModal();
                end;
            }
            action("BET FN Advanced Inventory Information")
            {
                ApplicationArea = All;
                Caption = 'Advanced Inventory Information';
                Tooltip = 'Advanced Inventory Information';
                Image = ItemTracing;
                Promoted = true;
                PromotedCategory = Process;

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
        addlast(ItemAvailabilityBy)
        {
            action("BET FN Item Availibilitymatrix")
            {
                ApplicationArea = All;
                Caption = 'Item Availibility Matrix';
                Tooltip = 'View the availability for an item.';
                Image = CalculateLines;
                Promoted = true;
                PromotedCategory = Process;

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
        addlast(Navigation_Item)
        {
            action("BET FN Colours")
            {
                ApplicationArea = All;
                Caption = 'Colours';
                Tooltip = 'Colours';
                Image = Category;
                RunObject = Page "BET FN Assigned Colours";
                RunPageLink = "Item No." = FIELD("No.");
            }
            action("BET FN Season Colour")
            {
                ApplicationArea = All;
                Caption = 'Season Colours';
                Tooltip = 'Season Colours';
                Image = Category;
                RunObject = Page "BET FN Season Colours";
                RunPageLink = "Item No." = FIELD("No.");
            }
            action("BET FN Size Runs")
            {
                ApplicationArea = All;
                Caption = 'Size Runs';
                Tooltip = 'Size Runs';
                Image = ShowMatrix;
                RunObject = Page "BET FN Assigned Size Runs";
                RunPageLink = "Item No." = FIELD("No.");
            }
            action("BET FN Lots")
            {
                ApplicationArea = All;
                Caption = 'Lots';
                Tooltip = 'Lots';
                Image = Lot;
                RunObject = Page "BET FN Lot List";
                RunPageLink = "Item No." = FIELD("No.");
                RunPageView = SORTING("Item No.", "Lot Code");
            }
            action("BET FN Identification Nos")
            {
                ApplicationArea = All;
                Caption = 'Ident Nos.';
                Tooltip = 'Ident Nos.';
                Image = SerialNo;
                RunObject = Page "BET FN Identification Nos Lt";
                RunPageLink = "Item No." = FIELD("No.");
                RunPageView = SORTING("Item No.");
            }
            action("BET FN EAN")
            {
                ApplicationArea = All;
                Caption = 'EAN';
                Tooltip = 'EAN';
                Image = BarCode;
                RunObject = Page "BET FN EAN List";
                RunPageLink = "Item No." = FIELD("No.");
                RunPageView = SORTING("Item No.");
            }
            action("BET FN &Picture")
            {
                ApplicationArea = All;
                Caption = '&Picture';
                Tooltip = '&Picture';
                Image = Picture;
                RunObject = Page "BET FN Item Picture Part";
                RunPageLink = "No." = FIELD("No."),
                                  "Date Filter" = FIELD("Date Filter"),
                                  "Global Dimension 1 Filter" = FIELD("Global Dimension 1 Filter"),
                                  "Global Dimension 2 Filter" = FIELD("Global Dimension 2 Filter"),
                                  "Location Filter" = FIELD("Location Filter"),
                                  "Drop Shipment Filter" = FIELD("Drop Shipment Filter"),
                                  "Variant Filter" = FIELD("Variant Filter");
            }
            action("BET FN Oversizes")
            {
                ApplicationArea = All;
                Caption = 'Oversizes';
                Tooltip = 'Oversizes';
                Image = Segment;
                RunObject = Page "BET FN Item Oversizes";
                RunPageLink = "Item No." = FIELD("No.");
                RunPageView = SORTING("Item No.", "Size Run", Size);
            }
            action("BET FN Keep In Stock Quantities")
            {
                ApplicationArea = All;
                Caption = 'Keep in Stock Quantities';
                Tooltip = 'Keep in Stock Quantities';
                Image = SKU;
                RunObject = Page "BET FN Keep In Stock Qty Lt";
                RunPageLink = "Item No." = FIELD("No.");
                RunPageView = SORTING("Item No.", "Variant Code", "Location Code", "Starting Date");
            }
            action("BET FN Retail Actions")
            {
                ApplicationArea = All;
                Caption = 'Retail Actions';
                Tooltip = 'Retail Actions';
                Image = "Action";
                RunObject = Page "BET FN Retail Actions";
                RunPageLink = "Item No." = FIELD("No.");
                RunPageView = SORTING("Item No.", Action);
            }
            action("BET FN Nonstoc&k Items")
            {
                ApplicationArea = All;
                Caption = 'Nonstoc&k Items';
                Tooltip = 'Nonstoc&k Items';
                Image = NonStockItem;
                RunObject = Page "Catalog Item List";
            }
            action("BET FN AdvancedTexts")
            {
                ApplicationArea = All;
                Caption = 'Advanced Texts';
                Tooltip = 'Advanced Texts';
                Image = Text;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    AdvancedTextMgt_LC: Codeunit "BET FN Advanced Text Mgt";
                    RecordRef_LRR: RecordRef;
                begin
                    // Fashion TB
                    RecordRef_LRR.GetTable(Rec);
                    AdvancedTextMgt_LC.EditAdvancedText(RecordRef_LRR, true);
                end;
            }
            action("BET FN EditFashionDocuments")
            {
                ApplicationArea = All;
                Caption = 'External Documents';
                Image = Documents;
                ToolTip = 'Edit External Documents for this item, e.g. set a new default picture.';

                trigger OnAction()
                var
                    FashionDocumentMgt_LC: Codeunit "BET FN Fashion Document Mgt";
                    RecordRef_LRR: RecordRef;
                begin
                    RecordRef_LRR.GetTable(Rec);
                    FashionDocumentMgt_LC.EditDocuments(RecordRef_LRR);
                end;
            }
            #region [inventory-valuation]
            action("BET FN InventoryValuation")
            {
                ApplicationArea = All;
                Caption = 'Inventory Valuation';
                Image = ValueLedger;
                ToolTip = 'Inventory Valuation';
                RunObject = Page "BET FN Inventory Val. Ind. Lev";
                RunPageLink = "Reference Type" = const(Item),
                                  "Source No. 1" = field("No."),
                                  "Source No. 2" = const('');
            }
            #endregion [inventory-valuation]
            group("BET FN Montage")
            {
                Caption = 'Montage';
                Image = AssemblyOrder;
                action("BET FN Assembly Header")
                {
                    ApplicationArea = All;
                    Caption = 'Assembly Header';
                    Tooltip = 'Assembly Header';
                    Image = AssemblyOrder;
                    RunObject = Page "Assembly Orders";
                    RunPageLink = "Item No." = FIELD("No.");
                }
                action("BET FN Assembly Lines")
                {
                    ApplicationArea = All;
                    Caption = 'Assembly Lines';
                    Tooltip = 'Assembly Lines';
                    Image = AssemblyOrder;
                    RunObject = Page "Assembly Lines";
                    RunPageLink = "No." = FIELD("No."),
                                      Type = CONST(Item);
                    RunPageView = SORTING(Type, "No.");
                }
            }
        }
        addafter(Action163)
        {
            action("BET FN Warehouse Shipments")
            {
                ApplicationArea = All;
                Caption = 'Warehouse Shipments';
                ToolTip = 'View the list of ongoing warehouse shipments.';
                Image = ShipmentLines;
                Promoted = false;
                RunObject = Page "Whse. Shipment Lines";
                RunPageLink = "Item No." = FIELD("No.");
                RunPageView = SORTING("Item No.", "Location Code", "Variant Code", "Due Date");
            }
        }
        addafter(Action300)
        {
            action("BET FN Prices")
            {
                ApplicationArea = All;
                Caption = 'Prices';
                Tooltip = 'Prices';
                Image = SalesPrices;
                RunObject = Page "Sales Prices";
                RunPageLink = "Item No." = FIELD("No.");
                RunPageView = SORTING("Item No.");
                Visible = not ExtendedPriceEnabled;
            }
            action("BET FN Line Discounts")
            {
                ApplicationArea = All;
                Caption = 'Line Discounts';
                Tooltip = 'Line Discounts';
                Image = LineDiscount;
                RunObject = Page "Sales Line Discounts";
                RunPageLink = Type = CONST(Item),
                                  Code = FIELD("No.");
                RunPageView = SORTING(Type, Code);
                Visible = not ExtendedPriceEnabled;
            }
            action("BET FN Sales Bonus")
            {
                ApplicationArea = All;
                Caption = 'Sales Bonus';
                Tooltip = 'Sales Bonus';
                Image = TeamSales;
                RunObject = Page "BET FN Sales Bonus Item";
                RunPageLink = Type = CONST(Item),
                                  Code = FIELD("No.");
                RunPageView = SORTING(Type, Code)
                                  WHERE(Type = CONST(Item));
            }
        }
        addlast(Sales)
        {
            action("BET FN Posted Warehouse Shipments")
            {
                ApplicationArea = All;
                Caption = 'Posted Whs. Shipments';
                Tooltip = 'Posted Whs. Shipments';
                Image = PostedShipment;
                RunObject = Page "Posted Whse. Shipment Lines";
                RunPageLink = "Item No." = FIELD("No.");
            }
            action("BET FN Sales Shipments")
            {
                ApplicationArea = All;
                Caption = 'Posted Sales Shipments';
                Tooltip = 'Open the list of posted sales shipments.';
                Image = PostedShipment;
                RunObject = Page "Posted Sales Shipment Lines";
                RunPageLink = "No." = FIELD("No.");
            }
            action("BET FN Posted Invoices2")
            {
                ApplicationArea = All;
                Caption = 'Posted Invoices';
                Tooltip = 'Posted Invoices';
                Image = PostedTaxInvoice;
                RunObject = Page "Posted Sales Invoice Lines";
                RunPageLink = "No." = FIELD("No.");
            }
            action("BET FN Posted Credit Memos2")
            {
                ApplicationArea = All;
                Caption = 'Posted Credit Memos';
                Tooltip = 'Posted Credit Memos';
                Image = PostedCreditMemo;
                Promoted = false;
                //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                //PromotedCategory = Process;
                RunObject = Page "Posted Sales Credit Memo Lines";
                RunPageLink = "No." = FIELD("No.");
            }
        }
        addafter("Ven&dors")
        {
            action("BET FN Purchase Prices")
            {
                ApplicationArea = All;
                Caption = 'Prices';
                Tooltip = 'Prices';
                Image = ResourcePrice;
                RunObject = Page "Purchase Prices";
                RunPageLink = "Item No." = FIELD("No.");
                RunPageView = SORTING("Item No.");
            }
            action("BET FN Purchase Line Discounts")
            {
                ApplicationArea = All;
                Caption = 'Line Discounts';
                Tooltip = 'Line Discounts';
                Image = LineDiscount;
                RunObject = Page "Purchase Line Discounts";
                RunPageLink = "Item No." = FIELD("No.");
                Visible = not ExtendedPriceEnabled;
            }
            action("BET FN Prepa&yment Percentages")
            {
                ApplicationArea = All;
                Caption = 'Prepa&yment Percentages';
                Tooltip = 'Prepa&yment Percentages';
                Image = PrepaymentPercentages;
                RunObject = Page "Purchase Prepmt. Percentages";
                RunPageLink = "Item No." = FIELD("No.");
            }
            action("BET FN Pla&nned Delivery Dates")
            {
                ApplicationArea = All;
                Caption = 'Pla&nned Delivery Dates';
                Tooltip = 'Pla&nned Delivery Dates';
                Image = CalendarWorkcenter;

                trigger OnAction()
                var
                    FashionSetup_LT: Record "BET FN Fashion Setup";
                    ProdPlan_LT: Record "BET FN Product Planning";
                    NoProductPlanDefinedErr: Label 'No Product Plan defined for Season %1.', Comment = '%1';
                begin
                    FashionSetup_LT.Get();
                    FashionSetup_LT.TestField(FashionSetup_LT."Current Purchase Season");
                    if not ProdPlan_LT.PlanExistsForItem(Rec, ProdPlan_LT) then
                        Error(NoProductPlanDefinedErr, FashionSetup_LT."Current Purchase Season")
                    else
                        Page.RunModal(0, ProdPlan_LT);
                end;
            }
        }
        addafter("Return Orders")
        {
            action("BET FN Advices")
            {
                ApplicationArea = All;
                Caption = 'Advices';
                Tooltip = 'Advices';
                Image = ViewDocumentLine;
                RunObject = Page "BET FN Advice Lines";
                RunPageLink = "Item No." = FIELD("No.");
                RunPageView = SORTING("Item No.", Colour, "Size Run", "Expected Receipt Date", "Location Code", Size);
            }
            action("BET FN Quality Check Documents")
            {
                ApplicationArea = All;
                Caption = 'Quality Checks';
                Tooltip = 'Quality Checks';
                Image = Documents;
                RunObject = Page "BET FN Quality Checksum";
                RunPageLink = "Item No." = FIELD("No.");
            }
            action("BET FN Purchase Receipts")
            {
                ApplicationArea = All;
                Caption = 'Purchase Receipts';
                Tooltip = 'Purchase Receipts';
                Image = ShipmentLines;
                RunObject = Page "Posted Purchase Receipt Lines";
                RunPageLink = "No." = FIELD("No.");
            }
            action("BET FN Posted Invoices")
            {
                ApplicationArea = All;
                Caption = 'Posted Invoices';
                Tooltip = 'Posted Invoices';
                Image = PostedVendorBill;
                RunObject = Page "Posted Purchase Invoice Lines";
                RunPageLink = "No." = FIELD("No.");
                RunPageView = SORTING(Type, "No.", "Variant Code");
            }
            action("BET FN Posted Credit Memos")
            {
                ApplicationArea = All;
                Caption = 'Posted Credit Memos';
                Tooltip = 'Posted Credit Memos';
                Image = PostedCreditMemo;
                RunObject = Page "Posted Purchase Cr. Memo Lines";
                RunPageLink = "No." = FIELD("No.");
            }
        }
        addbefore("Co&mments")
        {
            action("BET FN Model Card")
            {
                ApplicationArea = All;
                Caption = 'Model Card';
                Tooltip = 'Model Card';
                Image = Item;
                RunObject = Page "BET FN Model Card";
                RunPageLink = "No." = FIELD("No.");
                Promoted = true;
                PromotedIsBig = true;
                PromotedCategory = Category4;
            }
        }
        addafter(Identifiers)
        {
            action(BETFNValueAddedServices)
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
                    ValueAddedServicesMgt_LC.EditValueAddedServices(RecRef_LRR, true, true);
                end;
            }
        }
    }

    trigger OnOpenPage()
    var
        BETFNFashionCheckMgt: Codeunit "BET FN Fashion Check Mgt";
    begin
        // [price-calculation]
        ExtendedPriceEnabled := PriceCalculationMgt.IsExtendedPriceCalculationEnabled();
        MainWaregroupVisible := BETFNFashionCheckMgt.GetMainWaregroupFieldVisibility(Page::"Item Card");
        DivisionVisible := BETFNFashionCheckMgt.GetDivisionFieldVisibility(Page::"Item Card");
    end;

    trigger OnAfterGetRecord()
    begin
        //EnablePlanningControls;
        //EnableCostingControls;
        BETFNShowDim();
    end;

    var
        PriceCalculationMgt: Codeunit "Price Calculation Mgt.";
        DivisionVisible: Boolean;
        FDim1Editable_G: Boolean;
        FDim2Editable_G: Boolean;
        FDim3Editable_G: Boolean;
        FDim4Editable_G: Boolean;
        FDim5Editable_G: Boolean;
        FDim6Editable_G: Boolean;
        FDim7Editable_G: Boolean;
        FDim8Editable_G: Boolean;
        FDim9Editable_G: Boolean;
        FDim10Editable_G: Boolean;
        MainWaregroupVisible: Boolean;

    procedure BETFNShowDim()
    var
        FashionDefDim_LT: Record "BET FN Fashion Default Dim";
        DimEdit_L: array[10] of Boolean;
    begin
        FashionDefDim_LT.FashDimNeedInput(Database::"Item Category", Rec."Item Category Code", DimEdit_L);

        FDim1Editable_G := DimEdit_L[1];
        FDim2Editable_G := DimEdit_L[2];
        FDim3Editable_G := DimEdit_L[3];
        FDim4Editable_G := DimEdit_L[4];
        FDim5Editable_G := DimEdit_L[5];
        FDim6Editable_G := DimEdit_L[6];
        FDim7Editable_G := DimEdit_L[7];
        FDim8Editable_G := DimEdit_L[8];
        FDim9Editable_G := DimEdit_L[9];
        FDim10Editable_G := DimEdit_L[10];
    end;
}
