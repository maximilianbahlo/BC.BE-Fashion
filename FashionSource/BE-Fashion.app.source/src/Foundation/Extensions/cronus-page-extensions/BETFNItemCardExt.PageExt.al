/// <summary>
/// [cronus-page-extensions]
/// Modules: [value-added-services] [inventory-valuation]
/// </summary>
pageextension 5079203 "BET FN Item Card Ext" extends "Item Card"
{

    layout
    {
        modify("Item Category Code")
        {
            Visible = ItemCategoryVisible;
            trigger OnAfterValidate()
            begin
                BETFNShowAndEditableDim();
            end;

        }

        addafter("No.")
        {
            field("BET FN No. 2"; Rec."No. 2")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the No. 2.';
            }
        }
        addafter("Item Category Code")
        {
            field("BET FN Division"; Rec."BET FN Division")
            {
                ApplicationArea = All;
                Visible = DivisionVisible;
            }
            field("BET FN Main Waregroup"; Rec."BET FN Main Waregroup")
            {
                ApplicationArea = All;
                Visible = MainWaregroupVisible;
            }
        }
        addlast(Item)
        {
            field("BET FN Season"; Rec."BET FN Season")
            {
                ApplicationArea = All;
            }
            field("BET FN Brand"; Rec."BET FN Brand")
            {
                ApplicationArea = All;
            }
            field("BET FN Main Material"; Rec."BET FN Main Material")
            {
                AccessByPermission = tabledata "BET FN PDM Setup" = r;
                ApplicationArea = All;
            }
            field("BET FN Retail Consignment Type"; Rec."BET FN Retail Consignment Type")
            {
                ApplicationArea = All;
            }
            field("BET FN To Correct"; Rec."BET FN To Correct")
            {
                ApplicationArea = All;
                Visible = LegacyItemCorrectionVisible;
                ObsoleteState = Pending;
                ObsoleteReason = '#47993. Pending removal - moved to separate app (will be removed in 30.2)';
                ObsoleteTag = '28.2';
            }
            field("BET FN Identification Nos Type"; Rec."BET FN Identification Nos Type")
            {
                ApplicationArea = All;
                Visible = false;
                Enabled = false;
                ObsoleteState = Pending;
                ObsoleteReason = 'Replaced by BET FN Ident Nos Type Enum field to support extensibility';
                ObsoleteTag = '27.0';
            }
            field("BET FN Ident Nos Type Enum"; Rec."BET FN Ident Nos Type Enum")
            {
                ApplicationArea = All;
                Caption = 'Identification Nos Type';
            }
            field("BET FN Label Type"; Rec."BET FN Label Type")
            {
                AccessByPermission = tabledata "BET FN Label Print Job Header" = r;
                ApplicationArea = All;
            }
        }
        addafter("Unit Cost")
        {
            field("BET FN No Check Unit Cost Nec"; Rec."BET FN No Check Unit Cost Nec")
            {
                ApplicationArea = All;
            }
        }
        addafter("Price Includes VAT")
        {
            field("BET FN Label Price LCY"; Rec."BET FN Label Price LCY")
            {
                ApplicationArea = All;
            }
        }
        addafter("Lead Time Calculation")
        {
            field("BET FN NOS"; Rec."BET FN NOS")
            {
                ApplicationArea = All;
            }
            field("BET FN Replenishment By"; Rec."BET FN Replenishment By")
            {
                AccessByPermission = tabledata "BET FN Replenishment Header" = r;
                ApplicationArea = All;
            }
            field("BET FN NOS Starting Date"; Rec."BET FN NOS Starting Date")
            {
                ApplicationArea = All;
            }
            field("BET FN NOS Ending Date"; Rec."BET FN NOS Ending Date")
            {
                ApplicationArea = All;
            }
            field("BET FN NOS Order Limit Qty"; Rec."BET FN NOS Order Limit Qty")
            {
                AccessByPermission = tabledata "BET FN Replenishment Header" = r;
                ApplicationArea = All;
            }
            field("BET FN NOS Pick Quantity"; Rec."BET FN NOS Pick Quantity")
            {
                AccessByPermission = tabledata "BET FN Replenishment Header" = r;
                ApplicationArea = All;
            }
            field("BET FN Depository Item"; Rec."BET FN Depository Item")
            {
                ApplicationArea = All;
                ObsoleteState = Pending;
                ObsoleteReason = '#37432 - This field has no functionality and will be removed in version 30.3.';
                ObsoleteTag = '28.3';
                Visible = false;
            }
        }
        addlast(Purchase)
        {
            field("BET FN Purchase Type"; Rec."BET FN Purchase Type")
            {
                ApplicationArea = All;
                ObsoleteState = Pending;
                ObsoleteReason = '#37432 - This field has no functionality and will be removed in version 30.3.';
                ObsoleteTag = '28.3';
                Visible = false;
            }
            field("BET FN Sales Zone"; Rec."BET FN Sales Zone")
            {
                ApplicationArea = All;
            }
        }
        addlast(Replenishment_Production)
        {
            field("BET FN Providing Unit Of Meas"; Rec."BET FN Providing Unit Of Meas")
            {
                AccessByPermission = tabledata "BET FN Component Providing Hdr" = r;
                ApplicationArea = All;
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
                }
                field("BET FN In Seas Show Item Trkg"; Rec."BET FN In Seas Show Item Trkg")
                {
                    ApplicationArea = All;
                    Caption = 'Show Item Tracking';
                }
            }
            group("BET FN Dimensions")
            {
                Caption = 'Dimensions';
                field("BET FN Global Dimension 1 Code"; Rec."Global Dimension 1 Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Global Dimension 1 Code.';
                }
                field("BET FN Global Dimension 2 Code"; Rec."Global Dimension 2 Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Global Dimension 2 Code.';
                }
                field("BET FN Set Item"; Rec."BET FN Set Item")
                {
                    ApplicationArea = All;
                }
                group("BET FN FDim1Group")
                {
                    ShowCaption = false;
                    Visible = FDim1Visible;
                    field("BET FN FDim1"; Rec."BET FN FDim1")
                    {
                        ApplicationArea = All;
                        Editable = FDim1Editable;
                    }
                    field("BET FN FDim1 Description"; Rec."BET FN FDim1 Description")
                    {
                        ApplicationArea = All;
                    }
                }
                group("BET FN FDim2Group")
                {
                    ShowCaption = false;
                    Visible = FDim2Visible;

                    field("BET FN FDim2"; Rec."BET FN FDim2")
                    {
                        ApplicationArea = All;
                        Editable = FDim2Editable;
                    }

                    field("BET FN FDim2 Description"; Rec."BET FN FDim2 Description")
                    {
                        ApplicationArea = All;
                    }
                }
                group("BET FN FDim3Group")
                {
                    ShowCaption = false;
                    Visible = FDim3Visible;

                    field("BET FN FDim3"; Rec."BET FN FDim3")
                    {
                        ApplicationArea = All;
                        Editable = FDim3Editable;
                    }
                    field("BET FN FDim3 Description"; Rec."BET FN FDim3 Description")
                    {
                        ApplicationArea = All;
                    }
                }
                group("BET FN FDim4Group")
                {
                    ShowCaption = false;
                    Visible = FDim4Visible;

                    field("BET FN FDim4"; Rec."BET FN FDim4")
                    {
                        ApplicationArea = All;
                        Editable = FDim4Editable;
                    }
                    field("BET FN FDim4 Description"; Rec."BET FN FDim4 Description")
                    {
                        ApplicationArea = All;
                    }
                }
                group("BET FN FDim5Group")
                {
                    ShowCaption = false;
                    Visible = FDim5Visible;

                    field("BET FN FDim5"; Rec."BET FN FDim5")
                    {
                        ApplicationArea = All;
                        Editable = FDim5Editable;
                    }
                    field("BET FN FDim5 Description"; Rec."BET FN FDim5 Description")
                    {
                        ApplicationArea = All;
                    }
                }
                group("BET FN FDim6Group")
                {
                    ShowCaption = false;
                    Visible = FDim6Visible;

                    field("BET FN FDim6"; Rec."BET FN FDim6")
                    {
                        ApplicationArea = All;
                        Editable = FDim6Editable;
                    }
                    field("BET FN FDim6 Description"; Rec."BET FN FDim6 Description")
                    {
                        ApplicationArea = All;
                    }
                }
                group("BET FN FDim7Group")
                {
                    ShowCaption = false;
                    Visible = FDim7Visible;

                    field("BET FN FDim7"; Rec."BET FN FDim7")
                    {
                        ApplicationArea = All;
                        Editable = FDim7Editable;
                    }
                    field("BET FN FDim7 Description"; Rec."BET FN FDim7 Description")
                    {
                        ApplicationArea = All;
                    }
                }
                group("BET FN FDim8Group")
                {
                    ShowCaption = false;
                    Visible = FDim8Visible;

                    field("BET FN FDim8"; Rec."BET FN FDim8")
                    {
                        ApplicationArea = All;
                        Editable = FDim8Editable;
                    }
                    field("BET FN FDim8 Description"; Rec."BET FN FDim8 Description")
                    {
                        ApplicationArea = All;
                    }
                }
                group("BET FN FDim9Group")
                {
                    ShowCaption = false;
                    Visible = FDim9Visible;

                    field("BET FN FDim9"; Rec."BET FN FDim9")
                    {
                        ApplicationArea = All;
                        Editable = FDim9Editable;
                    }
                    field("BET FN FDim9 Description"; Rec."BET FN FDim9 Description")
                    {
                        ApplicationArea = All;
                    }
                }
                group("BET FN FDim10Group")
                {
                    ShowCaption = false;
                    Visible = FDim10Visible;

                    field("BET FN FDim10"; Rec."BET FN FDim10")
                    {
                        ApplicationArea = All;
                        Editable = FDim10Editable;
                    }
                    field("BET FN FDim10 Description"; Rec."BET FN FDim10 Description")
                    {
                        ApplicationArea = All;
                    }
                }
            }
            group("BET FN PDM")
            {
                Caption = 'PDM';
                field("BET FN Ingredient"; Rec."BET FN Ingredient")
                {
                    AccessByPermission = tabledata "BET FN PDM Setup" = r;
                    ApplicationArea = All;
                }
                field("BET FN Model Status"; Rec."BET FN Model Status")
                {
                    AccessByPermission = tabledata "BET FN PDM Setup" = r;
                    ApplicationArea = All;
                }
                field("BET FN Item Type"; Rec."BET FN Item Type")
                {
                    AccessByPermission = tabledata "BET FN PDM Setup" = r;
                    ApplicationArea = All;
                }
            }
        }
        modify(ItemPicture)
        {
            Visible = false;
        }
        addafter(ItemPicture)
        {
            part("BET FN Item Picture Part"; "BET FN Item Picture Part")
            {
                ApplicationArea = All;
                SubPageLink = "No." = field("No.");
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
            Visible = false;
        }
        addlast(factboxes)
        {
            part("BET FN Fashion Item Dtl Part"; "BET FN Fashion Item Dtl Part")
            {
                ApplicationArea = All;
                SubPageLink = "No." = field("No.");
                Visible = true;
            }
            part("BET FN Model Assgd Colrs FactB"; "BET FN Model Assgd Colrs FactB")
            {
                ApplicationArea = All;
                SubPageLink = "Item No." = field("No.");
            }
            part("BET FN Item Invoicing FactBox"; "Item Invoicing FactBox")
            {
                ApplicationArea = All;
                SubPageLink = "No." = field("No.");
                Visible = true;
            }
            part("BET FN Item Replenishment FactBox"; "Item Replenishment FactBox")
            {
                ApplicationArea = All;
                SubPageLink = "No." = field("No.");
                Visible = false;
            }
            part("BET FN Item Planning FactBox"; "Item Planning FactBox")
            {
                ApplicationArea = All;
                SubPageLink = "No." = field("No.");
                Visible = true;
            }
            part("BET FN Item Warehouse FactBox"; "Item Warehouse FactBox")
            {
                ApplicationArea = All;
                SubPageLink = "No." = field("No.");
                Visible = false;
            }
            part("BET FN Quality Checks"; "BET FN Quality Check Ovv FactB")
            {
                AccessByPermission = tabledata "BET FN Quality Check Header" = r;
                ApplicationArea = All;
                Caption = 'Quality Checks';
                SubPageLink = "Item No." = field("No.");
            }
        }
    }

    actions
    {
        addlast(Functions)
        {
            action("BET FN Create &Variants")
            {
                AccessByPermission = tabledata "Item Variant" = i;
                ApplicationArea = All;
                Caption = 'Create Variants';
                ToolTip = 'Create Variants';
                Image = ItemVariant;

                trigger OnAction()
                var
                    BETFNItemFunctions: Codeunit "BET FN Item Functions";
                begin
                    BETFNItemFunctions.OpenCreateVariants(Rec."No.");
                end;
            }
            action("BET FN Create &EAN Numbers")
            {
                ApplicationArea = All;
                Caption = 'Create GTIN Codes';
                ToolTip = 'Create GTIN Numbers';
                Image = BarCode;
                Visible = false;
                ObsoleteState = Pending;
                ObsoleteReason = '#48118 Pending removal - Should not be EAN Numbers action in name, replace with GTIN Numbers action (30.0)';
                ObsoleteTag = '28.0';

                trigger OnAction()
                var
                    BETFNItemFunctions: Codeunit "BET FN Item Functions";
                    ConfirmManagement: Codeunit "Confirm Management";
                    CreateGTINCardQst: Label 'Create GTIN Codes now?';
                begin
                    if not ConfirmManagement.GetResponse(CreateGTINCardQst, false) then
                        exit;

                    BETFNItemFunctions.CreateGTINs(Rec);
                end;
            }
            action("BET FN Create &GTIN Numbers")
            {
                AccessByPermission = tabledata "Item Reference" = i;
                ApplicationArea = All;
                Caption = 'Create GTIN Codes';
                ToolTip = 'Create GTIN Numbers';
                Image = BarCode;

                trigger OnAction()
                var
                    BETFNItemFunctions: Codeunit "BET FN Item Functions";
                    ConfirmManagement: Codeunit "Confirm Management";
                    CreateGTINCardQst: Label 'Create GTIN Codes now?';
                begin
                    if not ConfirmManagement.GetResponse(CreateGTINCardQst, false) then
                        exit;

                    BETFNItemFunctions.CreateGTINs(Rec);
                end;
            }
            action("BET FN Create &Lot's")
            {
                AccessByPermission = tabledata "BET FN Lot Header" = i;
                ApplicationArea = All;
                Caption = 'Create Lots';
                ToolTip = 'Create Lots';
                Image = NewLotProperties;

                trigger OnAction()
                var
                    BETFNLotMgt: Codeunit "BET FN Lot Mgt";
                begin
                    BETFNLotMgt.CreateLot(Rec);
                end;
            }
            action("BET FN Start Item Correction")
            {
                ApplicationArea = All;
                Visible = LegacyItemCorrectionVisible;
                ObsoleteState = Pending;
                ObsoleteReason = '#47993. Pending removal - moved to separate app (will be removed in 30.2)';
                ObsoleteTag = '28.2';
                Caption = 'Start Item Correction';
                ToolTip = 'Start Item Correction';
                Image = Start;

                trigger OnAction()
                var
                    BETFNCorrectionMgtItem: Codeunit "BET FN Correction Mgt Item";
                begin
                    BETFNCorrectionMgtItem.StartItemCorrection(Rec."No.", true);
                end;
            }
            action("BET FN CreatePriceManagement")
            {
                AccessByPermission = tabledata "BET FN Price Mgt Header" = i;
                ApplicationArea = All;
                Caption = 'Create Price Management';
                ToolTip = 'Create Price Management';
                Image = PriceWorksheet;

                trigger OnAction()
                var
                    BETFNPriceMgt: Codeunit "BET FN Price Mgt";
                begin
                    // Create price management for current item
                    BETFNPriceMgt.CreatePriceMgtFromItem(Rec);
                end;
            }
        }
        addafter("Item Tracing")
        {
            action("BET FN Manual Restocking")
            {
                AccessByPermission = tabledata "BET FN Restacking Header" = i;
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
        addlast(Entries)
        {
            action("BET FN Stock Value Entry")
            {
                ApplicationArea = All;
                Caption = 'Stock Value Entry';
                ToolTip = 'Stock Value Entry';
                Image = CostLedger;
                RunObject = page "BET FN Stock Value Entries";
                RunPageLink = "Item No." = field("No.");
                RunPageView = sorting("Item No.");
            }
            action("BET FN Historical Entries")
            {
                ApplicationArea = All;
                Caption = 'Historical Entries';
                ToolTip = 'Opens the Historical Entries for this item from previously migrated systems.';
                Image = History;
                RunObject = page "Historical Entries";
                RunPageLink = "Item No." = field("No.");
                RunPageView = sorting("Item No.", "Posting Date", "Item Ledger Entry Type", "Entry Type");
            }
            action("BET FN Deducer Entries")
            {
                AccessByPermission = tabledata "BET FN Price Mgt Header" = r;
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
                AccessByPermission = tabledata "BET FN Sales Bonus" = r;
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
                AccessByPermission = tabledata "BET FN Replenishment Header" = r;
                ApplicationArea = All;
                Caption = 'NOS Sales Entry to Replenish';
                ToolTip = 'NOS Sales Entry to Replenish';
                Image = EntriesList;
                RunObject = page "BET FN NOS Sales Ent To Rplnsh";
                RunPageLink = "Item No." = field("No.");
                RunPageView = sorting("Item No.");
            }
        }
        addlast(Availability)
        {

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
        addlast(ItemAvailabilityBy)
        {
            action("BET FN Item Availibilitymatrix")
            {
                ApplicationArea = All;
                Caption = 'Item Availibility Matrix';
                ToolTip = 'View the availability for an item.';
                Image = CalculateLines;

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
        addlast(Navigation_Item)
        {
            action("BET FN Colours")
            {
                ApplicationArea = All;
                Caption = 'Colours';
                ToolTip = 'Colours';
                Image = Category;
                RunObject = page "BET FN Assigned Colours";
                RunPageLink = "Item No." = field("No.");
            }
            action("BET FN Season Colour")
            {
                ApplicationArea = All;
                Caption = 'Season Colours';
                ToolTip = 'Season Colours';
                Image = Category;
                RunObject = page "BET FN Season Colours";
                RunPageLink = "Item No." = field("No.");
            }
            action("BET FN Size Runs")
            {
                ApplicationArea = All;
                Caption = 'Size Runs';
                ToolTip = 'Size Runs';
                Image = ShowMatrix;
                RunObject = page "BET FN Assigned Size Runs";
                RunPageLink = "Item No." = field("No.");
            }
            action("BET FN Lots")
            {
                AccessByPermission = tabledata "BET FN Lot Header" = r;
                ApplicationArea = All;
                Caption = 'Lots';
                ToolTip = 'Lots';
                Image = Lot;
                RunObject = page "Item Lot List";
                RunPageLink = "Item No." = field("No.");
                RunPageView = sorting("Item No.", "Lot Code");
            }
            action("BET FN Identification Nos")
            {
                AccessByPermission = tabledata "BET FN Identification Card" = r;
                ApplicationArea = All;
                Caption = 'Ident Nos.';
                ToolTip = 'Ident Nos.';
                Image = SerialNo;
                RunObject = page "BET FN Identification Nos Lt";
                RunPageLink = "Item No." = field("No.");
                RunPageView = sorting("Item No.");
            }
            action("BET FN EAN")
            {
                ApplicationArea = All;
                Caption = 'EAN';
                ToolTip = 'EAN';
                Image = BarCode;
                RunObject = page "BET FN EAN List";
                RunPageLink = "Item No." = field("No.");
                RunPageView = sorting("Item No.");
                Visible = false;
                ObsoleteState = Pending;
                ObsoleteReason = '#35558: replaced by BET FN GTIN, switch to the noew action immediately';
                ObsoleteTag = '26.3';
            }
            action("BET FN GTIN")
            {
                ApplicationArea = All;
                Caption = 'GTIN';
                ToolTip = 'GTIN', Locked = true;
                Image = BarCode;
                RunObject = page "Item Reference List";
                RunPageLink = "Item No." = field("No.");
                RunPageView = sorting("Item No.") where("Reference Type" = filter("BET FN GTIN" | "BET FN Lot GTIN"));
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
            action("BET FN Oversizes")
            {
                AccessByPermission = tabledata "BET FN Item Oversizes" = r;
                ApplicationArea = All;
                Caption = 'Oversizes';
                ToolTip = 'Oversizes';
                Image = Segment;
                RunObject = page "BET FN Item Oversizes";
                RunPageLink = "Item No." = field("No.");
                RunPageView = sorting("Item No.", "Size Run", Size);
            }
            action("BET FN Keep In Stock Quantities")
            {
                AccessByPermission = tabledata "BET FN Replenishment Header" = r;
                ApplicationArea = All;
                Caption = 'Keep in Stock Quantities';
                ToolTip = 'Keep in Stock Quantities';
                Image = SKU;
                RunObject = page "BET FN Keep In Stock Qty Lt";
                RunPageLink = "Item No." = field("No.");
                RunPageView = sorting("Item No.", "Variant Code", "Location Code", "Starting Date");
            }
            action("BET FN Retail Actions")
            {
                AccessByPermission = tabledata Campaign = r;
                ApplicationArea = All;
                Caption = 'Retail Actions';
                ToolTip = 'Retail Actions';
                Image = "Action";
                RunObject = page "BET FN Retail Actions";
                RunPageLink = "Item No." = field("No.");
                RunPageView = sorting("Item No.", Action);
            }
            action("BET FN Nonstoc&k Items")
            {
                ApplicationArea = All;
                Caption = 'Nonstock Items';
                ToolTip = 'Nonstock Items';
                Image = NonStockItem;
                RunObject = page "Catalog Item List";
                Visible = false;
                ObsoleteState = Pending;
                ObsoleteReason = '#43311 Pending removal - BC-Standard functionality (will be removed in [CurrentVersion 30.4])';
                ObsoleteTag = '28.4';
            }
            action("BET FN AdvancedTexts")
            {
                AccessByPermission = tabledata "BET FN Advanced Text Mgt Hdr" = r;
                ApplicationArea = All;
                Caption = 'Advanced Texts';
                ToolTip = 'Advanced Texts';
                Image = Text;

                trigger OnAction()
                var
                    BETFNAdvancedTextMgt: Codeunit "BET FN Advanced Text Mgt";
                    RecordRef: RecordRef;
                begin
                    RecordRef.GetTable(Rec);
                    BETFNAdvancedTextMgt.EditAdvancedText(RecordRef, true);
                end;
            }
            action("BET FN EditFashionDocuments")
            {
                AccessByPermission = tabledata "BET FN Fashion Document" = r;
                ApplicationArea = All;
                Caption = 'External Documents';
                Image = Documents;
                ToolTip = 'Edit External Documents for this item, e.g. set a new default picture.';

                trigger OnAction()
                var
                    BETFNFashionDocumentMgt: Codeunit "BET FN Fashion Document Mgt";
                    RecordRef: RecordRef;
                begin
                    RecordRef.GetTable(Rec);
                    BETFNFashionDocumentMgt.EditDocuments(RecordRef);
                end;
            }
            #region [inventory-valuation]
            action("BET FN InventoryValuation")
            {
                AccessByPermission = tabledata "BET FN Inventory Val. Header" = r;
                ApplicationArea = All;
                Caption = 'Inventory Valuation';
                Image = ValueLedger;
                ToolTip = 'Inventory Valuation';
                RunObject = page "BET FN Inventory Val. Ind. Lev";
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
                    AccessByPermission = tabledata "Assembly Header" = r;
                    ApplicationArea = All;
                    Caption = 'Assembly Header';
                    ToolTip = 'Assembly Header';
                    Image = AssemblyOrder;
                    RunObject = page "Assembly Orders";
                    RunPageLink = "Item No." = field("No.");
                }
                action("BET FN Assembly Lines")
                {
                    AccessByPermission = tabledata "Assembly Header" = r;
                    ApplicationArea = All;
                    Caption = 'Assembly Lines';
                    ToolTip = 'Assembly Lines';
                    Image = AssemblyOrder;
                    RunObject = page "Assembly Lines";
                    RunPageLink = "No." = field("No."),
                                      Type = const(Item);
                    RunPageView = sorting(Type, "No.");
                }
            }
        }
        addafter(Action163)
        {
            action("BET FN Warehouse Shipments")
            {
                AccessByPermission = tabledata "Warehouse Shipment Header" = r;
                ApplicationArea = All;
                Caption = 'Warehouse Shipments';
                ToolTip = 'View the list of ongoing warehouse shipments.';
                Image = ShipmentLines;
                RunObject = page "Whse. Shipment Lines";
                RunPageLink = "Item No." = field("No.");
                RunPageView = sorting("Item No.", "Location Code", "Variant Code", "Due Date");
            }
        }
        addafter(Action300)
        {
            action("BET FN Sales Bonus")
            {
                AccessByPermission = tabledata "BET FN Sales Bonus" = r;
                ApplicationArea = All;
                Caption = 'Sales Bonus';
                ToolTip = 'Sales Bonus';
                Image = TeamSales;
                RunObject = page "BET FN Sales Bonus Item";
                RunPageLink = Type = const(Item),
                                  Code = field("No.");
                RunPageView = sorting(Type, Code)
                                  where(Type = const(Item));
            }
        }
        addlast(Sales)
        {
            action("BET FN Posted Warehouse Shipments")
            {
                ApplicationArea = All;
                Caption = 'Posted Whs. Shipments';
                ToolTip = 'Posted Whs. Shipments';
                Image = PostedShipment;
                RunObject = page "Posted Whse. Shipment Lines";
                RunPageLink = "Item No." = field("No.");
            }
            action("BET FN Sales Shipments")
            {
                ApplicationArea = All;
                Caption = 'Posted Sales Shipments';
                ToolTip = 'Open the list of posted sales shipments.';
                Image = PostedShipment;
                RunObject = page "Posted Sales Shipment Lines";
                RunPageLink = "No." = field("No.");
            }
            action("BET FN Posted Invoices2")
            {
                ApplicationArea = All;
                Caption = 'Posted Invoices';
                ToolTip = 'Posted Invoices';
                Image = PostedTaxInvoice;
                RunObject = page "Posted Sales Invoice Lines";
                RunPageLink = "No." = field("No.");
            }
            action("BET FN Posted Credit Memos2")
            {
                ApplicationArea = All;
                Caption = 'Posted Credit Memos';
                ToolTip = 'Posted Credit Memos';
                Image = PostedCreditMemo;
                RunObject = page "Posted Sales Credit Memo Lines";
                RunPageLink = "No." = field("No.");
            }
        }
        addafter("Ven&dors")
        {
            action("BET FN Prepa&yment Percentages")
            {
                ApplicationArea = All;
                Caption = 'Prepayment Percentages';
                ToolTip = 'Prepayment Percentages';
                Image = PrepaymentPercentages;
                RunObject = page "Purchase Prepmt. Percentages";
                RunPageLink = "Item No." = field("No.");
                Visible = false;
                ObsoleteState = Pending;
                ObsoleteReason = '#43311 Pending removal - BC-Standard functionality (will be removed in [CurrentVersion 30.4])';
                ObsoleteTag = '28.4';

            }
            action("BET FN Pla&nned Delivery Dates")
            {
                AccessByPermission = tabledata "Product Delivery Planning" = r;
                ApplicationArea = All;
                Caption = 'Planned Delivery Planning';
                ToolTip = 'Planned Delivery Planning';
                Image = CalendarWorkcenter;
                RunObject = page "Product Delivery Planning List";
                RunPageLink = "Item No." = field("No.");
            }

            action("BET FN Order Proposal Lines")
            {
                AccessByPermission = tabledata "BET FN Order Proposal Header" = r;
                ApplicationArea = All;
                Caption = 'Order Proposal Lines';
                ToolTip = 'Order Proposal Lines';
                Image = MakeOrder;
                RunObject = page "BET FN Order Proposal Lines";
                RunPageLink = "Item No." = field("No.");
            }

            action("BET FN Purchase Component Lines")
            {
                AccessByPermission = tabledata "BET FN Component Providing Hdr" = r;
                ApplicationArea = All;
                Caption = 'Purchase Component Lines';
                ToolTip = 'Purchase Component Lines';
                Image = Components;
                RunObject = page "BET FN Purchase Comp Lns Lt";
                RunPageLink = "Item No." = field("No.");
            }
        }
        addafter("Return Orders")
        {
            action("BET FN Advices")
            {
                AccessByPermission = tabledata "BET FN Advice Header" = r;
                ApplicationArea = All;
                Caption = 'Advices';
                ToolTip = 'Advices';
                Image = ViewDocumentLine;
                RunObject = page "BET FN Advice Lines";
                RunPageLink = "Item No." = field("No.");
                RunPageView = sorting("Item No.", Colour, "Size Run", "Expected Receipt Date", "Location Code", Size);
            }
            action("BET FN Quality Check Documents")
            {
                AccessByPermission = tabledata "BET FN Quality Check Setup" = r;
                ApplicationArea = All;
                Caption = 'Quality Checks';
                ToolTip = 'Quality Checks';
                Image = Documents;
                RunObject = page "BET FN Quality Checksum";
                RunPageLink = "Item No." = field("No.");
            }
            action("BET FN Purchase Receipts")
            {
                ApplicationArea = All;
                Caption = 'Purchase Receipts';
                ToolTip = 'Purchase Receipts';
                Image = ShipmentLines;
                RunObject = page "Posted Purchase Receipt Lines";
                RunPageLink = "No." = field("No.");
            }
            action("BET FN Posted Invoices")
            {
                ApplicationArea = All;
                Caption = 'Posted Invoices';
                ToolTip = 'Posted Invoices';
                Image = PostedVendorBill;
                RunObject = page "Posted Purchase Invoice Lines";
                RunPageLink = "No." = field("No.");
                RunPageView = sorting(Type, "No.", "Variant Code");
            }
            action("BET FN Posted Credit Memos")
            {
                ApplicationArea = All;
                Caption = 'Posted Credit Memos';
                ToolTip = 'Posted Credit Memos';
                Image = PostedCreditMemo;
                RunObject = page "Posted Purchase Cr. Memo Lines";
                RunPageLink = "No." = field("No.");
            }
        }
        addbefore("Co&mments")
        {
            action("BET FN Model Card")
            {
                AccessByPermission = tabledata "BET FN PDM Setup" = r;
                ApplicationArea = All;
                Caption = 'Model Card';
                ToolTip = 'Model Card';
                Image = Item;
                RunObject = page "BET FN Model Card";
                RunPageLink = "No." = field("No.");
                ShortcutKey = 'Alt+Shift+M';
            }
        }
        addafter(Identifiers)
        {
            action(BETFNValueAddedServices)
            {
                AccessByPermission = tabledata "BET FN Value Added Service" = r;
                ApplicationArea = All;
                Caption = 'Value Added Services';
                ToolTip = 'Value Added Services';
                Image = ServiceAccessories;

                trigger OnAction()
                var
                    BETFNValueAddedServMgt: Codeunit "BET FN Value Added Serv. Mgt.";
                    RecordRef: RecordRef;
                begin
                    RecordRef.GetTable(Rec);
                    BETFNValueAddedServMgt.EditValueAddedServices(RecordRef, true, true);
                end;
            }
        }
        addfirst(Category_Process)
        {
            actionref("BET FN Model Card_Promoted"; "BET FN Model Card")
            {
            }
        }
        addlast(Category_Process)
        {
            actionref("BET FN Create &Variants_Promoted"; "BET FN Create &Variants")
            {
            }
#pragma warning disable AL0432
            actionref("BET FN Create &EAN Numbers_Promoted"; "BET FN Create &EAN Numbers")
            {
                Visible = false;
            }
#pragma warning restore AL0432
            actionref("BET FN Create &GTIN Numbers_Promoted"; "BET FN Create &GTIN Numbers")
            { }
            actionref("BET FN Items b&y Colours And Sizes_Promoted"; "BET FN Items b&y Colours And Sizes")
            {
            }
            actionref("BET FN Advanced Inventory Information_Promoted"; "BET FN Advanced Inventory Information")
            {
            }
            actionref("BET FN Item Availibilitymatrix_Promoted"; "BET FN Item Availibilitymatrix")
            {
            }
            actionref("BET FN AdvancedTexts_Promoted"; "BET FN AdvancedTexts")
            {
            }
        }
    }

    trigger OnOpenPage()
    var
        BETFNFashionCheckMgt: Codeunit "BET FN Fashion Check Mgt";
        BETFNFeatureKeyMig: Codeunit "BET FN Feature Key Mig";

    begin
        ItemCategoryVisible := BETFNFashionCheckMgt.GetItemCategoryFieldVisibility(Page::"Item Card");
        MainWaregroupVisible := BETFNFashionCheckMgt.GetMainWaregroupFieldVisibility(Page::"Item Card");
        DivisionVisible := BETFNFashionCheckMgt.GetDivisionFieldVisibility(Page::"Item Card");
        LegacyItemCorrectionVisible := not BETFNFeatureKeyMig.IsItemCorrectionEnabled();
    end;

    trigger OnAfterGetRecord()
    begin
        BETFNShowAndEditableDim();
    end;

    var
        DivisionVisible: Boolean;
        FDim1Visible: Boolean;
        FDim2Visible: Boolean;
        FDim3Visible: Boolean;
        FDim4Visible: Boolean;
        FDim5Visible: Boolean;
        FDim6Visible: Boolean;
        FDim7Visible: Boolean;
        FDim8Visible: Boolean;
        FDim9Visible: Boolean;
        FDim10Visible: Boolean;
        FDim1Editable: Boolean;
        FDim2Editable: Boolean;
        FDim3Editable: Boolean;
        FDim4Editable: Boolean;
        FDim5Editable: Boolean;
        FDim6Editable: Boolean;
        FDim7Editable: Boolean;
        FDim8Editable: Boolean;
        FDim9Editable: Boolean;
        FDim10Editable: Boolean;
        MainWaregroupVisible: Boolean;
        ItemCategoryVisible: Boolean;
        LegacyItemCorrectionVisible: Boolean;

    procedure BETFNShowAndEditableDim()
    var
        BETFNFashionDimensionMgt: Codeunit "BET FN Fashion Dimension Mgt.";
        FashionDimEditable: array[10] of Boolean;
        FashionDimShow: array[10] of Boolean;

    begin
        BETFNFashionDimensionMgt.VisibleAndEditableFashionDimensionsOnItem(Rec, FashionDimEditable, FashionDimShow);

        FDim1Editable := FashionDimEditable[1];
        FDim2Editable := FashionDimEditable[2];
        FDim3Editable := FashionDimEditable[3];
        FDim4Editable := FashionDimEditable[4];
        FDim5Editable := FashionDimEditable[5];
        FDim6Editable := FashionDimEditable[6];
        FDim7Editable := FashionDimEditable[7];
        FDim8Editable := FashionDimEditable[8];
        FDim9Editable := FashionDimEditable[9];
        FDim10Editable := FashionDimEditable[10];

        FDim1Visible := FashionDimShow[1];
        FDim2Visible := FashionDimShow[2];
        FDim3Visible := FashionDimShow[3];
        FDim4Visible := FashionDimShow[4];
        FDim5Visible := FashionDimShow[5];
        FDim6Visible := FashionDimShow[6];
        FDim7Visible := FashionDimShow[7];
        FDim8Visible := FashionDimShow[8];
        FDim9Visible := FashionDimShow[9];
        FDim10Visible := FashionDimShow[10];
    end;



}


